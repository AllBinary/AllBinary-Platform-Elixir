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
# package org.allbinary.graphics.paint

defmodule SimpleTextPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :text, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :topScoresWidth, 0)
    JR.put(this, :fontHeight, 0)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        
        
        JR.put(this, :topScoresWidth, 0)
        JR.put(this, :fontHeight, 0)
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jnew(p_text, p_basicColor) when (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text, p_basicColor)
    this
  end

  def jinit(this, p_text, p_basicColor) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :text, p_text)
        JR.rput(this, :basicColor, p_basicColor)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :topScoresWidth, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.get(this, :text)]), 1)))
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_width = JR.aget(JR.call(JR.get(this, :displayInfoSingleton), :jm_getLast, []), JR.get(JR.get(this, :displayInfoSingleton), :WIDTH))
        JR.call(p_graphics, :jm_setColor, [JR.call(__MODULE__.jm_getBasicColorP(this), :jm_intValue, [])])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :text), JR.int32((Bitwise.bsr(l_width, 1)) - JR.get(this, :topScoresWidth)), JR.get(this, :fontHeight), JR.get(this, :anchor)])
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :text, p_text)
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end

  def jm_setText(this, a1), do: JR.scall(Paintable, :jm_setText, [this, a1])


  def jm_getText(this) do
    _ = this
    JR.get(this, :text)
  end
end


