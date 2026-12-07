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
  "ERROR: bad input - expected nonnegative integer number\n"

static bool discard_line(void) {
  int ch = 0;
  while ((ch = getchar()) != '\n' && ch != EOF)
    ;
  return ch != EOF;
}

static bool read_double(const char *prompt, double *result) {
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

static bool read_int(const char *prompt, int *result) {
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

static void print_ordinal(const int number) {
  if (number >= 1 && number <= 3) {
    switch (number) {
    case 1:
      printf("first");
      break;
    case 2:
      printf("second");
      break;
    case 3:
      printf("third");
      break;
    }
    return;
  }

  int last_digit = number % 10;
  int last_two = number % 100;
  const char *suffix = "th";

  if (last_two < 11 || last_two > 13) {
    switch (last_digit) {
    case 1:
      suffix = "st";
      break;
    case 2:
      suffix = "nd";
      break;
    case 3:
      suffix = "rd";
      break;
    }
  }
  printf("%d%s", number, suffix);
}

int main(void) {
  double amount, rate, monthly_payment;
  int number_of_payments;
  int i;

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
  for (i = 0; i < number_of_payments; i++) {
    amount = amount * (1 + rate / 100.0 / 12) - monthly_payment;
    printf("Balance remaining after ");
    print_ordinal(i + 1);
    printf(" payment: $%.2f\n", amount);
  }

  return EXIT_SUCCESS;
}
