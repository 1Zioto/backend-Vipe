const { spawn } = require("child_process");
const proc = spawn("cloudflared", [
  "tunnel", "run",
  "--token", "eyJhIjoiZTBhYTJmMDk0ZDBiMTRhOTllZmRlOWEwMGEyNGRmNmYiLCJ0IjoiZTY5ZjVlY2UtZmM1NS00Y2MyLTlmMDMtMmQ0ZDJlMWMwYWMyIiwicyI6InhUdTZ5Z1dJZ0U3NXgrSFM3M1hGNVVhRVBkMlE4R2x1ZE5Lbjh6aTVJbnc9In0="
], { stdio: "inherit" });
proc.on("exit", (code) => process.exit(code));
