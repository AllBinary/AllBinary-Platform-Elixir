# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABTextItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomCustomItem
  def jinterfaces(), do: [ABCustomItemInterface]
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


  def jnew(p_label, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_label, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CustomCustomItem.jinit(this, p_label, p_backgroundBasicColor, p_foregroundBasicColor)
        ABTextItem.jinitfields(this)
    end)
  end


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(CustomCustomItem, :jm_keyPressed, [this, a1])


  def jm_paintUnselected(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintUnselected(this, a1, a2, a3), do: JR.scall(CustomCustomItem, :jm_paintUnselected, [this, a1, a2, a3])


  def jm_getLabelStringComponent(this) do
    _ = this
    ABStringComponent.jstatic_NULL_STRING_COMPONENT()
  end


  def jm_getMinimumWidth(this) do
    _ = this
    JR.scall(CustomCustomItem, :jm_getMinimumWidth, [this])
  end


  def jm_getMinimumHeight(this) do
    _ = this
    JR.scall(CustomCustomItem, :jm_getMinimumHeight, [this])
  end


  def jm_getLabel(this) do
    _ = this
    JR.scall(CustomCustomItem, :jm_getLabel, [this])
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CustomCustomItem, :jm_paintXY, [this, p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(CustomCustomItem, :jm_paintXY, [this, a1, a2, a3])
end


