// Name: project_10.c
// Purpose: Find the earliest date from given input
// Author: Georg

#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

#define ERR_INPUT "ERROR: bad input - expected date mm/dd/yy\n"

bool check_date(int year, int month, int day) {
  if (year < 0)
    return false;
  else if (month < 1 || month > 12)
    return false;
  else {
    switch (month) {
    case 1:
    case 3:
    case 5:
    case 7:
    case 8:
    case 10:
    case 12:
      if (day < 1 || day > 31)
        return false;
      break;
    case 4:
    case 6:
    case 9:
    case 11:
      if (day < 1 || day > 30)
        return false;
      break;
    case 2:
      if (day < 1 || (year % 4 == 0 && day > 29) || (year % 4 != 0 && day > 28))
        return false;
      break;
    }
  }
  return true;
}

// Removes any remaining characters not consumable by the configured scanf call
bool clear_line(void) {
  int ch = 0;
  while ((ch = getchar()) != '\n' && ch != EOF)
    ;
  return ch != EOF;
}

int main(void) {
  // input related state
  int rv;

  // business logic state
  int year, month, day;
  int min_year, min_month, min_day;
  bool min_date_initialized = false;

  for (;;) {
    // input date
    printf("Enter a date (mm/dd/yy): ");
    fflush(stdout);
    if ((rv = scanf("%d/%d/%d", &month, &day, &year)) != 3) {
      fprintf(stderr, ERR_INPUT);
      if (clear_line())
        continue;
      else
        return EXIT_FAILURE;
    }
    clear_line();
    // if date == 0/0/0 exit loop
    if (year == 0 && month == 0 && day == 0)
      break;

    if (!check_date(year, month, day)) {
      // TODO print error
      fprintf(stderr, ERR_INPUT);
      continue;
    }
    // Invariant:
    // When date is processed it is established that year, month and day were
    // filled with sensible values
    if (!min_date_initialized) {
      min_year = year;
      min_month = month;
      min_day = day;
      min_date_initialized = true;
    }

    if (year < min_year || (year == min_year && month < min_month) ||
        (year == min_year && month == min_month && day < min_day))
      min_year = year, min_month = month, min_day = day;
  }

  // Print result
  if (min_date_initialized)
    printf("\n%d/%d/%02d is the earliest date\n", min_month, min_day, min_year);
  else
    printf("\nNo valid dates entered.\n");

  return EXIT_SUCCESS;
}
