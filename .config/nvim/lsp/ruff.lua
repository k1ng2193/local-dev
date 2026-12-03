local utils = require("core.utils")

return {
  cmd = { "ruff" },
  on_attach = function(client, bufnr)
    utils.activate_venv(bufnr, ".venv")
    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
  root_dir = function(bufnr, on_dir)
    utils.find_lsp_root_dir(bufnr, on_dir, { "uv.lock", ".venv" })
  end,
  root_markers = { "pyproject.toml", "requirements.txt", ".git" },
  init_options = {
    settings = {
      configurationPreference = "editorFirst",
      lineLength = 100,
      lint = {
        preview = true,
        select = {
          "B", -- flake8-bugbear
          "C", -- mccabe/complexity
          "E", -- pycodestyle errors
          "F", -- pyflakes
          "W", -- pycodestyle warnings
          "T4", -- type checking
          "B9", -- bugbear opinions
        },
        ignore = {
          "C901", -- function too complex
          "UP007", -- use '|' for type annotations instead of 'Union'
          "BLE001", -- catch broad 'Exception'
          "E266", -- too many leading '#' for block comment
          "E501", -- line too long
          "E203", -- whitespace before ':'
        },
      },
    },
  },
  -- basedpyright = {
  -- 	cmd = { "basedpyright" },
  -- 	on_new_config = utils.activate_venv,
  -- 	root_dir = function(bufnr, on_dir)
  -- 		utils.find_lsp_root_dir(bufnr, on_dir, { "uv.lock", ".venv" })
  -- 	end,
  -- 	root_markers = { "pyproject.toml", "requirements.txt", ".git" },
  -- 	settings = {
  -- 		basedpyright = {
  -- 			analysis = {
  -- 				autoSearchPaths = true,
  -- 				diagnosticMode = "openFilesOnly",
  -- 				useLibraryCodeForTypes = true,
  -- 				typeCheckingMode = "strict",
  -- 				reportExplicitAny = false,
  -- 				reportUnannotatedClassAttribute = false,
  -- 				disableOrganizeImports = true,
  -- 				reportUnusedImport = false,
  -- 				diagnosticSeverityOverrides = {
  -- 					reportArgumentType = "warning",
  -- 					reportAttributeAccessIssue = "warning",
  -- 					reportOptionalMemberAccess = "warning",
  -- 					reportOptionalOperand = "warning",
  -- 					reportReturnType = "warning",
  -- 					reportUndefinedVariable = "warning",
  -- 					reportUnboundVariable = "warning",
  -- 					reportUnusedVariable = "warning",
  -- 					-- reportMissingImports = "none",
  -- 					-- reportMissingTypeStubs = "none",
  -- 					-- reportGeneralTypeIssues = "error",
  -- 					-- reportFunctionMemberAccess = "warning",
  -- 					-- reportPrivateUsage = "warning",
  -- 					-- reportUnknownParameterType = "warning",
  -- 					-- reportUnknownArgumentType = "warning",
  -- 					-- reportUnknownLambdaType = "warning",
  -- 					-- reportUnknownVariableType = "warning",
  -- 					-- reportUnknownMemberType = "error",
  -- 					-- reportMissingTypeArgument = "warning",
  -- 					-- reportInvalidTypeVarUse = "error",
  -- 					-- reportCallInDefaultInitializer = "none",
  -- 					-- reportUnnecessaryIsInstance = "none",
  -- 					-- reportUnnecessaryCast = "none",
  -- 					-- reportUnnecessaryComparison = "none",
  -- 					-- reportAssertAlwaysTrue = "none",
  -- 					-- reportSelfClsParameterName = "none",
  -- 					-- reportImplicitStringConcatenation = "none",
  -- 					-- reportUnsupportedDunderAll = "none",
  -- 					-- reportUnusedCallResult = "none",
  -- 					-- reportUnusedCoroutine = "none",
  -- 					-- reportUninitializedInstanceVariable = "warning",
  -- 				},
  -- 			},
  -- 			inlayHints = {
  -- 				includeInlayEnumMemberValueHints = true,
  -- 				includeInlayFunctionLikeReturnTypeHints = true,
  -- 				includeInlayFunctionParameterTypeHints = true,
  -- 				includeInlayParameterNameHints = true,
  -- 				includeInlayParameterNameHintsWhenArgumentMatchesName = true,
  -- 				includeInlayPropertyDeclarationTypeHints = true,
  -- 				includeInlayVariableTypeHints = true,
  -- 			},
  -- 		},
  -- 	},
  -- },
}
