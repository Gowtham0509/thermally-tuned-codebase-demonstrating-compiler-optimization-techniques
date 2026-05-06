; ModuleID = 'thermal.ll'
source_filename = "thermal.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.ThermalSimulator = type { float**, float**, float, float, float }

@.str = private unnamed_addr constant [33 x i8] c"Optimized simulation took %.3fs\0A\00", align 1
@.str.1 = private unnamed_addr constant [26 x i8] c"Center temperature: %.2f\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local float** @allocate_grid() #0 {
  %1 = call noalias i8* @malloc(i64 4096) #4
  %2 = bitcast i8* %1 to float**
  br label %3

3:                                                ; preds = %5, %0
  %.0 = phi i32 [ 0, %0 ], [ %10, %5 ]
  %4 = icmp slt i32 %.0, 512
  br i1 %4, label %5, label %11

5:                                                ; preds = %3
  %6 = call noalias align 64 i8* @aligned_alloc(i64 64, i64 2048) #4
  %7 = bitcast i8* %6 to float*
  %8 = sext i32 %.0 to i64
  %9 = getelementptr inbounds float*, float** %2, i64 %8
  store float* %7, float** %9, align 8
  call void @llvm.memset.p0i8.i64(i8* align 4 %6, i8 0, i64 2048, i1 false)
  %10 = add nsw i32 %.0, 1
  br label %3, !llvm.loop !2

11:                                               ; preds = %3
  ret float** %2
}

; Function Attrs: nounwind
declare dso_local noalias i8* @malloc(i64) #1

; Function Attrs: nounwind
declare dso_local noalias i8* @aligned_alloc(i64, i64) #1

; Function Attrs: argmemonly nofree nosync nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @init_simulator(%struct.ThermalSimulator* %0, float %1) #0 {
  %3 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 2
  store float %1, float* %3, align 8
  %4 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 3
  store float 0x3FEFDF3B60000000, float* %4, align 4
  %5 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 4
  store float 0x3F50624DE0000000, float* %5, align 8
  %6 = call float** @allocate_grid()
  %7 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 0
  store float** %6, float*** %7, align 8
  %8 = call float** @allocate_grid()
  %9 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 1
  store float** %8, float*** %9, align 8
  br label %10

10:                                               ; preds = %20, %2
  %.01 = phi i32 [ 251, %2 ], [ %21, %20 ]
  %11 = icmp slt i32 %.01, 261
  br i1 %11, label %12, label %22

12:                                               ; preds = %10
  %13 = sext i32 %.01 to i64
  br label %14

14:                                               ; preds = %12
  br label %15

15:                                               ; preds = %14
  %16 = load float**, float*** %7, align 8
  %17 = getelementptr inbounds float*, float** %16, i64 %13
  %18 = load float*, float** %17, align 8
  %19 = getelementptr inbounds float, float* %18, i64 251
  store float 1.000000e+02, float* %19, align 4
  br label %23

20:                                               ; preds = %63
  %21 = add nsw i32 %.01, 1
  br label %10, !llvm.loop !4

22:                                               ; preds = %10
  ret void

23:                                               ; preds = %15
  %24 = load float**, float*** %7, align 8
  %25 = getelementptr inbounds float*, float** %24, i64 %13
  %26 = load float*, float** %25, align 8
  %27 = getelementptr inbounds float, float* %26, i64 252
  store float 1.000000e+02, float* %27, align 4
  br label %28

28:                                               ; preds = %23
  %29 = load float**, float*** %7, align 8
  %30 = getelementptr inbounds float*, float** %29, i64 %13
  %31 = load float*, float** %30, align 8
  %32 = getelementptr inbounds float, float* %31, i64 253
  store float 1.000000e+02, float* %32, align 4
  br label %33

33:                                               ; preds = %28
  %34 = load float**, float*** %7, align 8
  %35 = getelementptr inbounds float*, float** %34, i64 %13
  %36 = load float*, float** %35, align 8
  %37 = getelementptr inbounds float, float* %36, i64 254
  store float 1.000000e+02, float* %37, align 4
  br label %38

38:                                               ; preds = %33
  %39 = load float**, float*** %7, align 8
  %40 = getelementptr inbounds float*, float** %39, i64 %13
  %41 = load float*, float** %40, align 8
  %42 = getelementptr inbounds float, float* %41, i64 255
  store float 1.000000e+02, float* %42, align 4
  br label %43

43:                                               ; preds = %38
  %44 = load float**, float*** %7, align 8
  %45 = getelementptr inbounds float*, float** %44, i64 %13
  %46 = load float*, float** %45, align 8
  %47 = getelementptr inbounds float, float* %46, i64 256
  store float 1.000000e+02, float* %47, align 4
  br label %48

48:                                               ; preds = %43
  %49 = load float**, float*** %7, align 8
  %50 = getelementptr inbounds float*, float** %49, i64 %13
  %51 = load float*, float** %50, align 8
  %52 = getelementptr inbounds float, float* %51, i64 257
  store float 1.000000e+02, float* %52, align 4
  br label %53

