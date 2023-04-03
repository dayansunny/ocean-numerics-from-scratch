
!***************************************************
!*        Linear least squares subroutine          *
!* ----------------------------------------------- *
!* The input data set is X(m), Y(m). The number of *
!* data points is n (n must be > 2). The returned  *
!* parameters are: a,b, coefficients of equation   *
!* Y = a + b X, and d, standard deviation of fit.  *
!***************************************************
SUBROUTINE Least_Square(n,X,Y,a,b,d)
  INTEGER, PARAMETER :: SIZE=129
  INTEGER n
  REAL  a,b,d,X(0:SIZE),Y(0:SIZE)  
  REAL  a1,a2,b0,b1,d1
  INTEGER m
  a1 = 0
  a2 = 0
  b0 = 0
  b1 = 0
  DO m = 0, n-1
    a1 = a1 + X(m)
    a2 = a2 + X(m) * X(m)
    b0 = b0 + Y(m)
    b1 = b1 + Y(m) * X(m)
  END DO
  a1 = a1 / n
  a2 = a2 / n
  b0 = b0 / n
  b1 = b1 / n
  d = a1 * a1 - a2
  a = a1 * b1 - a2 * b0
  a = a / d
  b = a1 * b0 - b1
  b = b / d
!  Evaluation of standard deviation d (unbiased estimate) 
  d = 0
  DO m = 0, n-1
    d1 = Y(m) - a - b * X(m)
    d  = d + d1 * d1
  END DO
  d = SQRT(d / (n - 2))
  RETURN
END

! End of file lstsqr1.f90
