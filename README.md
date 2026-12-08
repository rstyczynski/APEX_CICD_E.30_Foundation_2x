# E.30 Foundation 2.x partner laboratory

Use the [branch and release lesson](https://rstyczynski.github.io/APEX_CICD/training/e30/?mode=cli) or its [VS Code mode](https://rstyczynski.github.io/APEX_CICD/training/e30/?mode=vscode). The [training index](https://rstyczynski.github.io/APEX_CICD/training/) links the E.28 receiving review and E.29 application/migration prerequisites.

This SQL fixture uses the actual E.28 2.x template_write API, with receiving checks for its contract, invalid-template refusal, whitespace and 80/81 name limits. PR1 received the primary trim selection; PR2 supplies the ordered guard selection received by primary PR3. PR3 corrects the initially miscopied 1.x fixture contract and requalifies the integrated selections against the proper 2.x API. Earlier line1 results do not prove the 2.x contract.

The native APEX source seed derives from E.29 v1.2.0 as stated in BASELINE.md. Primary E.30 releases demonstrate native SQLcl packaging/deployment; fresh E30_MIGRATION evidence in the progress repository replays actual Foundation/Hello/World component2.0.0 packages. Repository training tags, fixture line, component contract and SQLcl package versions have separate meanings.

Git owns ancestry, GitHub owns PR checks and SQLcl PROJECT owns native delivery. See APEX_CICD progress/E.30 for the requirement checklist, exact receipts, screenshots and full handover.

![PR workflow](docs/pr-workflow.png)

![Branching model](docs/branching-model.png)
