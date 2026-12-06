if .kind == "dryRun" then
  .requests[] | "\(.method) \(.url)"
elif .kind == "success" then
  "Succeeded task \(.outputs.task_id)",
  "Result files: \(.outputs.outputs | length)"
else
  error("Task recovery failed: \(.code // "unknown")")
end
