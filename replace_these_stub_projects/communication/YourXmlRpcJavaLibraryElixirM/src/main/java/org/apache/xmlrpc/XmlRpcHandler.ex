# Generated Code Do Not Modify
# package org.apache.xmlrpc

defmodule XmlRpcHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_execute(this, p_method, p_params) when (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "execute")})
    end)
  end
end


