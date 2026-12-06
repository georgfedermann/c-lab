// Name: project_09.c
// Purpose: Calculate remaining balancew on a loan after each of n payments.
// Author: Georg

#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

#define ENTER_LOAN "Enter amount of loan: "
#define ENTER_RATE "Enter interest rate: "
#define ENTER_MONTHLY_PAYMENT "Enter monthly payment: "
#define ENTER_NUMBER_OF_PAYMENTS "Enter number of payments: "

#define ERROR_BAD_INPUT_PREFIX "ERROR: bad input - "
#define ERROR_BAD_INPUT_DOUBLE                                                 \
  "ERROR: bad input - expected floating point number\n"
#define ERROR_BAD_INPUT_INT                                                    \
  "ERROR: bad input - expected positive integer number\n"

static bool discard_line() {
  int ch = 0;
  while ((ch = getchar()) != '\n' && ch != EOF)
    ;
  return ch != EOF;
}

static double read_double(const char *prompt, double *result) {
  double value;
  for (;;) {
    fputs(prompt, stdout);
    fflush(stdout);
    int rv = scanf("%lf", &value);
    if (rv == 1 && value >= 0) {
      *result = value;
      return true;
    } else if (rv == EOF) {
      return false;
    } else {
      fprintf(stderr, ERROR_BAD_INPUT_DOUBLE);
      if (!discard_line())
        return false;
    }
  }
}

static double read_int(const char *prompt, int *result) {
  int value;
  for (;;) {
    fputs(prompt, stdout);
    fflush(stdout);
    int rv = scanf("%d", &value);
    if (rv == 1 && value >= 0) {
      *result = value;
      return true;
    } else if (rv == EOF) {
      return false;
    } else {
      fprintf(stderr, ERROR_BAD_INPUT_INT);
      if (!discard_line()) {
        return false;
      }
    }
  }
}

int main(void) {
  double amount, rate, monthly_payment;
  int number_of_payments;
  int i, digit;

  if (!read_double(ENTER_LOAN, &amount))
    return EXIT_FAILURE;

  if (!read_double(ENTER_RATE, &rate))
    return EXIT_FAILURE;

  if (!read_double(ENTER_MONTHLY_PAYMENT, &monthly_payment))
    return EXIT_FAILURE;

  if (!read_int(ENTER_NUMBER_OF_PAYMENTS, &number_of_payments))
    return EXIT_FAILURE;

  printf("\n");

  // Invariance
  // When the rate calculation is executed,
  // amount, rate and monthly_payment contain a nonnegative double value
  // and number_of_payments contains an int value >= 0
  for (i = 1; i <= number_of_payments; i++) {
    amount = amount * (1 + rate / 100.0 / 12) - monthly_payment;
    printf("Balance remaining after ");
    switch (i) {
    case 1:
      printf("first ");
      break;
    case 2:
      printf("second ");
      break;
    case 3:
      printf("third ");
      break;
    default:
      printf("%d", i);
      digit = i % 100;
      switch (digit) {
      case 11:
        printf("th ");
        break;
      case 12:
        printf("th ");
        break;
      case 13:
        printf("th ");
        break;
      default:
        digit = i % 10;
        switch (digit) {
        case 1:
          printf("st ");
          break;
        case 2:
          printf("nd ");
          break;
        case 3:
          printf("rd ");
          break;
        default:
          printf("th ");
          break;
        }
      }
      break;
    }
    printf("payment: $%.2f\n", amount);
  }

  return EXIT_SUCCESS;
}
