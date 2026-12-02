-- Roslyn (C#) server settings. roslyn.nvim (lua/plugins/roslyn.lua) starts it.

-- Use Mason's binary directly to avoid PATH issues; nil falls back to PATH.
local mason_roslyn = vim.fn.expand("~/.local/share/nvim/mason/bin/Microsoft.CodeAnalysis.LanguageServer")
local cmd = nil
if vim.fn.executable(mason_roslyn) == 1 then
  cmd = {
    mason_roslyn,
    "--logLevel=Information",
    "--extensionLogDirectory=" .. vim.fn.stdpath("state"),
    "--stdio",
  }
end

vim.lsp.config("roslyn", {
  cmd = cmd,
  on_attach = function(_, bufnr)
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    local group = vim.api.nvim_create_augroup("roslyn_codelens_" .. bufnr, { clear = true })
    vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
      group = group,
      buffer = bufnr,
      callback = function()
        pcall(vim.lsp.codelens.refresh, { bufnr = bufnr })
      end,
    })
  end,
  settings = {
    ["csharp|inlay_hints"] = {
      csharp_enable_inlay_hints_for_implicit_object_creation = true,
      csharp_enable_inlay_hints_for_implicit_variable_types = true,
      csharp_enable_inlay_hints_for_lambda_parameter_types = true,
      csharp_enable_inlay_hints_for_types = true,
      dotnet_enable_inlay_hints_for_parameters = true,
      dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
      dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
      dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
    },
    ["csharp|code_lens"] = {
      dotnet_enable_references_code_lens = true,
      dotnet_enable_tests_code_lens = true,
    },
    ["csharp|formatting"] = {
      dotnet_organize_imports_on_format = true,
    },
    ["csharp|background_analysis"] = {
      dotnet_analyzer_diagnostics_scope = "openFiles", -- or "fullSolution"
      dotnet_compiler_diagnostics_scope = "openFiles", -- or "fullSolution"
    },
  },
})
