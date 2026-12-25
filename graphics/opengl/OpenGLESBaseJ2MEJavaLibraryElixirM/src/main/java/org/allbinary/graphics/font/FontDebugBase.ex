# Generated Code Do Not Modify
# package org.allbinary.graphics.font

#OpenGLESBaseJ2MEJavaLibrary
defmodule FontDebugBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceBase(), do: JR.static_get(__MODULE__, :instanceBase, fn -> nil end)
  def jstatic_set_instanceBase(value), do: JR.static_put(__MODULE__, :instanceBase, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceBase, fn -> jstatic_set_instanceBase(FontDebugBase.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SET_FONT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SET_FONT, "setFont")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FontDebugBase.jstatic_instanceBase()
  end


  def jm_debugMetrics(this, p_currentFont, p_convertedTextSize, p_displayMetrics, p_stringBuffer) when is_number(p_convertedTextSize) do
    p_convertedTextSize = JR.f32(p_convertedTextSize)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_debugDpi(this, p_densityDpi, p_stringBuffer) when is_integer(p_densityDpi) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_debugDimension(this, p_currentFont, p_convertedTextSize, p_longestDimensionTotalPixels, p_stringBuffer) when is_number(p_convertedTextSize) and is_integer(p_longestDimensionTotalPixels) do
    p_convertedTextSize = JR.f32(p_convertedTextSize)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


