// Name: project_08.c
// Purpose: Print days of month in calendar view
// Author: Georg

#include <stdio.h>
#include <stdlib.h>

#define ERROR_MONTH                                                            \
  "Error: bad input - expected an integer number in [28, 29, 30, 31]\n"
#define ERROR_WEEK_DAY                                                         \
  "Error: bad input - expected an integer number in [1, 2, 3, 4, 5, 6, 7]\n"

int main(void) {
  // input
  // days_in_month 28,29,30,31
  // first_week_day 1=Sun, 7=Sat
  int days_in_month, first_week_day;
  // input validation
  int rv;
  // logic
  int day_in_week = 1;

  printf("Enter number of days in month: ");
  rv = scanf("%d", &days_in_month);

  if (rv != 1 || (days_in_month < 28 || days_in_month > 31)) {
    fprintf(stderr, ERROR_MONTH);
    return EXIT_FAILURE;
  }

  printf("Enter starting day of the week (1=Sun, 7=Sat): ");
  rv = scanf("%d", &first_week_day);
  if (rv != 1 || (first_week_day < 1 || first_week_day > 7)) {
    fprintf(stderr, ERROR_WEEK_DAY);
    return EXIT_FAILURE;
  }

  // Invariants:
  // When the program logic executes
  // - days_in_month is an int in {28, 29, 30, 31}
  // - first_week_day is an int in {1, 2, 3, 4, 5, 6, 7}
  // - Before printing each day, day_in_week identifies the weekday column in
  //   which that day belongs

  // Print off-set
  for (day_in_week = 1; day_in_week < first_week_day; day_in_week++) {
    printf("   ");
  }

  for (int day_in_month = 1; day_in_month <= days_in_month; day_in_month++) {
    printf("%3d", day_in_month);
    if (day_in_week == 7) {
      printf("\n");
      day_in_week = 1;
    } else {
      day_in_week++;
    }
  }
  if (day_in_week > 1)
    puts("");

  return EXIT_SUCCESS;
}
