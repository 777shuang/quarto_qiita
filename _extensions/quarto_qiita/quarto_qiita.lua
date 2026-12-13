function Callout(el)
  local callout_types = {
    none = "info",
    note = "info",
    important = "info",
    tip = "info",
    warning = "warn",
    caution = "alert",
  }
  local callout_qiita = callout_types[el.type]
  if callout_qiita then
    local content = el.content
    if pandoc.utils.type(content) == "Block" then
      content = { content }
    end

    local blocks = {
      pandoc.RawBlock("markdown", ":::note " .. callout_qiita)
    }
    for _, block in ipairs(content) do
      table.insert(blocks, block)
    end
    table.insert(blocks, pandoc.RawBlock("markdown", ":::"))
    return blocks
  end
  return el
end
