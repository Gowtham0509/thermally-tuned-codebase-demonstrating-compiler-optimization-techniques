; ModuleID = 'thermal.c'
source_filename = "thermal.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.ThermalSimulator = type { float**, float**, float, float, float }

@.str = private unnamed_addr constant [33 x i8] c"Optimized simulation took %.3fs\0A\00", align 1
@.str.1 = private unnamed_addr constant [26 x i8] c"Center temperature: %.2f\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local float** @allocate_grid() #0 {
  %1 = alloca float**, align 8
  %2 = alloca i32, align 4
  %3 = call noalias i8* @malloc(i64 4096) #4
  %4 = bitcast i8* %3 to float**
  store float** %4, float*** %1, align 8
  store i32 0, i32* %2, align 4
  br label %5

5:                                                ; preds = %21, %0
  %6 = load i32, i32* %2, align 4
  %7 = icmp slt i32 %6, 512
  br i1 %7, label %8, label %24

8:                                                ; preds = %5
  %9 = call noalias align 64 i8* @aligned_alloc(i64 64, i64 2048) #4
  %10 = bitcast i8* %9 to float*
  %11 = load float**, float*** %1, align 8
  %12 = load i32, i32* %2, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds float*, float** %11, i64 %13
  store float* %10, float** %14, align 8
  %15 = load float**, float*** %1, align 8
  %16 = load i32, i32* %2, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds float*, float** %15, i64 %17
  %19 = load float*, float** %18, align 8
  %20 = bitcast float* %19 to i8*
  call void @llvm.memset.p0i8.i64(i8* align 4 %20, i8 0, i64 2048, i1 false)
  br label %21

21:                                               ; preds = %8
  %22 = load i32, i32* %2, align 4
  %23 = add nsw i32 %22, 1
  store i32 %23, i32* %2, align 4
  br label %5, !llvm.loop !2

24:                                               ; preds = %5
  %25 = load float**, float*** %1, align 8
  ret float** %25
}

; Function Attrs: nounwind
declare dso_local noalias i8* @malloc(i64) #1

; Function Attrs: nounwind
declare dso_local noalias i8* @aligned_alloc(i64, i64) #1

; Function Attrs: argmemonly nofree nosync nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @init_simulator(%struct.ThermalSimulator* %0, float %1) #0 {
  %3 = alloca %struct.ThermalSimulator*, align 8
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %3, align 8
  store float %1, float* %4, align 4
  %9 = load float, float* %4, align 4
  %10 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %11 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %10, i32 0, i32 2
  store float %9, float* %11, align 8
  store float 0x3F50624DE0000000, float* %5, align 4
  %12 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %13 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %12, i32 0, i32 3
  store float 0x3FEFDF3B60000000, float* %13, align 4
  %14 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %15 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %14, i32 0, i32 4
  store float 0x3F50624DE0000000, float* %15, align 8
  %16 = call float** @allocate_grid()
  %17 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %18 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %17, i32 0, i32 0
  store float** %16, float*** %18, align 8
  %19 = call float** @allocate_grid()
  %20 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %21 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %20, i32 0, i32 1
  store float** %19, float*** %21, align 8
  store i32 251, i32* %6, align 4
  store i32 251, i32* %7, align 4
  br label %22

22:                                               ; preds = %44, %2
  %23 = load i32, i32* %7, align 4
  %24 = icmp slt i32 %23, 261
  br i1 %24, label %25, label %47

25:                                               ; preds = %22
  store i32 251, i32* %8, align 4
  br label %26

26:                                               ; preds = %40, %25
  %27 = load i32, i32* %8, align 4
  %28 = icmp slt i32 %27, 261
  br i1 %28, label %29, label %43

29:                                               ; preds = %26
  %30 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %3, align 8
  %31 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %30, i32 0, i32 0
  %32 = load float**, float*** %31, align 8
  %33 = load i32, i32* %7, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds float*, float** %32, i64 %34
  %36 = load float*, float** %35, align 8
  %37 = load i32, i32* %8, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds float, float* %36, i64 %38
  store float 1.000000e+02, float* %39, align 4
  br label %40

40:                                               ; preds = %29
  %41 = load i32, i32* %8, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, i32* %8, align 4
  br label %26, !llvm.loop !4

43:                                               ; preds = %26
  br label %44

