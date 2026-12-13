Callout = function(el)
	local callout_types = {
		none = "info",
		note = "info",
		important = "info",
		tip = "info",
		warning = "warn",
		caution = "alert"
	}
	local callout_qiita = callout_types[el.type]
	if callout_qiita then
		local content = el.content
		if pandoc.utils.type(content) == "Block" then
			content = {
				content
			}
		end
		local blocks
		do
			local _tab_0 = {
				pandoc.RawBlock("markdown", ":::note " .. tostring(callout_qiita))
			}
			local _idx_0 = 1
			for _key_0, _value_0 in pairs(content) do
				if _idx_0 == _key_0 then
					_tab_0[#_tab_0 + 1] = _value_0
					_idx_0 = _idx_0 + 1
				else
					_tab_0[_key_0] = _value_0
				end
			end
			_tab_0[#_tab_0 + 1] = pandoc.RawBlock("markdown", ":::")
			blocks = _tab_0
		end
		return blocks
	end
	return el
end
