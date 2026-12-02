# CloudDesk | Mini Project 2

This dbt project builds a support ticket fact and an account dimension from the four supplied CloudDesk CSVs. The local DuckDB profile needs no cloud account.

## Run locally

From this folder in PowerShell, using Python 3.11:

```powershell
py -3.11 -m venv .venv
& .\.venv\Scripts\python.exe -m pip install -r requirements.txt
$dbt = '.\.venv\Scripts\dbt.exe'
& $dbt seed --profiles-dir .
& $dbt run --profiles-dir .
& $dbt snapshot --profiles-dir .
& $dbt test --profiles-dir .
& $dbt docs generate --profiles-dir .
& $dbt docs serve --profiles-dir .
```

The seed command loads the original files into the raw schema. In dbt Docs, select a mart and open its lineage graph to trace the raw sources through staging and intermediate models.

## Model design

- `fct_tickets` has one row per ticket. Open tickets have null resolution hours. Use `ticket_count` for volume and average the non-null resolution hours for closed work.
- `dim_account` has one row per account. User counts and active subscription metrics are grouped by account before joining, so several users and subscriptions cannot multiply each other. These are current account metrics. Summing them after joining to ticket rows can repeat the same account amount.
- `subscription_history` uses the check strategy keyed by subscription ID. A change in plan, seats, monthly recurring revenue, status, or account closes the old version and opens a new one. The first run records the current source rows. The source files contain no earlier versions to recover, and the validity dates record when dbt observed each version. Run the snapshot again after source changes and keep the same DuckDB file to retain history.

See [TEST_ANNOTATIONS.md](TEST_ANNOTATIONS.md) for the downstream consequence of each test.
