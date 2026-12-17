return {
  cmd = { "matlab-language-server", "--stdio" },
  filetypes = { "matlab" },
  root_markers = { ".git" },
  settings = {
    MATLAB = {
      installPath = "C:/Program Files/MATLAB/R2025b",
      indexWorkspace = true,
      matlabConnectionTiming = "onStart",
      telemetry = false,
    },
  },
}
