// Name: scan.c
// Purpose: Experiment with behavior of scanf
// Author: Georg

#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int amount, rv, ch;
  bool input_succeeded = false;

  do {
    printf("Enter amount: ");
    rv = scanf("%d", &amount);
    if (rv == EOF) {
      return EXIT_FAILURE;
    } else if (rv != 1) {
      fprintf(stderr, "ERROR: bad input - expected int\n");
      // clean up current line and try again
      ch = 0;
      do {
        ch = getchar();
      } while (ch != '\n' && ch != EOF);
    } else {
      input_succeeded = true;
    }
  } while (!input_succeeded);

  printf("Amount: %d, input_succeeded: %s\n", amount,
         input_succeeded ? "true" : "false");

  return EXIT_SUCCESS;
}
