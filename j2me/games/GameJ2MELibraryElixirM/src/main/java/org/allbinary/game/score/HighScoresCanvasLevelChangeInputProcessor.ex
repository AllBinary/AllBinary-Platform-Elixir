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
# package org.allbinary.game.score

defmodule HighScoresCanvasLevelChangeInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScoresCanvasInputProcessor
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :INSTRUCTIONS, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :INSTRUCTIONS, "(Right = Next Track, Left = Previous Track)")
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jnew(p_highScoresCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_highScoresCanvas)
    this
  end

  def jinit(this, p_highScoresCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HighScoresCanvasInputProcessor.jinit(this, p_highScoresCanvas)
        HighScoresCanvasLevelChangeInputProcessor.jinitfields(this)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_addListener, [this])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_removeListener, [this])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_list = JR.call(this, :jm_getGameKeyEventList, [])
            l_size = JR.call(l_list, :jm_size, [])
            (jloop_n80083 = fn jloop_n80083, l_index ->
              if (l_index < l_size) do
                l_anyType = JR.aget(JR.get(l_list, :objectArray), l_index)
                l_key = GameKeyEventUtil.jm_getKey(l_anyType)
                if (l_key == MidpCanvas.jstatic_RIGHT()) do
                    JR.call(JR.call(JR.call(this, :jm_getHighScoresCanvas, []), :jm_getGameInfo, []), :jm_nextGameLevel, [])
                else
                    if (l_key == MidpCanvas.jstatic_LEFT()) do
                    JR.call(JR.call(JR.call(this, :jm_getHighScoresCanvas, []), :jm_getGameInfo, []), :jm_previousGameLevel, [])
                end
                end
                JR.call(JR.call(this, :jm_getHighScoresCanvas, []), :jm_executeUpdate, [])
                jloop_n80083.(jloop_n80083, JR.int32(l_index + 1))
              end
            end
            jloop_n80083.(jloop_n80083, 0))
            JR.call(l_list, :jm_clear, [])
        end)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_width = JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastWidth, [])
        l_topScoresWidth = (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.get(this, :INSTRUCTIONS)]), 1))
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :INSTRUCTIONS), JR.int32((Bitwise.bsr(l_width, 1)) - l_topScoresWidth), JR.int32(JR.get(this, :fontHeight) * 2), JR.get(this, :anchor)])
    end)
  end
end


