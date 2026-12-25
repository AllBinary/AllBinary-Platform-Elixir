# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

defmodule ContextConfigurationPathUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getAbFile, 1), do: true
  def jstatic_method?(:jm_getAbPath, 1), do: true
  def jstatic_method?(:jm_getPath, 0), do: true
  def jstatic_method?(:jm_getFileName, 1), do: true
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


  def jm_getAbFile(p_contextName) when (is_binary(p_contextName) or is_nil(p_contextName)) do
    nil
  end


  def jm_getAbPath(p_contextName) when (is_binary(p_contextName) or is_nil(p_contextName)) do
    nil
  end


  def jm_getPath() do
    nil
  end


  def jm_getFileName(p_contextName) when (is_binary(p_contextName) or is_nil(p_contextName)) do
    nil
  end
end


