# Every theme must define the colours oasis_tmux.conf puts in menu and popup styles, or those styles fail with "invalid style"
for theme_file in "$checkout_dir"/themes/dark/*.conf "$checkout_dir"/themes/light/*/*.conf; do
  missing_vars=""
  for var in @thm_float_fg @thm_float_bg @thm_float_border @thm_select_bg; do
    grep -q "^set -ogq $var \"#[0-9a-f]\{6\}\"" "$theme_file" || missing_vars="$missing_vars $var"
  done
  assert_equals "$(basename "$theme_file") defines the float colours" "" "$missing_vars"
done
