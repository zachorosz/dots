vim.filetype.add({
    filename = {
        ['buf.yaml'] = 'buf-config',
        ['buf.gen.yaml'] = 'buf-config',
        ['buf.policy.yaml'] = 'buf-config',
        ['buf.lock'] = 'buf-config',
    },
})

return {
    cmd = { 'buf', 'lsp', 'serve' },
    filetypes = { 'proto', 'buf-config' },
    root_markers = { 'buf.yaml', '.git' },
}
