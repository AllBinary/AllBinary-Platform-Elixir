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

defmodule GameCommandCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MyCanvas
  def jinterfaces(), do: [GameMenuListener, DisplayChangeEventListener, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setMenuInputProcessor), do: BasicMenuInputProcessor
  def jparam_type(_), do: nil

def jstatic_id(), do: 0
  def jstatic_set_id(value), do: JR.static_put(__MODULE__, :id, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :repaintProcessor, nil)
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :backgroundBasicColor, nil)
    JR.put(this, :inputToGameKeyMapping, nil)
    JR.put(this, :gameKeyFactory, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :downGameKeyEventHandler, nil)
    JR.put(this, :upGameKeyEventHandler, nil)
    JR.put(this, :repaintBehavior, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :foregroundColor, 0)
    JR.put(this, :backgroundColor, 0)
    JR.put(this, :menuInputProcessor, nil)
    JR.put(this, :menuPaintable, nil)
    JR.put(this, :menuForm, nil)
    JR.put(this, :isSingleKeyRepeatableProcessing, false)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :repaintProcessor, JR.call(ScreenRepaintProcessorFactory.jm_getInstance(), :jm_create, [this]))
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        
        
        JR.rput(this, :inputToGameKeyMapping, JR.call(JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []), :jm_getInputMapping, []))
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        JR.rput(this, :downGameKeyEventHandler, DownGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :upGameKeyEventHandler, UpGameKeyEventHandler.jm_getInstance())
        
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        
        
        JR.rput(this, :menuInputProcessor, NoMenuInputProcessor.jm_getInstance())
        JR.rput(this, :menuPaintable, NullPaintable.jm_getInstance())
        JR.rput(this, :menuForm, PaintableForm.jm_getNullPaintableForm())
        JR.put(this, :isSingleKeyRepeatableProcessing, JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]))
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jnew(p_cmdListener, p_name, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cmdListener, p_name, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_cmdListener, p_name, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MyCanvas.jinit(this, p_name, JR.get(CanvasStrings.jm_getInstance(), :EMPTY_CHILD_NAME_LIST))
        GameCommandCanvas.jinitfields(this)
        JR.rput(this, :repaintBehavior, RepaintBehavior.jm_getInstance())
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
        JR.put(this, :foregroundColor, JR.call(JR.get(this, :foregroundBasicColor), :jm_intValue, []))
        JR.put(this, :backgroundColor, JR.call(JR.get(this, :backgroundBasicColor), :jm_intValue, []))
        JR.call(this, :jm_initCommands, [p_cmdListener])
        if (p_cmdListener != NullCommandListener.jstatic_NULL_COMMAND_LISTENER()) do
            try do
                JR.call(this, :jm_initMenu, [])
                JR.call(JR.get(this, :repaintProcessor), :jm_process, [])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                throw({:jexception, JR.exception("RuntimeException", "")})
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_font = JR.call(p_graphics, :jm_getFont, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [JR.get(JR.get(this, :canvasStrings), :FD_WIDTH)]), :jm_appendint, [MyFontProcessor.jm_defaultCharWidth(l_font)]), :jm_append, [JR.get(JR.get(this, :canvasStrings), :FD_HEIGHT)]), :jm_appendint, [JR.call(l_font, :jm_getHeight, [])]), :jm_toString, []), this, JR.get(JR.get(this, :canvasStrings), :UPDATE_MEASUREMENT)])
            JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
            l_rectangle = JR.call(this, :jm_createRectangle, [JR.call(JR.get(this, :menuForm), :jm_size, [])])
            JR.call(JR.get(this, :menuForm), :jm_init, [l_rectangle, JR.get(FormTypeFactory.jm_getInstance(), :VERTICAL_CENTER_FORM)])
            JR.call(this, :jm_update, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :canvasStrings), :ON_DISPLAY_CHANGE_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :canvasStrings), :ON_DISPLAY_CHANGE_EVENT)])
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_initMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_form = JR.call(this, :jm_createForm, [])
        JR.rput(this, :menuForm, l_form)
        if (l_form != ScrollSelectionFormNoneFactory.jm_getInstance()) do
            __MODULE__.jm_setMenuInputProcessor(this, ImmediateCommandFormInputProcessor.jnew(BasicArrayListD.jnew(), -1, this, l_form))
            JR.rput(this, :menuPaintable, FormPaintable.jnew(l_form))
        end
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_createForm(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_items = JR.call(CommandTextItemArrayFactory.jnew(AllCommandsVisitor.jnew()), :jm_getInstance, [JR.call(this, :jm_getCommandStack, []), JR.get(this, :backgroundBasicColor), JR.get(this, :foregroundBasicColor)])
        l_rectangle = JR.call(this, :jm_createRectangle, [JR.alength(l_items)])
        throw({:jreturn, CommandCurrentSelectionFormFactory.jm_getInstance(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_items, l_rectangle, JR.get(FormTypeFactory.jm_getInstance(), :VERTICAL_CENTER_FORM), 15, false, JR.get(this, :backgroundBasicColor), JR.get(this, :foregroundBasicColor))})
    end)
  end


  def jm_createRectangle(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_height = JR.int32(p_size * JR.get(this, :fontHeight))
        l_startY = JR.int32((div(JR.int32(JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, []) * 2), 3)) - l_height)
        l_pointFactory = PointFactory.jm_getInstance()
        l_rectangle = GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [30, l_startY]), JR.int32(JR.call(JR.get(this, :displayInfo), :jm_getLastWidth, []) - 30), l_startY)
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_createRectangle(this, a1), do: JR.scall(MyCanvas, :jm_createRectangle, [this, a1])


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "open"])
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_addListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CLOSE)])
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_removeListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_removeListener, [this])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :repaintProcessor), :jm_process, [])
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    GameCommandCanvas.jstatic_id()
  end


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyPressedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(MyCanvas, :jm_keyPressed, [this, a1])


  def jm_keyReleased(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyReleasedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyReleased(this, a1), do: JR.scall(MyCanvas, :jm_keyReleased, [this, a1])


  def jm_keyRepeated(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyRepeatedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyRepeated(this, a1), do: JR.scall(MyCanvas, :jm_keyRepeated, [this, a1])


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED)])
        __MODULE__.jm_addGameKeyEvent(this, p_keyCode, 0, false)
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(MyCanvas, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_removeGameKeyEvent(this, p_keyCode, p_deviceId, false)
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2), do: JR.scall(MyCanvas, :jm_keyReleasedByDevice, [this, a1, a2])


  def jm_keyRepeatedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :isSingleKeyRepeatableProcessing) do
            __MODULE__.jm_addGameKeyEvent(this, p_keyCode, p_deviceId, true)
        end
    end)
  end

  def jm_keyRepeatedByDevice(this, a1, a2), do: JR.scall(MyCanvas, :jm_keyRepeatedByDevice, [this, a1, a2])


  def jm_addGameKeyEvent(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [this, p_keyCode])
            if (l_gameKey != JR.get(JR.get(this, :gameKeyFactory), :NONE)) do
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, l_gameKey])
                JR.call(JR.get(this, :downGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
                JR.call(JR.call(JR.get(this, :downGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :gameInputStrings), :NO_KEY)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Key Event Error", this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addGameKeyEvent(this, a1, a2, a3), do: JR.scall(MyCanvas, :jm_addGameKeyEvent, [this, a1, a2, a3])


  def jm_removeGameKeyEvent(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [this, p_keyCode])
            if (l_gameKey != JR.get(JR.get(this, :gameKeyFactory), :NONE)) do
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, l_gameKey])
                JR.call(JR.get(this, :upGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
                JR.call(JR.call(JR.get(this, :upGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :gameInputStrings), :NO_KEY)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :REMOVE_KEY_EVENT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Key Event Error", this, JR.get(JR.get(this, :gameInputStrings), :REMOVE_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_removeGameKeyEvent(this, a1, a2, a3), do: JR.scall(MyCanvas, :jm_removeGameKeyEvent, [this, a1, a2, a3])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :menuPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :repaintBehavior), :jm_repaint, [this])
    end)
  end


  def jm_setMenuInputProcessor(this, p_menuInputProcessor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :menuInputProcessor, p_menuInputProcessor)
    end)
  end


  def jm_getMenuInputProcessor(this) do
    _ = this
    JR.get(this, :menuInputProcessor)
  end
end


