# Generated Code Do Not Modify
# package org.osgi.framework

defmodule Constants do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_BUNDLE_SYMBOLICNAME(), do: JR.static_get(__MODULE__, :BUNDLE_SYMBOLICNAME, fn -> nil end)
  def jstatic_set_BUNDLE_SYMBOLICNAME(value), do: JR.static_put(__MODULE__, :BUNDLE_SYMBOLICNAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :BUNDLE_SYMBOLICNAME, fn -> jstatic_set_BUNDLE_SYMBOLICNAME(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) end)
    end)
    nil
  end
end