44:                                               ; preds = %43
  %45 = load i32, i32* %7, align 4
  %46 = add nsw i32 %45, 1
  store i32 %46, i32* %7, align 4
  br label %22, !llvm.loop !5

47:                                               ; preds = %22
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @apply_boundary_conditions(%struct.ThermalSimulator* %0) #0 {
  %2 = alloca %struct.ThermalSimulator*, align 8
  %3 = alloca float, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %2, align 8
  %6 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %7 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %6, i32 0, i32 2
  %8 = load float, float* %7, align 8
  store float %8, float* %3, align 4
  store i32 0, i32* %4, align 4
  br label %9

9:                                                ; preds = %31, %1
  %10 = load i32, i32* %4, align 4
  %11 = icmp slt i32 %10, 512
  br i1 %11, label %12, label %34

12:                                               ; preds = %9
  %13 = load float, float* %3, align 4
  %14 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %15 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %14, i32 0, i32 0
  %16 = load float**, float*** %15, align 8
  %17 = load i32, i32* %4, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds float*, float** %16, i64 %18
  %20 = load float*, float** %19, align 8
  %21 = getelementptr inbounds float, float* %20, i64 0
  store float %13, float* %21, align 4
  %22 = load float, float* %3, align 4
  %23 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %24 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %23, i32 0, i32 0
  %25 = load float**, float*** %24, align 8
  %26 = load i32, i32* %4, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds float*, float** %25, i64 %27
  %29 = load float*, float** %28, align 8
  %30 = getelementptr inbounds float, float* %29, i64 511
  store float %22, float* %30, align 4
  br label %31

31:                                               ; preds = %12
  %32 = load i32, i32* %4, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, i32* %4, align 4
  br label %9, !llvm.loop !6

34:                                               ; preds = %9
  store i32 1, i32* %5, align 4
  br label %35

35:                                               ; preds = %57, %34
  %36 = load i32, i32* %5, align 4
  %37 = icmp slt i32 %36, 511
  br i1 %37, label %38, label %60

38:                                               ; preds = %35
  %39 = load float, float* %3, align 4
  %40 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %41 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %40, i32 0, i32 0
  %42 = load float**, float*** %41, align 8
  %43 = getelementptr inbounds float*, float** %42, i64 0
  %44 = load float*, float** %43, align 8
  %45 = load i32, i32* %5, align 4
  %46 = sext i32 %45 to i64
  %47 = getelementptr inbounds float, float* %44, i64 %46
  store float %39, float* %47, align 4
  %48 = load float, float* %3, align 4
  %49 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %50 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %49, i32 0, i32 0
  %51 = load float**, float*** %50, align 8
  %52 = getelementptr inbounds float*, float** %51, i64 511
  %53 = load float*, float** %52, align 8
  %54 = load i32, i32* %5, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds float, float* %53, i64 %55
  store float %48, float* %56, align 4
  br label %57

57:                                               ; preds = %38
  %58 = load i32, i32* %5, align 4
  %59 = add nsw i32 %58, 1
  store i32 %59, i32* %5, align 4
  br label %35, !llvm.loop !7

60:                                               ; preds = %35
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @update_temperatures(%struct.ThermalSimulator* %0) #0 {
  %2 = alloca %struct.ThermalSimulator*, align 8
  %3 = alloca float**, align 8
  %4 = alloca float**, align 8
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %2, align 8
  %9 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %10 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %9, i32 0, i32 0
  %11 = load float**, float*** %10, align 8
  store float** %11, float*** %3, align 8
  %12 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %13 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %12, i32 0, i32 1
  %14 = load float**, float*** %13, align 8
  store float** %14, float*** %4, align 8
  %15 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %16 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %15, i32 0, i32 3
  %17 = load float, float* %16, align 4
  store float %17, float* %5, align 4
  %18 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %19 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %18, i32 0, i32 4
  %20 = load float, float* %19, align 8
  store float %20, float* %6, align 4
  store i32 1, i32* %7, align 4
  br label %21

21:                                               ; preds = %98, %1
  %22 = load i32, i32* %7, align 4
  %23 = icmp slt i32 %22, 511
  br i1 %23, label %24, label %101

24:                                               ; preds = %21
  store i32 1, i32* %8, align 4
  br label %25

