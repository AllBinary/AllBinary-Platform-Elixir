# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABStringComponent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setForegroundBasicColor), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_NULL_STRING_COMPONENT(), do: JR.static_get(__MODULE__, :NULL_STRING_COMPONENT, fn -> nil end)
  def jstatic_set_NULL_STRING_COMPONENT(value), do: JR.static_put(__MODULE__, :NULL_STRING_COMPONENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_STRING_COMPONENT, fn -> jstatic_set_NULL_STRING_COMPONENT(ABStringComponent.jnew(JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE))) end)
    end)
    nil
  end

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


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.get(BasicColorFactory.jm_getInstance(), :WHITE)
  end


  def jnew(p_backgroundBasicColor, p_foregroundBasicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_backgroundBasicColor, p_foregroundBasicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.get(BasicColorFactory.jm_getInstance(), :WHITE)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


