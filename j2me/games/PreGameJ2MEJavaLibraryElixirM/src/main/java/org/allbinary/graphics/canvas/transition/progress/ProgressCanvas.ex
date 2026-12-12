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
# package org.allbinary.graphics.canvas.transition.progress

defmodule ProgressCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RunnableCanvas
  def jinterfaces(), do: [PaintableInterface, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_init), do: AllBinaryMidlet
  def jparam_type(:jm_update), do: Graphics
  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paint2), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hasPainted, false)
    JR.put(this, :backgroundBasicColor, nil)
    JR.put(this, :GAUGE_PAINTABLE, nil)
    JR.put(this, :maxValue, 0.0)
    JR.put(this, :gauge, nil)
    JR.put(this, :TEXT, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :allbinaryMidlet, nil)
    JR.put(this, :value, 0.0)
    JR.put(this, :text, nil)
    JR.put(this, :background, false)
    JR.put(this, :paintable, nil)
    JR.put(this, :inProgress, false)
    JR.put(this, :IN_GAME_PROCESSOR, nil)
    JR.put(this, :inGameProcessor, nil)
    JR.put(this, :progressEndListener, nil)
    JR.put(this, :backgroundLabel, nil)
    JR.put(this, :START_BACKGROUND, nil)
    JR.put(this, :ADD_PORTION, nil)
    JR.put(this, :ADD_EARLY_PORTION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :GAUGE_PAINTABLE, ProgressPaintable.jnew(this))
        JR.put(this, :maxValue, 100.0)
        
        JR.put(this, :TEXT, JR.get(JR.get(this, :commonStrings), :LOADING))
        JR.put(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.put(this, :allbinaryMidlet, AllBinaryMidlet.jm_getNullInstance())
        
        JR.put(this, :text, JR.get(this, :TEXT))
        JR.put(this, :background, true)
        JR.put(this, :paintable, JR.get(this, :GAUGE_PAINTABLE))
        JR.put(this, :inProgress, false)
        JR.put(this, :IN_GAME_PROCESSOR, ProgressCanvas_Anon_IN_GAME_PROCESSOR_1.jnew())
        JR.put(this, :inGameProcessor, Processor.jm_getInstance())
        JR.put(this, :progressEndListener, ProgressEndListener.jstatic_instance())
        JR.put(this, :backgroundLabel, "Background AI Game Loading...")
        JR.put(this, :START_BACKGROUND, "startBackground")
        JR.put(this, :ADD_PORTION, "addPortion")
        JR.put(this, :ADD_EARLY_PORTION, "addEarlyPortion")
    nil
  end


  def jnew(p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RunnableCanvas.jinit(this, NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), JR.get(CanvasStrings.jm_getInstance(), :EMPTY_CHILD_NAME_LIST), false)
        ProgressCanvas.jinitfields(this)
        JR.put(this, :backgroundBasicColor, p_backgroundBasicColor)
        JR.put(this, :gauge, ABCustomGaugeItem.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.int32(JR.d2i(JR.get(this, :maxValue))), 0, p_backgroundBasicColor, p_foregroundBasicColor))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.call(JR.get(this, :gauge), :jm_setHeight, [JR.add(JR.call(l_font, :jm_getHeight, []), 2)])
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_init(this, p_gameMidlet) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :allbinaryMidlet, p_gameMidlet)
    end)
  end


  def jm_update(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getMaxValue(this) do
    _ = this
    JR.get(this, :maxValue)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :START_METHOD_NAME)])
        JR.call(this, :jm_setBackground, [true])
        JR.call(JR.get(this, :gauge), :jm_setHeight, [30])
        JR.call(JR.get(this, :gauge), :jm_setLabel, [JR.get(JR.get(this, :commonStrings), :PLEASE_WAIT)])
        JR.call(this, :jm_setText, [JR.get(this, :TEXT)])
        JR.call(this, :jm_setValue, [0])
        JR.put(this, :inGameProcessor, Processor.jm_getInstance())
        JR.put(this, :paintable, JR.get(this, :GAUGE_PAINTABLE))
        JR.put(this, :inProgress, true)
    end)
  end


  def jm_startBackground(this, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :START_BACKGROUND)])
        JR.call(this, :jm_setBackground, [p_background])
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.call(JR.get(this, :gauge), :jm_setLabel, [JR.get(this, :backgroundLabel)])
        JR.call(this, :jm_setText, [JR.get(this, :TEXT)])
        JR.call(this, :jm_setValue, [0])
        JR.put(this, :inGameProcessor, Processor.jm_getInstance())
        JR.put(this, :paintable, JR.get(this, :GAUGE_PAINTABLE))
    end)
  end

  def jm_startBackground(this, a1), do: JR.scall(RunnableCanvas, :jm_startBackground, [this, a1])


  def jm_endActual(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :allbinaryMidlet), :jm_commandAction, [JR.get(GameCommandsFactory.jm_getInstance(), :SHOW_GAME_CANVAS), NullCanvas.jstatic_NULL_CANVAS()])
        JR.put(this, :inProgress, false)
        JR.call(this, :jm_inGame, [])
    end)
  end


  def jm_inGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :progressEndListener), :jm_onEndEvent, [])
        JR.put(this, :inGameProcessor, JR.get(this, :IN_GAME_PROCESSOR))
    end)
  end


  def jm_end(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME)])
        JR.call(JR.get(this, :gauge), :jm_setValue, [JR.call(this, :jm_getMaxValue, [])])
        JR.call(this, :jm_endActual, [])
        JR.put(this, :paintable, NullPaintable.jm_getInstance())
    end)
  end


  def jm_endFromInitialLazyLoadingComplete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :progressEndListener), :jm_onEndEvent, [])
        JR.call(JR.get(this, :gauge), :jm_setValue, [JR.call(this, :jm_getMaxValue, [])])
        JR.put(this, :inGameProcessor, JR.get(this, :IN_GAME_PROCESSOR))
    end)
  end


  def jm_isInGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :inGameProcessor) == JR.get(this, :IN_GAME_PROCESSOR)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_endIfPaintedSinceStart(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addEarlyPortion(this, p_value, p_text, p_index) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setText, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_text]), :jm_append, [JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [p_index]), :jm_toString, [])]), :jm_toString, [])])
        JR.call(JR.get(this, :gauge), :jm_setValue, [JR.add(JR.call(JR.get(this, :gauge), :jm_getValue, []), (JR.call(this, :jm_getMaxValue, []) / (p_value * 1.0)))])
    end)
  end

  def jm_addEarlyPortion(this, a1, a2, a3), do: JR.scall(RunnableCanvas, :jm_addEarlyPortion, [this, a1, a2, a3])


  def jm_addPortion(this, p_value, p_text, p_index) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setText, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_text]), :jm_append, [JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [p_index]), :jm_toString, [])]), :jm_toString, [])])
        PreLogUtil.jm_put(JR.get(this, :text), this, JR.get(this, :ADD_PORTION))
        JR.call(JR.get(this, :gauge), :jm_setValue, [JR.add(JR.call(JR.get(this, :gauge), :jm_getValue, []), (JR.call(this, :jm_getMaxValue, []) / (p_value * 1.0)))])
    end)
  end

  def jm_addPortion(this, a1, a2, a3), do: JR.scall(RunnableCanvas, :jm_addPortion, [this, a1, a2, a3])


  def jm_addNormalPortion(this, p_value, p_text) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :text) != p_text) do
            PreLogUtil.jm_put(p_text, this, JR.get(this, :ADD_PORTION))
        end
        JR.call(this, :jm_setText, [p_text])
        JR.call(JR.get(this, :gauge), :jm_setValue, [JR.add(JR.call(JR.get(this, :gauge), :jm_getValue, []), (JR.call(this, :jm_getMaxValue, []) / (p_value * 1.0)))])
    end)
  end

  def jm_addNormalPortion(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_addNormalPortion, [this, a1, a2])


  def jm_setValue(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :value, (p_value * 1.0))
        JR.call(JR.get(this, :gauge), :jm_setValue, [(p_value * 1.0)])
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(RunnableCanvas, :jm_setValue, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_paint2(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(this, :backgroundBasicColor), :jm_intValue, [])])
        JR.call(p_graphics, :jm_fillRect, [0, 0, JR.call(JR.get(this, :displayInfo), :jm_getLastWidth, []), JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, [])])
        JR.call(JR.get(this, :gauge), :jm_paintXY, [p_graphics, 0, 0])
        JR.put(this, :hasPainted, true)
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :text, p_text)
    end)
  end

  def jm_setText(this, a1), do: JR.scall(RunnableCanvas, :jm_setText, [this, a1])


  def jm_getText(this) do
    _ = this
    JR.get(this, :text)
  end


  def jm_setBackground(this, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :background, p_background)
    end)
  end

  def jm_setBackground(this, a1), do: JR.scall(RunnableCanvas, :jm_setBackground, [this, a1])


  def jm_isBackground(this) do
    _ = this
    JR.get(this, :background)
  end
end


