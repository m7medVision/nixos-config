return {
  {
    'milanglacier/minuet-ai.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    config = function()
      require('minuet').setup {
        virtualtext = {
          auto_trigger_ft = { '*' },
          keymap = {
            accept = '<A-a>',
            accept_line = '<A-l>',
            accept_n_lines = '<A-z>',
            prev = '<A-p>',
            next = '<A-n>',
            dismiss = '<A-e>',
          },
          show_on_completion_menu = false,
        },
        provider = 'openai_fim_compatible',
        n_completions = 3,
        context_window = 512,
        provider_options = {
          openai_fim_compatible = {
            api_key = 'TERM',
            name = 'Ollama',
            end_point = 'http://localhost:11434/v1/completions',
            model = 'qwen2.5-coder:1.5b',
            optional = {
              max_tokens = 56,
              top_p = 0.9,
            },
          },
          openai_compatible = {
            api_key = 'GROQ_API_KEY',
            name = 'Groq',
            end_point = 'https://api.groq.com/openai/v1/chat/completions',
            model = 'gemma2-9b-it',
            stream = true,
            optional = {
              max_tokens = 1024,
              top_p = 1,
              temperature = 1,
            },
          },
        },
      }
    end,
  },
}
