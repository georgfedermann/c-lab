#!/usr/bin/env bash

# Set the shell's execution policies
set -euo pipefail

# Test framework plumbing code
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/../../tests/test_runner.sh"
executable="$script_dir/project_10"
source "$script_dir/test_project_10_data.sh"

# Ch05 Proj09
# Write a program that prompts the user to enter two dates and then indicates which
# date comes earlier on the calendar:
#
# Enter first date (mm/dd/yy): 3/6/08
# Enter second date (mm/dd/yy): 5/17/07
# 5/17/07 is earlier than 3/6/08
#
# Ch06 Proj10
# Programming Project 09 in Chapter 05 asked you to write a program that determines
# which of two dates comes earlier on the calendar. Generalize the program so that
# the user may enter any number of dates. The user will enter 0/0/0 to indicate
# that no more dates will be entered:
#
# Enter a date (mm/dd/yy): 3/6/08
# Enter a date (mm/dd/yy): 5/17/07
# Enter a date (mm/dd/yy): 6/3/07
# Enter a date (mm/dd/yy): 0/0/0
# 5/17/07 is the earliest date

# Happy Path Tests - HP
run_test "HP_01 King's example" "$hp_01_input" "$hp_01_prompt$hp_01_output" 0 || report_failed

# Boundary or edge case - BND
run_test "BND_01 leap year" "$bnd_01_input" "$bnd_01_prompt$bnd_01_output" 0 || report_failed
run_test "BND_02 user immediately exits" "0/0/0" \
  $'Enter a date (mm/dd/yy): \nNo valid dates entered.' 0 || report_failed
run_test "BND_03 No valid date entered" $'2/29/2\n0/0/0' \
  $'Enter a date (mm/dd/yy): Enter a date (mm/dd/yy): \nNo valid dates entered.' 0 \
  "ERROR: bad input - expected date mm/dd/yy" || report_failed

# Input validation and recovery - VAL
run_test "VAL_01 bad input on 1st iteration must not exit because of 0/0/0 triggering" \
  "$val_01_input" "$val_01_prompt$val_01_output" 0 "$val_01_stderr" || report_failed
run_test "VAL_02 Acceptance of valid date prefix followed by tralining garbage" \
  "$val_02_input" "$val_02_prompt$val_02_output" 0 || report_failed
run_test "VAL_03 Detect and recover from bad leap year input" \
  "$val_03_input" "$val_03_prompt$val_03_output" 0 "$val_03_stderr" || report_failed

# Expected failure or abnormal termination - ERR

report_results
