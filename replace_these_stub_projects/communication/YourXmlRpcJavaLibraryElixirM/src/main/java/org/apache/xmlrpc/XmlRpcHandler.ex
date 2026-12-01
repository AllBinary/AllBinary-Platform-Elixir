# Generated Code Do Not Modify
# package org.apache.xmlrpc

defmodule XmlRpcHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(_), do: nil



  def jm_execute(this, p_method, p_params) when (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :method, p_method)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "execute")})
    end)
  end
end


