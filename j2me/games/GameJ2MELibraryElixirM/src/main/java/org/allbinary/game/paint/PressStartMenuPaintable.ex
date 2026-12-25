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

defmodule PressStartMenuPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfo, nil)
    JR.put(this, :PRESS_START, nil)
    JR.put(this, :KEY_START, nil)
    JR.put(this, :MENU_START, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :startString, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :flash, false)
    JR.put(this, :anchor, 0)
    JR.put(this, :beginWidth, 0)
    JR.put(this, :line, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :PRESS_START, "Press Screen To Start")
        JR.rput(this, :KEY_START, "Press or Click F2 To Begin")
        JR.rput(this, :MENU_START, "Press Start From The Menu To Begin")
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :startString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(1100))
        
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        
    nil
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
        if JR.call(TouchScreenFactory.jm_getInstance(), :jm_isTouch, []) do
            JR.rput(this, :startString, JR.get(this, :PRESS_START))
        else
            if AppletUtil.jm_isAppletLoader(this) do
            JR.rput(this, :startString, JR.get(this, :KEY_START))
        else
            JR.rput(this, :startString, JR.get(this, :MENU_START))
        end
        end
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :beginWidth, (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.get(this, :startString)]), 1)))
        JR.put(this, :line, JR.int32((JR.int32(4 * MyFontProcessor.jm_defaultCharWidth(l_font))) + (Bitwise.bsr(JR.call(l_font, :jm_getHeight, []), 1))))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, []) do
            if __MODULE__.jm_isFlash(this) do
                __MODULE__.jm_setFlash(this, false)
            else
                __MODULE__.jm_setFlash(this, true)
            end
        end
        if __MODULE__.jm_isFlash(this) do
            JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
            JR.call(p_graphics, :jm_drawString, [JR.get(this, :startString), JR.int32(JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, []) - JR.get(this, :beginWidth)), JR.int32(JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, []) - JR.get(this, :line)), JR.get(this, :anchor)])
        end
    end)
  end


  def jm_setFlash(this, p_flash) when is_boolean(p_flash) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :flash, p_flash)
    end)
  end

  def jm_setFlash(this, a1), do: JR.scall(Paintable, :jm_setFlash, [this, a1])


  def jm_isFlash(this) do
    _ = this
    JR.get(this, :flash)
  end
end


