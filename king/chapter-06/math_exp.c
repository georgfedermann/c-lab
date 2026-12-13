// Name: math_exp.c
// Purpose: Experimenting with Maths
// Author: Georg

#include <math.h>
#include <stdio.h>
#include <stdlib.h>

const char *is_finite(const double fp) {
  return isfinite(fp) ? "true" : "false";
}

int main(void) {

  printf("isfinite(0): %s\n", is_finite(0));
  printf("isfinite(1/0): %s\n", is_finite(1.0 / 0.0));
  printf("isfinite(NaN): %s\n", is_finite(NAN));
  printf("1.0/0.0: %f\n", 1.0 / 0.0);
  printf("0.0/0.0: %f\n", 0.0 / 0.0);

  return EXIT_SUCCESS;
}
