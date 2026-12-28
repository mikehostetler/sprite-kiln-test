# Sprite Kiln test repository

This private repository provides a known commit for the GitHub connector check.
Run `npm test` with Node 22 or later. The tests need no external dependencies.
Run `gh workflow run smoke.yml` to start a test on a GitHub-hosted runner.
The workflow has read access to the repository. It does not start a Sprite.

## Four parallel forks

Prepare the private base once from the adjacent Sprite Kiln CLI with \`npm start -- ci prepare\`. Wait for \`ci status\` to report the sleeping base and checkpoint. Run \`npm run fork-test\` in the CLI repository. The controller dispatches no work until it sees the approved workflow and commit. An unmatched manual dispatch will wait in the Actions queue.

The matrix starts four independent jobs. Each runner starts from the same checkpoint of \`sprite-kiln-test-base\`. Each writes its name at the same path outside the checkout, runs the Node tests, and checks the marker again after 45 seconds. The controller verifies the four GitHub job times overlap. It removes the forks and runner registrations. The private base stays stopped for the next run and can incur storage charges.

## Elixir CI

Run `npm start -- ci pipeline` in the adjacent Sprite Kiln checkout. Use `--economy` to reduce the number of forks for one dispatch.

`.kiln.yml` has one setting. With `goal: fast`, Kiln can use seven forks at once. Four forks run tests. Three forks run the seven quality checks in groups. The analysis group runs Dialyzer and Xref. The coverage group checks test coverage and formatting. The release group checks documentation, unused dependencies, and archive contents. With `goal: economy`, it can use four and the workflow runs the same seven quality checks in one job. Each change to the trusted revision needs review before the controller accepts it.

The workflow runs a small Mix project. It checks recorded ReqLLM job intervals, compiles the project, tests four OTP and Elixir pairs, runs quality checks, and finishes with the Node smoke tests. Each job checks its own private marker. The project has no Hex dependencies. Dialyzer checks the sample module with a local PLT. No package is published. No live LLM service is used.
