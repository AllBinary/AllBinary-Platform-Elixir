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
# package org.allbinary.game.displayable.canvas

defmodule StartIntermissionPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitUpdatePaintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :fontDebugFactory, nil)
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :gameCanvas, nil)
    JR.put(this, :stringArray, nil)
    JR.put(this, :fontSize, 0)
    JR.put(this, :font, nil)
    JR.put(this, :lastWidth, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :color, 0)
    JR.put(this, :lineYOffsetArray, nil)
    JR.put(this, :hasChanged, false)
    JR.put(this, :anchor, 0)
    JR.put(this, :fontHeightP, 0)
    JR.put(this, :BEGIN_LEVEL, nil)
    JR.put(this, :EMPTY_STRING, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :fontDebugFactory, FontDebugFactory.jm_getInstance())
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
        JR.rput(this, :lineYOffsetArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.put(this, :hasChanged, true)
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        JR.rput(this, :BEGIN_LEVEL, "Begin Level ")
        JR.rput(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_gameCanvas, p_stringArray, p_basicColor, p_font) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas, p_stringArray, p_basicColor, p_font)
    this
  end

  def jinit(this, p_gameCanvas, p_stringArray, p_basicColor, p_font) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InitUpdatePaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameCanvas, p_gameCanvas)
        JR.rput(this, :stringArray, p_stringArray)
        JR.rput(this, :lastWidth, JR.anew(JR.alength(JR.get(this, :stringArray)), 0, "I"))
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
        JR.put(this, :color, JR.call(p_basicColor, :jm_intValue, []))
        JR.put(this, :fontSize, JR.call(p_font, :jm_getSize, []))
        JR.rput(this, :font, p_font)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeightP, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_existingFont = JR.call(p_graphics, :jm_getFont, [])
        JR.call(JR.get(this, :fontDebugFactory), :jm_setFont, [JR.get(this, :font), p_graphics])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.get(this, :basicColor), JR.get(this, :color)])
        JR.lset(f, :beginWidth, 0)
        (jloop_n83868 = fn jloop_n83868, l_index ->
          if (l_index >= 0) do
            if JR.get(this, :hasChanged) do
                JR.aset(JR.get(this, :lastWidth), l_index, (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.aget(JR.get(this, :stringArray), l_index)]), 1)))
            end
            JR.lset(f, :beginWidth, JR.aget(JR.get(this, :lastWidth), l_index))
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :stringArray), l_index), JR.int32(JR.call(l_displayInfo, :jm_getLastHalfWidth, []) - JR.lget(f, :beginWidth)), JR.int32(JR.call(l_displayInfo, :jm_getLastHalfHeight, []) - JR.aget(JR.get(this, :lineYOffsetArray), l_index)), JR.get(this, :anchor)])
            jloop_n83868.(jloop_n83868, JR.int32(l_index - 1))
          end
        end
        jloop_n83868.(jloop_n83868, JR.int32(JR.alength(JR.get(this, :lineYOffsetArray)) - 1)))
        JR.put(this, :hasChanged, false)
        JR.call(JR.get(this, :fontDebugFactory), :jm_setFont, [l_existingFont, p_graphics])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_level = JR.call(JR.call(JR.call(JR.get(this, :gameCanvas), :jm_getLayerManager, []), :jm_getGameInfo, []), :jm_getCurrentLevel, [])
        JR.aset(JR.get(this, :stringArray), 0, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :BEGIN_LEVEL)]), :jm_appendint, [l_level]), :jm_toString, []))
        (jloop_n84614 = fn jloop_n84614, l_index ->
          if (l_index >= 1) do
            JR.aset(JR.get(this, :stringArray), l_index, JR.get(this, :EMPTY_STRING))
            jloop_n84614.(jloop_n84614, JR.int32(l_index - 1))
          end
        end
        jloop_n84614.(jloop_n84614, JR.int32(JR.alength(JR.get(this, :stringArray)) - 1)))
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
end


