# Generated Code Do Not Modify
# package org.apache.xmlrpc

defmodule XmlRpcException do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Exception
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
      JR.lset(f, :code, p_code)
      JR.lset(f, :message, p_message)
        Exception.jinit(this, JR.lget(f, :message))
        XmlRpcException.jinitfields(this)
    end)
  end
end


