# Generated Code Do Not Modify
# package org.allbinary.graphics.font

#OpenGLESBaseJavaLibrary
defmodule FontDebugBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(_), do: nil

def jstatic_instanceBase(), do: JR.static_get(__MODULE__, :instanceBase, fn -> FontDebugBase.jnew() end)
  def jstatic_set_instanceBase(value), do: JR.static_put(__MODULE__, :instanceBase, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :SET_FONT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :SET_FONT, "setFont")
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, FontDebugBase.jstatic_instanceBase()})
    end)
  end


  def jm_debugMetrics(this, p_currentFont, p_convertedTextSize, p_displayMetrics, p_stringBuffer) when is_number(p_convertedTextSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentFont, p_currentFont)
      JR.lset(f, :convertedTextSize, p_convertedTextSize)
      JR.lset(f, :displayMetrics, p_displayMetrics)
      JR.lset(f, :stringBuffer, p_stringBuffer)
        nil
    end)
  end


  def jm_debugDpi(this, p_densityDpi, p_stringBuffer) when is_integer(p_densityDpi) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :densityDpi, p_densityDpi)
      JR.lset(f, :stringBuffer, p_stringBuffer)
        nil
    end)
  end


  def jm_debugDimension(this, p_currentFont, p_convertedTextSize, p_longestDimensionTotalPixels, p_stringBuffer) when is_number(p_convertedTextSize) and is_integer(p_longestDimensionTotalPixels) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentFont, p_currentFont)
      JR.lset(f, :convertedTextSize, p_convertedTextSize)
      JR.lset(f, :longestDimensionTotalPixels, p_longestDimensionTotalPixels)
      JR.lset(f, :stringBuffer, p_stringBuffer)
        nil
    end)
  end
end


