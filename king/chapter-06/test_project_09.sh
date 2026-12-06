#!/usr/bin/env bash

set -euo pipefail
shopt -s patsub_replacement

# Test-Framework plumbing
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")"  && pwd)"
source "$script_dir/../../tests/test_runner.sh"
executable="$script_dir/project_09"

# Ch02 Proj08
# Write a program that calculates the remaining balance on a loan after the first,
# second, and third monthly payments:
#
# Enter amount of loan: 20000.0
# Enter interest rate: 6.0
# Enter monthly payment: 386.66
#
# Balance remaining after first payment: $19713.34
# Balance remaining after seconds payment: $19425.25
# Balance remaining after third payment: $19135.71
#
# Display each balance with two digits after the decimal point. **Hint**: Each
# month, the balance is decreased by the amount of the payment, but increased by
# the balance times the monthly interest rate. To find the monthly interest rate,
# convert the interest rate entered by the user to a percentage and divide it by 12.
#
# Ch06 Proj09
# Programming Project 8 in Chapter 2 asked you to write a program that calculates
# the remaining balance on a loan after the first, second, and third monthly
# payments. Modify the program so that it also asks the user to enter the number
# of payments and then displays the balance remaining after each of these payments.

IFS= read -r -d '' output_prompting_block <<'EOF' || true
Enter amount of loan: Enter interest rate: Enter monthly payment: Enter number of payments: 
EOF

read -r -d '' output_test_01_king <<'EOF' || true
Balance remaining after first payment: $19713.34
Balance remaining after second payment: $19425.25
Balance remaining after third payment: $19135.71
EOF

read -r -d '' input_test_01_king <<'EOF' || true
20000.0
6.0
386.66
3
EOF

read -r -d '' input_test_02 <<'EOF' || true
20000.0
6.0
386.66
30
EOF

read -r -d '' output_test_02 << 'EOF' || true
Balance remaining after first payment: $19713.34
Balance remaining after second payment: $19425.25
Balance remaining after third payment: $19135.71
Balance remaining after 4th payment: $18844.73
Balance remaining after 5th payment: $18552.30
Balance remaining after 6th payment: $18258.40
Balance remaining after 7th payment: $17963.03
Balance remaining after 8th payment: $17666.18
Balance remaining after 9th payment: $17367.85
Balance remaining after 10th payment: $17068.03
Balance remaining after 11th payment: $16766.71
Balance remaining after 12th payment: $16463.89
Balance remaining after 13th payment: $16159.55
Balance remaining after 14th payment: $15853.68
Balance remaining after 15th payment: $15546.29
Balance remaining after 16th payment: $15237.36
Balance remaining after 17th payment: $14926.89
Balance remaining after 18th payment: $14614.87
Balance remaining after 19th payment: $14301.28
Balance remaining after 20th payment: $13986.13
Balance remaining after 21st payment: $13669.40
Balance remaining after 22nd payment: $13351.08
Balance remaining after 23rd payment: $13031.18
Balance remaining after 24th payment: $12709.68
Balance remaining after 25th payment: $12386.56
Balance remaining after 26th payment: $12061.84
Balance remaining after 27th payment: $11735.49
Balance remaining after 28th payment: $11407.50
Balance remaining after 29th payment: $11077.88
Balance remaining after 30th payment: $10746.61
EOF

read -r -d '' input_test_03 <<'EOF' || true
EOF

read -r -d '' input_test_04 <<'EOF' || true
foo
20000
6.0
386.66
3
EOF

read -r -d '' input_test_05 <<'EOF' || true
20000
6.0
386.66
0
EOF

read -r -d '' output_test_05 <<'EOF' || true
EOF

read -r -d '' input_test_07 <<'EOF' || true
20000
razulpatuff
6.0
386.66
3
EOF

read -r -d '' input_test_08 <<'EOF' || true
20000
6.0
razulpatuff
386.66
3
EOF

read -r -d '' input_test_09 <<'EOF' || true
20000
6.0
386.66
razulpatuff
3
EOF



# ======================================== Happy path Tests
# King's defining example
run_test "test_01 King's example" "$input_test_01_king" "${output_prompting_block}${output_test_01_king}" 0 || report_failed
# Verify counting is working and calculation is sound
run_test "test_02 30 months output test" "$input_test_02" "$output_prompting_block$output_test_02" 0 || report_failed
run_test "test_04 recover from string input" "$input_test_04" \
            "Enter amount of loan: $output_prompting_block$output_test_01_king" \
            0 "ERROR: bad input - expected floating point number" \
            || report_failed
run_test "test_05 0 payments" "$input_test_05" "${output_prompting_block%$'\n'}" 0 || report_failed
run_test "test_07 recover on rate input" \
            "$input_test_07" "${output_prompting_block/Enter interest rate: /&&}$output_test_01_king" \
            0 "ERROR: bad input - expected floating point number" || report_failed
run_test "test_08 recover on payment input" \
            "$input_test_08" "${output_prompting_block/Enter monthly payment: /&&}$output_test_01_king" \
            0 "ERROR: bad input - expected floating point number" || report_failed
run_test "test_09 recover on number of payments input" \
            "${input_test_09}" "${output_prompting_block/Enter number of payments: /&&}$output_test_01_king" \
            0 "ERROR: bad input - expected nonnegative integer number" || report_failed

# ======================================== Negative Tests
# User presses Ctrl-d on amount prompt
run_test "test_03 CTRL-D on amount prompt" "$input_test_03" "Enter amount of loan: " 1 || report_failed
run_test "test_06 CTRL-D on rate prompt" $'20000\n' "Enter amount of loan: Enter interest rate: " 1 || report_failed

report_results
