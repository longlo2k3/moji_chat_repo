const { spawn } = require("child_process");

// 1. Chạy Backend và bọc log lại cho dễ nhìn
const backend = spawn("npm", ["run", "dev"], {
  cwd: "./backend",
  shell: true,
});

backend.stdout.on("data", (data) =>
  process.stdout.write(`\x1b[36m[BACKEND]\x1b[0m ${data}`),
);
backend.stderr.on("data", (data) =>
  process.stderr.write(`\x1b[31m[BACKEND ERR]\x1b[0m ${data}`),
);

// 2. Chạy Frontend và nhường lại quyền TTY (Terminal) để Expo hiện mã QR
const frontend = spawn("npm", ["start"], {
  cwd: "./reactnative",
  stdio: "inherit", // <-- Điểm mấu chốt để giữ menu tương tác
  shell: true,
});

// 3. Xử lý dọn dẹp khi bạn bấm Ctrl+C tắt server
process.on("SIGINT", () => {
  backend.kill("SIGINT");
  frontend.kill("SIGINT");
  process.exit();
});
