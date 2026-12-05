local function complete_packages()
  return vim.tbl_map(function(pack)
    return pack.spec.name
  end, vim.pack.get())
end

vim.api.nvim_create_user_command('PackUpdate', function(info)
  if #info.fargs ~= 0 then
    vim.pack.update(info.fargs, { force = info.bang })
  else
    vim.pack.update(nil, { force = info.bang })
  end
end, {
  desc = 'Update packages',
  nargs = '*',
  bang = true,
  complete = complete_packages,
})

vim.api.nvim_create_user_command('PackUpdateOffline', function(info)
  if #info.fargs ~= 0 then
    vim.pack.update(info.fargs, { offline = true })
  else
    vim.pack.update(nil, { offline = true })
  end
end, {
  desc = 'Update packages (offline)',
  nargs = '*',
  complete = complete_packages,
})

vim.api.nvim_create_user_command('PackDelete', function(info)
  vim.pack.del(info.fargs, { force = info.bang })
end, {
  desc = 'Delete packages',
  nargs = '+',
  bang = true,
  complete = complete_packages,
})
