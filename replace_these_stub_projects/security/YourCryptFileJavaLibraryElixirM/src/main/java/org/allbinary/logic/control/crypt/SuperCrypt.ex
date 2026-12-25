# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

defmodule SuperCrypt do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_encrypt), do: String
  def jparam_type(:jm_decrypt), do: String
  def jparam_type(_), do: nil

def jstatic_KEYMAX(), do: JR.static_get(__MODULE__, :KEYMAX, fn -> 0 end)
  def jstatic_set_KEYMAX(value), do: JR.static_put(__MODULE__, :KEYMAX, value)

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


  def jnew(p_key) when is_integer(p_key) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_key)
    this
  end

  def jinit(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_encrypt(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    nil
  end


  def jm_decrypt(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    nil
  end
end


