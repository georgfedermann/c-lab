# Test fixtures for Ch06 Proj10
# Sourced by test_project_10.sh; not intended for direct execution

prompt="Enter a date (mm/dd/yy): "
suffix=" is the earliest date"

# HP_01
hp_01_prompt="${prompt}${prompt}${prompt}${prompt}"$'\n'

read -d '' -r hp_01_input <<'EOF' || true
3/6/08
5/17/07
6/3/07
0/0/0
EOF

hp_01_output="5/17/07$suffix"

# BND_01 leap year
bnd_01_prompt="$prompt$prompt$prompt$prompt"$'\n'

read -d '' -r bnd_01_input <<'EOF' || true
3/6/08
2/28/7
2/29/8
0/0/0
EOF

bnd_01_output="2/28/07$suffix"

# VAL_01 bad 1st date
val_01_prompt="$prompt$prompt$prompt"$'\n'

read -r -d '' val_01_input <<'EOF' || true
foo
07/24/21
0/0/0
EOF

val_01_output="7/24/21$suffix"

val_01_stderr="ERROR: bad input - expected date mm/dd/yy"

# VAL_02 Recover from bad input after valid date
val_02_prompt="$prompt$prompt$prompt"$'\n'

read -r -d '' val_02_input <<'EOF' || true
07/24/21/
07/24/22
0/0/0
EOF

val_02_output="7/24/21$suffix"

# VAL_03 Detect and recover from bad leap year input
val_03_prompt="$prompt$prompt$prompt"$'\n'
read -r -d '' val_03_input <<'EOF' || true
2/29/3
2/29/4
0/0/0
EOF
val_03_output="2/29/04$suffix"
val_03_stderr="ERROR: bad input - expected date mm/dd/yy"

