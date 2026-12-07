---@type vim.lsp.Config
local config = {
  filetypes = { 'markdown', 'text', 'tex', 'typst', 'html', 'javascriptreact', 'typescriptreact' },
  settings = {
    ['harper-ls'] = {
      userDictPath = vim.fn.stdpath('config') .. '/spell/en.utf-8.add', -- share it with vim's spellcheck
      codeActions = {
        forceStable = true,
        forceLower = true,
        addWords = true,
      },
      diagnosticSeverity = 'hint',
      markdown = { IgnoreLinkTitle = true },
      dialect = 'American',
      linters = {
        SpellCheck = true,
        SpelledNumbers = false,
        AnA = true,
        SentenceCapitalization = false,
        UnclosedQuotes = true,
        WrongApostrophe = false,
        LongSentences = false,
        RepeatedWords = true,
        Spaces = false,
        CorrectNumberSuffix = false,
        UseTitleCase = false,
        ExpandMinimum = false,
        ExpandMemoryShorthands = false,
        Dashes = false,
        ExpandConfiguration = false,
        HaveTakeALook = false,
        NoFrenchSpaces = false,
        NumericRangeEnDash = false,
        SplitWords = false,
        ToDoHyphen = false,
        ToTwoToo = false,
        UseEllipsisCharacter = false,
      },
      -- isolateEnglish = false,
    },
  },
  on_attach = function(_client, bufnr)
    local function addToDict(which)
      vim.lsp.buf.code_action({
        filter = function(a)
          return a.command == ('HarperAddTo%sDict'):format(which)
        end,
        apply = true,
      })
      vim.notify(('Added to %s dict.'):format(which))
    end

    Keymap({
      'zg',
      function()
        addToDict('WS')
      end,
      desc = '󰓆 Workspace dict',
      buf = bufnr,
    })
    Keymap({
      'zG',
      function()
        addToDict('User')
      end,
      desc = '󰓆 User dict',
      buf = bufnr,
    })
  end,
}

return config
