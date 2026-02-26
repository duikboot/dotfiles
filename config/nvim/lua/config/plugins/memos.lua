return {
  'RuslanGagushin/memos.nvim',
  config = function()
    require('memos').setup({
      base_url = 'http://localhost:8081/api/v1',
      token = 'eyJhbGciOiJIUzI1NiIsImtpZCI6InYxIiwidHlwIjoiSldUIn0.eyJuYW1lIjoiYXJqZW4iLCJpc3MiOiJtZW1vcyIsInN1YiI6IjEiLCJhdWQiOlsidXNlci5hY2Nlc3MtdG9rZW4iXSwiaWF0IjoxNzY4NDg0NzA0fQ.RYVP4mOuVicJAQTaIcL_VDDN-tVhQcrY6SX_o40xIY4',
    })
  end,
}
