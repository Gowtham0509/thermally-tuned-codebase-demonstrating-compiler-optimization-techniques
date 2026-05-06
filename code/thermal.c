#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define GRID_SIZE 512
#define ITERATIONS 100
#define ALPHA 0.001f

typedef struct
{
    float **current;
    float **next;
    float boundary_temp;
    float coeff_main;     // LICM: Will be hoisted from loops
    float coeff_neighbor; // LICM: Will be hoisted from loops
} ThermalSimulator;

float **allocate_grid()
{
    float **grid = malloc(GRID_SIZE * sizeof(float *));
    for (int i = 0; i < GRID_SIZE; i++)
    {
        grid[i] = aligned_alloc(64, GRID_SIZE * sizeof(float));
        memset(grid[i], 0, GRID_SIZE * sizeof(float)); // CSE: GRID_SIZE reused
    }
    return grid;
}

void init_simulator(ThermalSimulator *sim, float boundary)
{
    sim->boundary_temp = boundary;
    const float factor = ALPHA * 0.01f / (0.1f * 0.1f); // CSE: Common expression
    sim->coeff_main = 1.0f - 4.0f * factor;
    sim->coeff_neighbor = factor;

    sim->current = allocate_grid();
    sim->next = allocate_grid();

    // Initialize center region
    const int center = GRID_SIZE / 2 - 5; // CSE: Constant propagation
    for (int i = center; i < center + 10; i++)
    { // Loop unroll: Fixed small range
        for (int j = center; j < center + 10; j++)
        { // Loop unroll: Fixed small range
            sim->current[i][j] = 100.0f;
        }
    }
}

void apply_boundary_conditions(ThermalSimulator *sim)
{
    const float bt = sim->boundary_temp; // LICM: Hoisted from loops
    // CSE: GRID_SIZE-1 computation will be shared
    for (int x = 0; x < GRID_SIZE; x++)
    { // Loop analysis for unrolling
        sim->current[x][0] = bt;
        sim->current[x][GRID_SIZE - 1] = bt; // CSE candidate
    }
    for (int y = 1; y < GRID_SIZE - 1; y++)
    { // CSE: GRID_SIZE-1 reused
        sim->current[0][y] = bt;
        sim->current[GRID_SIZE - 1][y] = bt; // CSE candidate
    }
}

void update_temperatures(ThermalSimulator *sim)
{
    float **current = sim->current;       // mem2reg: Promote to register
    float **next = sim->next;             // mem2reg: Promote to register
    const float mc = sim->coeff_main;     // LICM: Will be hoisted
    const float nc = sim->coeff_neighbor; // LICM: Will be hoisted

    // Primary target for loop-unroll pass
    for (int i = 1; i < GRID_SIZE - 1; i++)
    { // Outer loop
        // mem2reg: j will be promoted to register
        for (int j = 1; j < GRID_SIZE - 1; j++)
        { // Inner loop (unroll target)
            // CSE: current[i][j] common subexpression
            // CSE: current[i±1][j] and current[i][j±1] patterns
            next[i][j] = mc * current[i][j] + nc * (current[i - 1][j] + current[i + 1][j] +
                                                    current[i][j - 1] + current[i][j + 1]);
        }
    }
}

void swap_buffers(ThermalSimulator *sim)
{
    // mem2reg: Will optimize pointer swaps
    float **temp = sim->current;
    sim->current = sim->next;
    sim->next = temp;
}

void simulate(ThermalSimulator *sim)
{
    // Loop unroll: Fixed ITERATIONS=100 (may partial unroll)
    for (int iter = 0; iter < ITERATIONS; iter++)
    {
        apply_boundary_conditions(sim);
        update_temperatures(sim);
        swap_buffers(sim); // DCE: No dead code after optimizations
    }
}

void free_simulator(ThermalSimulator *sim)
{
    for (int i = 0; i < GRID_SIZE; i++)
    {                          // Loop unroll: Fixed size
        free(sim->current[i]); // mem2reg: Pointer access
        free(sim->next[i]);    // mem2reg: Pointer access
    }
    free(sim->current);
    free(sim->next);
}

int main()
{
    ThermalSimulator sim; // mem2reg: Will promote to registers
    init_simulator(&sim, 20.0f);

    clock_t start = clock(); // DCE: Will remain (observable effect)
    simulate(&sim);
    clock_t end = clock(); // DCE: Will remain

    printf("Optimized simulation took %.3fs\n",
           (double)(end - start) / CLOCKS_PER_SEC);
    printf("Center temperature: %.2f\n",
           sim.current[GRID_SIZE / 2][GRID_SIZE / 2]);

    free_simulator(&sim);
    return 0;
}