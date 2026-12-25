# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABTextFieldItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABTextItem
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLabel), do: String
  def jparam_type(:jm_setString), do: String
  def jparam_type(:jm_setBackgroundBasicColorP), do: BasicColor
  def jparam_type(:jm_setForegroundBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :font, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_canvas, p_visitor, p_label, p_value, p_maxSize, p_layout, p_altText, p_font, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_value) or is_nil(p_value)) and is_integer(p_maxSize) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_canvas, p_visitor, p_label, p_value, p_maxSize, p_layout, p_altText, p_font, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_canvas, p_visitor, p_label, p_value, p_maxSize, p_layout, p_altText, p_font, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_value) or is_nil(p_value)) and is_integer(p_maxSize) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABTextItem.jinit(this, p_label, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
        ABTextFieldItem.jinitfields(this)
        JR.rput(this, :font, p_font)
    end)
  end


  def jm_getLabel(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_setLabel(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setLabel(this, a1), do: JR.scall(ABTextItem, :jm_setLabel, [this, a1])


  def jm_getString(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_setString(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setString(this, a1), do: JR.scall(ABTextItem, :jm_setString, [this, a1])


  def jm_setFocus(this, p_state) when is_boolean(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setFocus(this, a1), do: JR.scall(ABTextItem, :jm_setFocus, [this, a1])


  def jm_getFontHeight(this) do
    _ = this
    JR.call(JR.get(this, :font), :jm_getHeight, [])
  end


  def jm_setBackgroundBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setForegroundBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


