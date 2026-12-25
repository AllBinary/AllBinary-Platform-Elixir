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

defmodule HighScoresPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [ColorChangeListener, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_setHighScores), do: HighScores
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :highScores, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :charHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        JR.rput(this, :highScores, NullHighScoresSingletonFactory.jm_getInstance())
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
        nil
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :charHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_colorChangeEvent = p_eventObject
        JR.rput(this, :basicColor, JR.call(l_colorChangeEvent, :jm_getBasicColorP, []))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_width = JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastWidth, [])
        l_height = JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHeight, [])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.call(this, :jm_getBasicColorP, []), :jm_intValue, [])])
        l_heading = JR.call(JR.get(this, :highScores), :jm_getHeading, [])
        l_topScoresWidth = (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [l_heading]), 1))
        l_charHeight = JR.get(this, :charHeight)
        JR.call(p_graphics, :jm_drawString, [l_heading, JR.int32((Bitwise.bsr(l_width, 1)) - l_topScoresWidth), l_charHeight, JR.get(this, :anchor)])
        JR.call(p_graphics, :jm_drawString, [JR.call(JR.get(this, :highScores), :jm_getColumnOneHeading, []), 10, JR.int32(l_charHeight * 3), JR.get(this, :anchor)])
        l_columnTwoHeading = JR.call(JR.get(this, :highScores), :jm_getColumnTwoHeading, [])
        l_columnTwoHeadingWidth = JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [l_columnTwoHeading])
        JR.call(p_graphics, :jm_drawString, [l_columnTwoHeading, JR.int32(JR.int32(l_width - 10) - l_columnTwoHeadingWidth), JR.int32(l_charHeight * 3), JR.get(this, :anchor)])
        JR.lset(f, :index, 4)
        JR.lset(f, :largestSecondColumnWidth, l_columnTwoHeadingWidth)
        l_list = JR.call(JR.get(this, :highScores), :jm_getList, [])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :vectorIndex, 0)
        JR.lset(f, :highScore, nil)
        JR.jwhile(fn -> ((JR.lget(f, :vectorIndex) < l_size) && (JR.int32(l_charHeight * JR.lget(f, :index)) < JR.int32(l_height - (JR.int32(l_charHeight * 2))))) end, fn ->
            JR.lset(f, :highScore, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :vectorIndex)))
            l_nextScoreWidth = JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.call(JR.lget(f, :highScore), :jm_getScoreString, [])])
            if (l_nextScoreWidth > JR.lget(f, :largestSecondColumnWidth)) do
                JR.lset(f, :largestSecondColumnWidth, l_nextScoreWidth)
            end
            JR.lpostinc(f, :vectorIndex, 1, :int32)
        end)
        JR.lset(f, :vectorIndex, 0)
        JR.jwhile(fn -> ((JR.lget(f, :vectorIndex) < l_size) && (JR.int32(l_charHeight * JR.lget(f, :index)) < JR.int32(l_height - (JR.int32(l_charHeight * 2))))) end, fn ->
            JR.lset(f, :highScore, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :vectorIndex)))
            JR.call(p_graphics, :jm_drawString, [JR.call(JR.lget(f, :highScore), :jm_getName, []), 10, JR.int32(l_charHeight * JR.lget(f, :index)), JR.get(this, :anchor)])
            JR.call(p_graphics, :jm_drawString, [JR.call(JR.lget(f, :highScore), :jm_getScoreString, []), JR.int32(JR.int32(l_width - 10) - JR.lget(f, :largestSecondColumnWidth)), JR.int32(l_charHeight * JR.lget(f, :index)), JR.get(this, :anchor)])
            JR.lpostinc(f, :index, 1, :int32)
            JR.lpostinc(f, :vectorIndex, 1, :int32)
        end)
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


  def jm_setHighScores(this, p_highScores) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :highScores, p_highScores)
    end)
  end
end


