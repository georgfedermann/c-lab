#!/usr/bin/env bash

set -euo pipefail

# Test-framework plumbing code
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/../../tests/test_runner.sh"
executable="$script_dir/project_06"

# Write a program that prompts the user to enter a number `n`, then prints all even squares
# between 1 and `n`. For example, if the user enters 100, the program should print the follow-
# ing:
# 4
# 16
# 36
# 64
# 100
#
# ---
#
# Additional thoughts:
#
# - Since the smallest square King uses in the demo is 4, just do not print anyhting
#   for input less than 4. So behavior would be:
# - Accept any integer accepted by scanf.
# - Print all squares from 4 to `input` >= 4, effectively from 4 to `input`.
# - If input < 4 print nothing.
# - If user enters garbage after int input, work with int input
# - If user input is non numeric, print nothing. exit code 1. exit code 0 othersise

# Happy Path
run_test "King's example" "100" $'4\n16\n36\n64\n100' 0 || report_failed
run_test "0" "0" "" 0 || report_failed
run_test "Negative int input" "-1" "" 0 || report_failed
run_test "Negative float input" "-3.1416" "" 0 || report_failed
run_test "Positive below 4" "3" "" 0 || report_failed
run_test "Under limit: 4" "4" "4" 0 || report_failed
# This test exploits platform specific behavior and is not safe:
# run_test "Overflow INT_MAX" "2147483648" "" 0 || report_failed
# Test around next square boundaries
run_test "16 - 1" "15" $'4' 0 || report_failed
run_test "16" "16" $'4\n16' 0 || report_failed
run_test "16 + 1" "17" $'4\n16' 0 || report_failed
# How should I test upper limit INT_MAX? The output specification would be very long.

# Negative Tests
run_test "non-numeric input" "foo" "" 1 || report_failed

report_results