25:                                               ; preds = %94, %24
  %26 = load i32, i32* %8, align 4
  %27 = icmp slt i32 %26, 511
  br i1 %27, label %28, label %97

28:                                               ; preds = %25
  %29 = load float, float* %5, align 4
  %30 = load float**, float*** %3, align 8
  %31 = load i32, i32* %7, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds float*, float** %30, i64 %32
  %34 = load float*, float** %33, align 8
  %35 = load i32, i32* %8, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds float, float* %34, i64 %36
  %38 = load float, float* %37, align 4
  %39 = fmul float %29, %38
  %40 = load float, float* %6, align 4
  %41 = load float**, float*** %3, align 8
  %42 = load i32, i32* %7, align 4
  %43 = sub nsw i32 %42, 1
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds float*, float** %41, i64 %44
  %46 = load float*, float** %45, align 8
  %47 = load i32, i32* %8, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds float, float* %46, i64 %48
  %50 = load float, float* %49, align 4
  %51 = load float**, float*** %3, align 8
  %52 = load i32, i32* %7, align 4
  %53 = add nsw i32 %52, 1
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds float*, float** %51, i64 %54
  %56 = load float*, float** %55, align 8
  %57 = load i32, i32* %8, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds float, float* %56, i64 %58
  %60 = load float, float* %59, align 4
  %61 = fadd float %50, %60
  %62 = load float**, float*** %3, align 8
  %63 = load i32, i32* %7, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds float*, float** %62, i64 %64
  %66 = load float*, float** %65, align 8
  %67 = load i32, i32* %8, align 4
  %68 = sub nsw i32 %67, 1
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds float, float* %66, i64 %69
  %71 = load float, float* %70, align 4
  %72 = fadd float %61, %71
  %73 = load float**, float*** %3, align 8
  %74 = load i32, i32* %7, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds float*, float** %73, i64 %75
  %77 = load float*, float** %76, align 8
  %78 = load i32, i32* %8, align 4
  %79 = add nsw i32 %78, 1
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds float, float* %77, i64 %80
  %82 = load float, float* %81, align 4
  %83 = fadd float %72, %82
  %84 = fmul float %40, %83
  %85 = fadd float %39, %84
  %86 = load float**, float*** %4, align 8
  %87 = load i32, i32* %7, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds float*, float** %86, i64 %88
  %90 = load float*, float** %89, align 8
  %91 = load i32, i32* %8, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds float, float* %90, i64 %92
  store float %85, float* %93, align 4
  br label %94

94:                                               ; preds = %28
  %95 = load i32, i32* %8, align 4
  %96 = add nsw i32 %95, 1
  store i32 %96, i32* %8, align 4
  br label %25, !llvm.loop !8

97:                                               ; preds = %25
  br label %98

98:                                               ; preds = %97
  %99 = load i32, i32* %7, align 4
  %100 = add nsw i32 %99, 1
  store i32 %100, i32* %7, align 4
  br label %21, !llvm.loop !9

101:                                              ; preds = %21
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap_buffers(%struct.ThermalSimulator* %0) #0 {
  %2 = alloca %struct.ThermalSimulator*, align 8
  %3 = alloca float**, align 8
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %2, align 8
  %4 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %5 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %4, i32 0, i32 0
  %6 = load float**, float*** %5, align 8
  store float** %6, float*** %3, align 8
  %7 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %8 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %7, i32 0, i32 1
  %9 = load float**, float*** %8, align 8
  %10 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %11 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %10, i32 0, i32 0
  store float** %9, float*** %11, align 8
  %12 = load float**, float*** %3, align 8
  %13 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %14 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %13, i32 0, i32 1
  store float** %12, float*** %14, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @simulate(%struct.ThermalSimulator* %0) #0 {
  %2 = alloca %struct.ThermalSimulator*, align 8
  %3 = alloca i32, align 4
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %2, align 8
  store i32 0, i32* %3, align 4
  br label %4

4:                                                ; preds = %11, %1
  %5 = load i32, i32* %3, align 4
  %6 = icmp slt i32 %5, 100
  br i1 %6, label %7, label %14

7:                                                ; preds = %4
  %8 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  call void @apply_boundary_conditions(%struct.ThermalSimulator* %8)
  %9 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  call void @update_temperatures(%struct.ThermalSimulator* %9)
  %10 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  call void @swap_buffers(%struct.ThermalSimulator* %10)
  br label %11

