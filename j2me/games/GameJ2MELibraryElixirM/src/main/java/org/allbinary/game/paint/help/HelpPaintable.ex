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
# package org.allbinary.game.paint.help

defmodule HelpPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfo, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :title, nil)
    JR.put(this, :inputInfo, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :titleBeginWidth, 0)
    JR.put(this, :beginWidthArray, nil)
    JR.put(this, :charHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.put(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        JR.put(this, :inputInfo, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []))
        
        
        JR.put(this, :beginWidthArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        
    nil
  end


  def jnew(p_title, p_backgroundBasicColor, p_basicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_backgroundBasicColor, p_basicColor)
    this
  end

  def jinit(this, p_title, p_backgroundBasicColor, p_basicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.put(this, :title, p_title)
        JR.put(this, :basicColor, p_basicColor)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :titleBeginWidth, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.get(this, :title)]), 1)))
        JR.put(this, :charHeight, JR.call(l_font, :jm_getHeight, []))
        l_size = JR.alength(JR.get(this, :inputInfo))
        (jloop_n66708 = fn jloop_n66708, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :beginWidthArray), l_index, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.aget(JR.get(this, :inputInfo), l_index)]), 1)))
            jloop_n66708.(jloop_n66708, JR.int32(l_index + 1))
          end
        end
        jloop_n66708.(jloop_n66708, 0))
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_setInputInfoP(this, p_inputInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :inputInfo, p_inputInfo)
        JR.put(this, :beginWidthArray, JR.anew(JR.alength(JR.get(this, :inputInfo)), 0, "I"))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_halfWidth = JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, [])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(this, :basicColor), :jm_intValue, [])])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :title), JR.int32(l_halfWidth - JR.get(this, :titleBeginWidth)), JR.get(this, :charHeight), JR.get(this, :anchor)])
        l_size = JR.alength(JR.get(this, :inputInfo))
        (jloop_n67396 = fn jloop_n67396, l_index ->
          if (l_index < l_size) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :inputInfo), l_index), JR.int32(l_halfWidth - JR.aget(JR.get(this, :beginWidthArray), l_index)), JR.int32((JR.int32(l_index + 3)) * JR.get(this, :charHeight)), JR.get(this, :anchor)])
            jloop_n67396.(jloop_n67396, JR.int32(l_index + 1))
          end
        end
        jloop_n67396.(jloop_n67396, 0))
    end)
  end
end


