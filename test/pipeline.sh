#!/bin/bash
set -euo pipefail
check() {
  echo "Check $1"
  case "$1" in
    format) mix format --check-formatted ;;
    coverage) mix test --cover ;;
    xref) mix xref graph --format cycles --fail-above 0 ;;
    docs) mix run -e '{:docs_v1, _, _, _, %{"en" => _}, _, [_ | _]} = Code.fetch_docs(KilnSample.Usage)' ;;
    unused) mix deps.unlock --check-unused ;;
    package) mix archive.build -o kiln_sample.ez && unzip -t kiln_sample.ez ;;
    dialyzer)
      mix compile --warnings-as-errors
      beam=_build/dev/lib/kiln_sample/ebin/Elixir.KilnSample.Usage.beam
      ebin=$(elixir -e 'IO.puts(:code.lib_dir(:elixir, :ebin))')
      dialyzer -pa "$ebin" --build_plt --output_plt sample.plt -Wno_unknown "$beam"
      dialyzer -pa "$ebin" --plt sample.plt -Wno_unknown "$beam" ;;
    *) exit 2 ;;
  esac
}
case "$ROLE" in
  compile)
    mix compile --warnings-as-errors
    goal=$(cat .kiln.yml)
    case "$goal" in
      'goal: fast'|'goal: economy') ;;
      *) exit 2 ;;
    esac
    if [[ "$goal" == 'goal: economy' || "$PROFILE" == economy ]]; then
      echo 'checks=["quality"]' >> "$GITHUB_OUTPUT"
    else
      echo 'checks=["analysis","coverage","release"]' >> "$GITHUB_OUTPUT"
    fi ;;
  evidence) mix run evidence.exs ;;
  test-*)
    elixir -e 'true = System.otp_release() == System.fetch_env!("OTP")
               true = String.starts_with?(System.version(), System.fetch_env!("ELIXIR_VERSION_REQUIRED") <> ".")'
    mix test --warnings-as-errors ;;
  analysis) check dialyzer; check xref ;;
  coverage) check coverage; check format ;;
  release) check docs; check unused; check package ;;
  quality) for task in dialyzer xref coverage format docs unused package; do check "$task"; done ;;
  summary) npm test ;;
  *) exit 2 ;;
esac