11:                                               ; preds = %7
  %12 = load i32, i32* %3, align 4
  %13 = add nsw i32 %12, 1
  store i32 %13, i32* %3, align 4
  br label %4, !llvm.loop !10

14:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_simulator(%struct.ThermalSimulator* %0) #0 {
  %2 = alloca %struct.ThermalSimulator*, align 8
  %3 = alloca i32, align 4
  store %struct.ThermalSimulator* %0, %struct.ThermalSimulator** %2, align 8
  store i32 0, i32* %3, align 4
  br label %4

4:                                                ; preds = %24, %1
  %5 = load i32, i32* %3, align 4
  %6 = icmp slt i32 %5, 512
  br i1 %6, label %7, label %27

7:                                                ; preds = %4
  %8 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %9 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %8, i32 0, i32 0
  %10 = load float**, float*** %9, align 8
  %11 = load i32, i32* %3, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds float*, float** %10, i64 %12
  %14 = load float*, float** %13, align 8
  %15 = bitcast float* %14 to i8*
  call void @free(i8* %15) #4
  %16 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %17 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %16, i32 0, i32 1
  %18 = load float**, float*** %17, align 8
  %19 = load i32, i32* %3, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds float*, float** %18, i64 %20
  %22 = load float*, float** %21, align 8
  %23 = bitcast float* %22 to i8*
  call void @free(i8* %23) #4
  br label %24

24:                                               ; preds = %7
  %25 = load i32, i32* %3, align 4
  %26 = add nsw i32 %25, 1
  store i32 %26, i32* %3, align 4
  br label %4, !llvm.loop !11

27:                                               ; preds = %4
  %28 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %29 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %28, i32 0, i32 0
  %30 = load float**, float*** %29, align 8
  %31 = bitcast float** %30 to i8*
  call void @free(i8* %31) #4
  %32 = load %struct.ThermalSimulator*, %struct.ThermalSimulator** %2, align 8
  %33 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %32, i32 0, i32 1
  %34 = load float**, float*** %33, align 8
  %35 = bitcast float** %34 to i8*
  call void @free(i8* %35) #4
  ret void
}

; Function Attrs: nounwind
declare dso_local void @free(i8*) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca %struct.ThermalSimulator, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, i32* %1, align 4
  call void @init_simulator(%struct.ThermalSimulator* %2, float 2.000000e+01)
  %5 = call i64 @clock() #4
  store i64 %5, i64* %3, align 8
  call void @simulate(%struct.ThermalSimulator* %2)
  %6 = call i64 @clock() #4
  store i64 %6, i64* %4, align 8
  %7 = load i64, i64* %4, align 8
  %8 = load i64, i64* %3, align 8
  %9 = sub nsw i64 %7, %8
  %10 = sitofp i64 %9 to double
  %11 = fdiv double %10, 1.000000e+06
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @.str, i64 0, i64 0), double %11)
  %13 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %2, i32 0, i32 0
  %14 = load float**, float*** %13, align 8
  %15 = getelementptr inbounds float*, float** %14, i64 256
  %16 = load float*, float** %15, align 8
  %17 = getelementptr inbounds float, float* %16, i64 256
  %18 = load float, float* %17, align 4
  %19 = fpext float %18 to double
  %20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0), double %19)
  call void @free_simulator(%struct.ThermalSimulator* %2)
  ret i32 0
}

; Function Attrs: nounwind
declare dso_local i64 @clock() #1

declare dso_local i32 @printf(i8*, ...) #3

attributes #0 = { noinline nounwind uwtable "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { argmemonly nofree nosync nounwind willreturn writeonly }
attributes #3 = { "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0}
!llvm.ident = !{!1}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{!"Ubuntu clang version 12.0.1-19ubuntu3"}
!2 = distinct !{!2, !3}
!3 = !{!"llvm.loop.mustprogress"}
!4 = distinct !{!4, !3}
!5 = distinct !{!5, !3}
!6 = distinct !{!6, !3}
!7 = distinct !{!7, !3}
!8 = distinct !{!8, !3}
!9 = distinct !{!9, !3}
!10 = distinct !{!10, !3}
!11 = distinct !{!11, !3}
