local shader_job = nil

return {
  "glslviewer",
  ft = "glsl",

  after = function()
    local function setup_buf(buf)
      vim.bo[buf].backupcopy = "yes"
      vim.keymap.set("n", "<leader>sp", function()
        if shader_job then
          vim.fn.jobstop(shader_job)
          shader_job = nil
          return
        end

        local file = vim.api.nvim_buf_get_name(buf)
        shader_job = vim.fn.jobstart({ "glslViewer", file, "-w", "600", "-h", "600" }, {
          on_exit = function()
            shader_job = nil
          end,
        })
      end, { buffer = buf, desc = "Toggle GLSL Live Preview" })
    end

    setup_buf(vim.api.nvim_get_current_buf())

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "glsl",
      callback = function(ev)
        setup_buf(ev.buf)
      end,
    })
  end,
}
