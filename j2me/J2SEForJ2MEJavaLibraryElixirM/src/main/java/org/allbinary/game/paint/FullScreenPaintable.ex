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
# package org.allbinary.game.paint

# J2SE Swing
defmodule FullScreenPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfo, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :FULLSCREEN_TEXT, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :Y, 0)
    JR.put(this, :beginWidth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :FULLSCREEN_TEXT, "F11 - Toggle Fullscreen")
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        
    nil
  end


  def jm_getInstance() do
    FullScreenPaintable.jnew()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :Y, JR.int32(4 * JR.call(l_font, :jm_getHeight, [])))
        JR.put(this, :beginWidth, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.get(this, :FULLSCREEN_TEXT)]), 1)))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_halfWidth = JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, [])
        l_height = JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, [])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :FULLSCREEN_TEXT), JR.int32(l_halfWidth - JR.get(this, :beginWidth)), JR.int32(l_height - JR.get(this, :Y)), JR.get(this, :anchor)])
    end)
  end
end


