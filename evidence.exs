# Public GitHub Actions run 52296268495. Exclude skipped jobs.
intervals = [
  {3, 143},
  {3, 6},
  {8, 11},
  {13, 33},
  {14, 46},
  {48, 50},
  {48, 52},
  {53, 158},
  {52, 159},
  {53, 139},
  {52, 148},
  {54, 99},
  {54, 79},
  {54, 79},
  {54, 74},
  {54, 91},
  {54, 74},
  {54, 85},
  {161, 164}
]

%{peak: 12, seconds: 804} = KilnSample.Usage.measure(intervals)
IO.puts("Verified the recorded ReqLLM run against the interval calculator.")