53:                                               ; preds = %48
  %54 = load float**, float*** %7, align 8
  %55 = getelementptr inbounds float*, float** %54, i64 %13
  %56 = load float*, float** %55, align 8
  %57 = getelementptr inbounds float, float* %56, i64 258
  store float 1.000000e+02, float* %57, align 4
  br label %58

58:                                               ; preds = %53
  %59 = load float**, float*** %7, align 8
  %60 = getelementptr inbounds float*, float** %59, i64 %13
  %61 = load float*, float** %60, align 8
  %62 = getelementptr inbounds float, float* %61, i64 259
  store float 1.000000e+02, float* %62, align 4
  br label %63

63:                                               ; preds = %58
  %64 = load float**, float*** %7, align 8
  %65 = getelementptr inbounds float*, float** %64, i64 %13
  %66 = load float*, float** %65, align 8
  %67 = getelementptr inbounds float, float* %66, i64 260
  store float 1.000000e+02, float* %67, align 4
  br i1 false, label %68, label %20

68:                                               ; preds = %63
  %.lcssa = phi i64 [ %13, %63 ]
  %69 = load float**, float*** %7, align 8
  %70 = getelementptr inbounds float*, float** %69, i64 %.lcssa
  %71 = load float*, float** %70, align 8
  %72 = getelementptr inbounds float, float* %71, i64 261
  store float 1.000000e+02, float* %72, align 4
  unreachable
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @apply_boundary_conditions(%struct.ThermalSimulator* %0) #0 {
  %2 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 2
  %3 = load float, float* %2, align 8
  %4 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 0
  br label %5

5:                                                ; preds = %31, %1
  %.01 = phi i32 [ 0, %1 ], [ %40, %31 ]
  %6 = icmp ult i32 %.01, 512
  br i1 %6, label %7, label %17

7:                                                ; preds = %5
  %8 = load float**, float*** %4, align 8
  %9 = sext i32 %.01 to i64
  %10 = getelementptr inbounds float*, float** %8, i64 %9
  %11 = load float*, float** %10, align 8
  store float %3, float* %11, align 4
  %12 = load float**, float*** %4, align 8
  %13 = getelementptr inbounds float*, float** %12, i64 %9
  %14 = load float*, float** %13, align 8
  %15 = getelementptr inbounds float, float* %14, i64 511
  store float %3, float* %15, align 4
  %16 = add nuw nsw i32 %.01, 1
  br label %31

17:                                               ; preds = %5
  br label %18

18:                                               ; preds = %41, %17
  %.0 = phi i32 [ 1, %17 ], [ %50, %41 ]
  %19 = icmp ult i32 %.0, 511
  br i1 %19, label %20, label %30

20:                                               ; preds = %18
  %21 = load float**, float*** %4, align 8
  %22 = load float*, float** %21, align 8
  %23 = sext i32 %.0 to i64
  %24 = getelementptr inbounds float, float* %22, i64 %23
  store float %3, float* %24, align 4
  %25 = load float**, float*** %4, align 8
  %26 = getelementptr inbounds float*, float** %25, i64 511
  %27 = load float*, float** %26, align 8
  %28 = getelementptr inbounds float, float* %27, i64 %23
  store float %3, float* %28, align 4
  %29 = add nuw nsw i32 %.0, 1
  br label %41

30:                                               ; preds = %18
  ret void

31:                                               ; preds = %7
  %32 = load float**, float*** %4, align 8
  %33 = sext i32 %16 to i64
  %34 = getelementptr inbounds float*, float** %32, i64 %33
  %35 = load float*, float** %34, align 8
  store float %3, float* %35, align 4
  %36 = load float**, float*** %4, align 8
  %37 = getelementptr inbounds float*, float** %36, i64 %33
  %38 = load float*, float** %37, align 8
  %39 = getelementptr inbounds float, float* %38, i64 511
  store float %3, float* %39, align 4
  %40 = add nuw nsw i32 %16, 1
  br label %5

41:                                               ; preds = %20
  %42 = load float**, float*** %4, align 8
  %43 = load float*, float** %42, align 8
  %44 = sext i32 %29 to i64
  %45 = getelementptr inbounds float, float* %43, i64 %44
  store float %3, float* %45, align 4
  %46 = load float**, float*** %4, align 8
  %47 = getelementptr inbounds float*, float** %46, i64 511
  %48 = load float*, float** %47, align 8
  %49 = getelementptr inbounds float, float* %48, i64 %44
  store float %3, float* %49, align 4
  %50 = add nuw nsw i32 %29, 1
  br label %18
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @update_temperatures(%struct.ThermalSimulator* %0) #0 {
  %2 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 0
  %3 = load float**, float*** %2, align 8
  %4 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 1
  %5 = load float**, float*** %4, align 8
  %6 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 3
  %7 = load float, float* %6, align 4
  %8 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 4
  %9 = load float, float* %8, align 8
  br label %10

10:                                               ; preds = %51, %1
  %.01 = phi i32 [ 1, %1 ], [ %18, %51 ]
  %11 = icmp slt i32 %.01, 511
  br i1 %11, label %12, label %52

