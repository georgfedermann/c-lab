// Name: project_06.c
// Purpose: Print even squares up to given upper limit.
// Author: Georg

#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  // input
  int limit;
  // input validation
  int rv;
  // algorithm
  int square = 0, counter = 4;

  rv = scanf("%d", &limit);

  if (rv == EOF || (rv == 1 && limit < 4)) {
    return EXIT_SUCCESS;
  } else if (rv != 1) {
    return EXIT_FAILURE;
  }

  // Guarantees;
  // - When the algorithm is executed, limit is a positive integer >= 4
  for (;;) {
    // Invariant
    // At the beginning of each iteration, square is the most recently
    // generated even square (including initial value 0), and counter
    // is the difference needed to produce the next even square.
    if (INT_MAX - square < counter)
      break;
    square += counter;
    counter += 8;
    if (square > limit)
      break;
    printf("%d\n", square);
  }

  return EXIT_SUCCESS;
}
