-- Pandoc supplies the Lua runtime. Transform output only, never source files.
local function fail(message)
  error('Thesis export: ' .. message, 0)
end

local function run(command, arguments, input)
  local ok, output = pcall(pandoc.pipe, command, arguments, input or '')
  if not ok then fail(command .. ' failed: ' .. tostring(output)) end
  return output
end

local function page_break()
  return pandoc.RawBlock('openxml',
    '<w:p><w:r><w:br w:type="page"/></w:r></w:p>')
end

function Pandoc(doc)
  local configured = doc.meta['thesis-structural-headings'] or {}
  local seen, identifiers = {}, {}
  local figure_count = 0
  local function emit_header(header, blocks)
    if header.identifier ~= '' then
      if identifiers[header.identifier] then fail('duplicate heading identifier: ' .. header.identifier) end
      identifiers[header.identifier] = true
    end
    if header.level == 1 then blocks:insert(page_break()) end
    blocks:insert(header)
  end
  local function transform_header(header)
    local text = pandoc.utils.stringify(header.content)
    local number = text:match('^(%d+[%.%d]*)%s')
    local blocks = pandoc.List()
    if number then
      number = number:gsub('%.$', '')
      if seen[number] then fail('duplicate heading number: ' .. number) end
      local parts, parent = {}, ''
      for part in number:gmatch('%d+') do parts[#parts + 1] = part end
      for i = 1, #parts - 1 do
        parent = parent == '' and parts[i] or (parent .. '.' .. parts[i])
        if not seen[parent] then
          if not configured[parent] then fail('missing parent heading: ' .. parent) end
          local title = pandoc.utils.stringify(configured[parent])
          emit_header(pandoc.Header(i, {pandoc.Str(title)},
            pandoc.Attr('thesis-parent-' .. parent:gsub('%.', '-'))), blocks)
          seen[parent] = true
          io.stderr:write('Inserted configured structural heading: ' .. title .. '\n')
        end
      end
      header.level = #parts
      seen[number] = true
    elseif text == 'References' then
      header.level = 1
    else
      -- The repository's source headings start at ## rather than #.
      header.level = math.max(1, header.level - 1)
    end
    emit_header(header, blocks)
    return blocks
  end
  local function transform_image(image)
    if image.src:match('^https?://') then
      fail('download and verify remote figure before exporting: ' .. image.src)
    end
    local mime, contents = pandoc.mediabag.fetch(image.src)
    if not contents then fail('missing image: ' .. image.src) end
    if mime == 'image/svg+xml' or image.src:lower():match('%.svg$') then
      figure_count = figure_count + 1
      local name = 'thesis-svg-' .. figure_count .. '.png'
      local png = run('rsvg-convert', {'--format=png', '--zoom=2'}, contents)
      pandoc.mediabag.insert(name, 'image/png', png)
      image.src = name
      image.attributes.width = image.attributes.width or '6in'
    end
    return image
  end
  local function transform_code(block)
    if not block.classes:includes('mermaid') then return nil end
    figure_count = figure_count + 1
    local name = 'thesis-mermaid-' .. figure_count .. '.png'
    local png = pandoc.system.with_temporary_directory('thesis-mermaid', function(dir)
      local source = pandoc.path.join({dir, 'diagram.mmd'})
      local target = pandoc.path.join({dir, 'diagram.png'})
      local handle = assert(io.open(source, 'w'))
      handle:write(block.text); handle:close()
      run('mmdc', {'--input', source, '--output', target,
        '--backgroundColor', 'white', '--scale', '2', '--quiet'})
      handle = assert(io.open(target, 'rb'))
      local bytes = handle:read('*a'); handle:close()
      return bytes
    end)
    pandoc.mediabag.insert(name, 'image/png', png)
    return pandoc.Para({pandoc.Image({pandoc.Str('Experimental procedure flowchart')},
      name, '', pandoc.Attr('', {}, {height='8in'}))})
  end
  return doc:walk({
    Header = transform_header,
    Image = transform_image,
    CodeBlock = transform_code,
    RawBlock = function(block)
      if block.format == 'html' and block.text:match('^%s*<!%-%-') then return {} end
    end
  })
end
