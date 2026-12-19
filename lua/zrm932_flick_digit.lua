-- Left flicks send Shift+F1…F9 so they cannot enter the spelling buffer.
return function(key, env)
  local digit = key:repr():match("^Shift%+F([1-9])$")
  if not digit then
    return 2
  end

  local engine = env.engine
  if engine.context:is_composing() then
    engine.context:commit()
  end
  engine:commit_text(digit)
  return 1
end
