#!/usr/bin/env bash

set -euo pipefail

# Test-Framework plumbing code
script_dir="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/../../tests/test_runner.sh"
executable="$script_dir/project_08"

prefix=$'Enter number of days in month: Enter starting day of the week (1=Sun, 7=Sat): '
prefix_short=$'Enter number of days in month: '


test_1=$'        1  2  3  4  5\n  6  7  8  9 10 11 12\n 13 14 15 16 17 18 19\n 20 21 22 23 24 25 26\n 27 28 29 30 31'
test_2="  1  2  3  4  5  6  7
  8  9 10 11 12 13 14
 15 16 17 18 19 20 21
 22 23 24 25 26 27 28"
test_3="                    1
  2  3  4  5  6  7  8
  9 10 11 12 13 14 15
 16 17 18 19 20 21 22
 23 24 25 26 27 28"
test_4="  1  2  3  4  5  6  7
  8  9 10 11 12 13 14
 15 16 17 18 19 20 21
 22 23 24 25 26 27 28
 29"
test_5="              1  2  3
  4  5  6  7  8  9 10
 11 12 13 14 15 16 17
 18 19 20 21 22 23 24
 25 26 27 28 29 30"


# Happy Path
run_test "King's example" $'31\n3\n' "$prefix$test_1" 0 || report_failed
run_test "28 days, 0 offset" $'28\n1' "$prefix$test_2" 0 || report_failed
run_test "Feb starts on SA" $'28\n7' "$prefix$test_3" 0 || report_failed
run_test "Leap-year Feb" $'29\n1' "$prefix$test_4" 0 || report_failed
run_test "30 day month" $'30\n5' "$prefix$test_5" 0 || report_failed
run_test "garbage after week day input" $'31\n3d' "$prefix$test_1" 0 || report_failed

# Negative Tests
run_test "garbage after month input" $'31d\n3foo' "$prefix" 1 "Error: bad input - expected an integer number in [1, 2, 3, 4, 5, 6, 7]"  || report_failed
run_test "invalid week day 0" $'31\n0' "$prefix" 1 "Error: bad input - expected an integer number in [1, 2, 3, 4, 5, 6, 7]" || report_failed
run_test "invalid week day 8" $'31\n8' "$prefix" 1 "Error: bad input - expected an integer number in [1, 2, 3, 4, 5, 6, 7]" || report_failed
run_test "invalid month days 0" $'0\n8' "$prefix_short" 1 "Error: bad input - expected an integer number in [28, 29, 30, 31]" || report_failed
run_test "invalid month days 32" $'32\n8' "$prefix_short" 1 "Error: bad input - expected an integer number in [28, 29, 30, 31]" || report_failed

report_results
