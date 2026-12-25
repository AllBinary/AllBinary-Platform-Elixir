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

#AndroidToJ2ME
defmodule OwnershipPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :displayInfo, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :COPYRIGHT, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :color, 0)
    JR.put(this, :anchor, 0)
    JR.put(this, :COPYRIGHT_Y, 0)
    JR.put(this, :beginWidth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :COPYRIGHT, "AllBinary Copyright (c) 2011")
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        JR.put(this, :color, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        
    nil
  end


  def jm_getInstance() do
    OwnershipPaintable.jnew()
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
        JR.put(this, :COPYRIGHT_Y, JR.int32(2 * JR.call(l_font, :jm_getHeight, [])))
        JR.put(this, :beginWidth, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.get(this, :COPYRIGHT)]), 1)))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
        JR.put(this, :color, JR.call(p_basicColor, :jm_intValue, []))
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :color)])
        l_halfWidth = JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, [])
        l_height = JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, [])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :COPYRIGHT), JR.int32(l_halfWidth - JR.get(this, :beginWidth)), JR.int32(l_height - JR.get(this, :COPYRIGHT_Y)), JR.get(this, :anchor)])
    end)
  end
end