12:                                               ; preds = %10
  %13 = sext i32 %.01 to i64
  %14 = getelementptr inbounds float*, float** %3, i64 %13
  %15 = sub nsw i32 %.01, 1
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds float*, float** %3, i64 %16
  %18 = add nsw i32 %.01, 1
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds float*, float** %3, i64 %19
  %21 = getelementptr inbounds float*, float** %5, i64 %13
  br label %22

22:                                               ; preds = %24, %12
  %.0 = phi i32 [ 1, %12 ], [ %42, %24 ]
  %23 = icmp slt i32 %.0, 511
  br i1 %23, label %24, label %51

24:                                               ; preds = %22
  %25 = load float*, float** %14, align 8
  %26 = sext i32 %.0 to i64
  %27 = getelementptr inbounds float, float* %25, i64 %26
  %28 = load float, float* %27, align 4
  %29 = fmul float %7, %28
  %30 = load float*, float** %17, align 8
  %31 = getelementptr inbounds float, float* %30, i64 %26
  %32 = load float, float* %31, align 4
  %33 = load float*, float** %20, align 8
  %34 = getelementptr inbounds float, float* %33, i64 %26
  %35 = load float, float* %34, align 4
  %36 = fadd float %32, %35
  %37 = sub nsw i32 %.0, 1
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds float, float* %25, i64 %38
  %40 = load float, float* %39, align 4
  %41 = fadd float %36, %40
  %42 = add nsw i32 %.0, 1
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds float, float* %25, i64 %43
  %45 = load float, float* %44, align 4
  %46 = fadd float %41, %45
  %47 = fmul float %9, %46
  %48 = fadd float %29, %47
  %49 = load float*, float** %21, align 8
  %50 = getelementptr inbounds float, float* %49, i64 %26
  store float %48, float* %50, align 4
  br label %22, !llvm.loop !5

51:                                               ; preds = %22
  br label %10, !llvm.loop !6

52:                                               ; preds = %10
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap_buffers(%struct.ThermalSimulator* %0) #0 {
  %2 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 0
  %3 = load float**, float*** %2, align 8
  %4 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 1
  %5 = load float**, float*** %4, align 8
  store float** %5, float*** %2, align 8
  store float** %3, float*** %4, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @simulate(%struct.ThermalSimulator* %0) #0 {
  br label %2

2:                                                ; preds = %4, %1
  %.0 = phi i32 [ 0, %1 ], [ %5, %4 ]
  %3 = icmp slt i32 %.0, 100
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  call void @apply_boundary_conditions(%struct.ThermalSimulator* %0)
  call void @update_temperatures(%struct.ThermalSimulator* %0)
  call void @swap_buffers(%struct.ThermalSimulator* %0)
  %5 = add nsw i32 %.0, 1
  br label %2, !llvm.loop !7

6:                                                ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_simulator(%struct.ThermalSimulator* %0) #0 {
  %2 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 0
  %3 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %0, i32 0, i32 1
  br label %4

4:                                                ; preds = %6, %1
  %.0 = phi i32 [ 0, %1 ], [ %16, %6 ]
  %5 = icmp slt i32 %.0, 512
  br i1 %5, label %6, label %17

6:                                                ; preds = %4
  %7 = load float**, float*** %2, align 8
  %8 = sext i32 %.0 to i64
  %9 = getelementptr inbounds float*, float** %7, i64 %8
  %10 = load float*, float** %9, align 8
  %11 = bitcast float* %10 to i8*
  call void @free(i8* %11) #4
  %12 = load float**, float*** %3, align 8
  %13 = getelementptr inbounds float*, float** %12, i64 %8
  %14 = load float*, float** %13, align 8
  %15 = bitcast float* %14 to i8*
  call void @free(i8* %15) #4
  %16 = add nsw i32 %.0, 1
  br label %4, !llvm.loop !8

17:                                               ; preds = %4
  %18 = load float**, float*** %2, align 8
  %19 = bitcast float** %18 to i8*
  call void @free(i8* %19) #4
  %20 = load float**, float*** %3, align 8
  %21 = bitcast float** %20 to i8*
  call void @free(i8* %21) #4
  ret void
}

; Function Attrs: nounwind
declare dso_local void @free(i8*) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca %struct.ThermalSimulator, align 8
  call void @init_simulator(%struct.ThermalSimulator* %1, float 2.000000e+01)
  %2 = call i64 @clock() #4
  call void @simulate(%struct.ThermalSimulator* %1)
  %3 = call i64 @clock() #4
  %4 = sub nsw i64 %3, %2
  %5 = sitofp i64 %4 to double
  %6 = fdiv double %5, 1.000000e+06
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @.str, i64 0, i64 0), double %6)
  %8 = getelementptr inbounds %struct.ThermalSimulator, %struct.ThermalSimulator* %1, i32 0, i32 0
  %9 = load float**, float*** %8, align 8
  %10 = getelementptr inbounds float*, float** %9, i64 256
  %11 = load float*, float** %10, align 8
  %12 = getelementptr inbounds float, float* %11, i64 256
  %13 = load float, float* %12, align 4
  %14 = fpext float %13 to double
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0), double %14)
  call void @free_simulator(%struct.ThermalSimulator* %1)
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
