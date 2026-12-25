# Generated Code Do Not Modify
# package org.apache.xmlrpc

defmodule XmlRpcException do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Exception
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_code, p_message) when is_integer(p_code) and (is_binary(p_message) or is_nil(p_message)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_code, p_message)
    this
  end

  def jinit(this, p_code, p_message) when is_integer(p_code) and (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_message)
        XmlRpcException.jinitfields(this)
    end)
  end
end


