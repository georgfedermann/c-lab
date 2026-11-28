// Name: project_07.c
// Purpose: prints squares
// Auther: Georg

#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int n, odd;

  printf("This program prints a table of squares.\n");
  printf("Enter number of entries in table: ");
  scanf("%d", &n);

  odd = 3;
  for (int square = 1, i = 1; i <= n; odd += 2) {
    printf("%10d%10d\n", i, square);
    ++i;
    square += odd;
  }

  return EXIT_SUCCESS;
}
