#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule SelectableTextItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABTextItem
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
        ABTextItem.jinit(this, p_label, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
        SelectableTextItem.jinitfields(this)
    end)
  end


  def jm_isFocusable(this) do
    _ = this
    true
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_stringComponent = JR.call(this, :jm_getLabelStringComponent, [])
        if (l_stringComponent != nil) do
            JR.call(p_graphics, :jm_setColor, [JR.call(JR.call(l_stringComponent, :jm_getForegroundBasicColor, []), :jm_intValue, [])])
        end
        JR.call(p_graphics, :jm_drawString, [JR.call(this, :jm_getLabel, []), JR.int32(p_x + 2), p_y, 0])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ABTextItem, :jm_paintXY, [this, a1, a2, a3])
end


