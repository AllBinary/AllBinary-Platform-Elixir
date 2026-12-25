# Generated Code Do Not Modify
# package org.allbinary

defmodule KotlinUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isKotlin, 0), do: true
  def jstatic_method?(:jm_getShortName, 0), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isKotlin() do
    false
  end


  def jm_getShortName() do
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end
end


