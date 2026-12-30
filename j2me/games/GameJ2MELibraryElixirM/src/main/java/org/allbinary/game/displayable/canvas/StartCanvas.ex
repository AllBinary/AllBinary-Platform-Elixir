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

defmodule StartCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RunnableCanvas
  def jinterfaces(), do: [GameCanvasRunnableInterface, GameMenuListener, DisplayChangeEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_itemStateChanged), do: MidpItem
  def jparam_type(:jm_setLoadStateHashtable), do: ABHashtable
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setGameState), do: GameState
  def jparam_type(:jm_setSpecialAnimationInterface), do: SpecialAnimation
  def jparam_type(:jm_setPaintableInterface), do: PaintableInterface
  def jparam_type(:jm_setDefaultPaintableInterface), do: Paintable
  def jparam_type(:jm_setMenuInputProcessor), do: BasicMenuInputProcessor
  def jparam_type(:jm_setMenuForm), do: ScrollSelectionForm
  def jparam_type(:jm_setBasicGameDemoPaintable), do: StatePaintable
  def jparam_type(_), do: nil

def jstatic_id(), do: 0
  def jstatic_set_id(value), do: JR.static_put(__MODULE__, :id, value)
def jstatic_BOT_GAME_STATS(), do: "Bot Game Statistics: "
  def jstatic_set_BOT_GAME_STATS(value), do: JR.static_put(__MODULE__, :BOT_GAME_STATS, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :openGLFeatureFactory, nil)
    JR.put(this, :myCommandsFactory, nil)
    JR.put(this, :gameAdStateFactory, nil)
    JR.put(this, :gameStateFactory, nil)
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :formUtil, nil)
    JR.put(this, :basicGameDemoPaintable, nil)
    JR.put(this, :specialAnimationInterface, nil)
    JR.put(this, :paintedSpecialAnimationInterface, nil)
    JR.put(this, :fullScreenUtil, nil)
    JR.put(this, :highScoresHelper, nil)
    JR.put(this, :realHighScoresPaintable, nil)
    JR.put(this, :highScoresPaintable, nil)
    JR.put(this, :state, 0)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :highScoresFactoryInterface, nil)
    JR.put(this, :menuInputProcessor, nil)
    JR.put(this, :menuForm, nil)
    JR.put(this, :gameInitializationInterfaceFactoryInterface, nil)
    JR.put(this, :initialized, false)
    JR.put(this, :defaultPaintableInterface, nil)
    JR.put(this, :paintableInterface, nil)
    JR.put(this, :overlayPaintable, nil)
    JR.put(this, :tempWait, 0)
    JR.put(this, :inputToGameKeyMapping, nil)
    JR.put(this, :gameRunnable, nil)
    JR.put(this, :progressPaintable, nil)
    JR.put(this, :isSingleKeyRepeatableProcessing, false)
    JR.put(this, :NONE, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :SET_STATE, nil)
    JR.put(this, :baseGameStatistics, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
        JR.rput(this, :myCommandsFactory, MyCommandsFactory.jm_getInstance())
        JR.rput(this, :gameAdStateFactory, GameAdStateFactory.jm_getInstance())
        JR.rput(this, :gameStateFactory, GameStateFactory.jm_getInstance())
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        JR.rput(this, :formUtil, FormUtil.jm_getInstance())
        JR.rput(this, :basicGameDemoPaintable, StatePaintableFactory.jm_getInstance())
        JR.rput(this, :specialAnimationInterface, SpecialAnimation.jm_getInstance())
        JR.rput(this, :paintedSpecialAnimationInterface, SpecialAnimation.jm_getInstance())
        JR.rput(this, :fullScreenUtil, FullScreenUtil.jm_getInstance())
        JR.rput(this, :highScoresHelper, HighScoresHelper.jnew())
        JR.rput(this, :realHighScoresPaintable, HighScoresPaintable.jnew())
        JR.rput(this, :highScoresPaintable, NullPaintable.jm_getInstance())
        JR.put(this, :state, 0)
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(6000))
        
        JR.rput(this, :menuInputProcessor, NoMenuInputProcessor.jm_getInstance())
        JR.rput(this, :menuForm, ScrollSelectionForm.jm_getNullScrollSelectionForm())
        
        
        JR.rput(this, :defaultPaintableInterface, NullPaintable.jm_getInstance())
        JR.rput(this, :paintableInterface, NullPaintable.jm_getInstance())
        
        JR.put(this, :tempWait, JR.get(NullWaitGameRunnable.jm_getInstance(), :WAIT))
        JR.rput(this, :inputToGameKeyMapping, JR.call(JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []), :jm_getInputMapping, []))
        JR.rput(this, :gameRunnable, NullWaitGameRunnable.jm_getInstance())
        JR.rput(this, :progressPaintable, ProgressCanvasFactory.jm_getLazyInstance())
        JR.put(this, :isSingleKeyRepeatableProcessing, JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]))
        JR.rput(this, :NONE, JR.get(GameKeyFactory.jm_getInstance(), :NONE))
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        JR.rput(this, :SET_STATE, "setState")
        JR.rput(this, :baseGameStatistics, GameStatisticsFactory.jm_getInstance())
    nil
  end


  def jnew(p_abeClientInformation, p_commandListener, p_highScoresFactoryInterface, p_paintable, p_overlayPaintable, p_gameInitializationInterfaceFactoryInterface, p_isContinue) when is_boolean(p_isContinue) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_commandListener, p_highScoresFactoryInterface, p_paintable, p_overlayPaintable, p_gameInitializationInterfaceFactoryInterface, p_isContinue)
    this
  end

  def jinit(this, p_abeClientInformation, p_commandListener, p_highScoresFactoryInterface, p_paintable, p_overlayPaintable, p_gameInitializationInterfaceFactoryInterface, p_isContinue) when is_boolean(p_isContinue) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RunnableCanvas.jinit(this, p_commandListener, JR.get(CurrentDisplayableFactory.jm_getInstance(), :DEFAULT_CHILD_NAME_LIST), true)
        StartCanvas.jinitfields(this)
        JR.call(this, :jm_setWait, [JR.get(NullWaitGameRunnable.jm_getInstance(), :WAIT)])
        JR.rput(this, :gameInitializationInterfaceFactoryInterface, p_gameInitializationInterfaceFactoryInterface)
        JR.call(GameInitializationUtil.jm_getInstance(), :jm_initDemo, [p_abeClientInformation, this, p_gameInitializationInterfaceFactoryInterface])
        JR.call(ResizableListenerHandler.jm_getInstance(), :jm_fireEvent, [false])
        JR.rput(this, :overlayPaintable, p_overlayPaintable)
        JR.rput(this, :highScoresFactoryInterface, p_highScoresFactoryInterface)
        JR.call(this, :jm_setDefaultPaintableInterface, [p_paintable])
        JR.call(this, :jm_setPaintableInterface, [JR.call(this, :jm_getDefaultPaintableInterface, [])])
        if p_isContinue do
            JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CONTINUE_COMMAND)])
        end
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :SOUND)]) do
            JR.call(this, :jm_mediaInit, [])
        end
        JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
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
      f = JR.frame()
      _ = f
        try do
            l_scrollSelectionForm = JR.call(this, :jm_getMenuForm, [])
            if (l_scrollSelectionForm != nil) do
                l_formType = JR.call(FormTypeFactory.jm_getInstance(), :jm_getFormType, [])
                l_rectangle = JR.call(JR.get(this, :formUtil), :jm_createFormRectangle, [])
                JR.call(l_scrollSelectionForm, :jm_init, [l_rectangle, l_formType])
            end
            JR.call(JR.get(this, :overlayPaintable), :jm_init, [])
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
    end)
  end


  def jm_getCustomCommands(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        if J2MEUtil.jm_isHTML() do
            JR.lset(f, :commandArray, JR.afrom([JR.get(l_gameCommandsFactory, :START_COMMAND), JR.get(HighScoreCommands.jm_getInstance(), :DISPLAY), GameInputMappingCanvas.jstatic_DISPLAY(), JR.get(l_gameCommandsFactory, :DISPLAY_ABOUT)]))
            throw({:jreturn, JR.lget(f, :commandArray)})
        else
            l_commandList = BasicArrayListD.jnew()
            JR.call(l_commandList, :jm_add, [JR.get(l_gameCommandsFactory, :START_COMMAND)])
            l_inApplicationPurchaseFactory = InApplicationPurchaseFactory.jm_getInstance()
            if JR.call(l_inApplicationPurchaseFactory, :jm_isEnabled, []) do
                l_list = JR.call(LockableFeatureFactory.jm_getInstance(), :jm_getList, [])
                if ((JR.call(l_list, :jm_size, []) > 0) && !JR.call(l_inApplicationPurchaseFactory, :jm_isPurchased, [JR.call(l_list, :jm_get, [0])])) do
                    JR.call(l_commandList, :jm_add, [JR.get(l_gameCommandsFactory, :BUY_COMMAND)])
                end
            end
            JR.call(l_commandList, :jm_add, [JR.get(HighScoreCommands.jm_getInstance(), :DISPLAY)])
            try do
                l_isOverScan = JR.call(JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []), :jm_isOverScan, [])
                if SWTUtil.jstatic_isSWT() do
                    JR.call(l_commandList, :jm_add, [GameInputMappingCanvas.jstatic_DISPLAY()])
                else
                    if !l_isOverScan do
                    JR.call(l_commandList, :jm_add, [JR.get(l_gameCommandsFactory, :DISPLAY_OPTIONS)])
                    JR.call(l_commandList, :jm_add, [JR.get(l_gameCommandsFactory, :DISPLAY_LOAD_FORM)])
                    JR.call(l_commandList, :jm_add, [GameInputMappingCanvas.jstatic_DISPLAY()])
                end
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                nil
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.call(l_commandList, :jm_add, [JR.get(l_gameCommandsFactory, :DISPLAY_ABOUT)])
            JR.lset(f, :commandArray, JR.call(l_commandList, :jm_toArray, []))
            throw({:jreturn, JR.lget(f, :commandArray)})
        end
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        l_commandArray = JR.call(this, :jm_getCustomCommands, [])
        l_size = JR.alength(l_commandArray)
        (jloop_n100936 = fn jloop_n100936, l_index ->
          if (l_index < l_size) do
            JR.call(this, :jm_addCommand, [JR.aget(l_commandArray, l_index)])
            jloop_n100936.(jloop_n100936, JR.int32(l_index + 1))
          end
        end
        jloop_n100936.(jloop_n100936, 0))
        CustomGameMenuUtil.jm_add(this)
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_initPostPaint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mediaInit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        AllBinaryMediaManager.jm_init(EarlySoundsFactory.jm_getInstance())
    end)
  end


  def jm_itemStateChanged(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
    end)
  end


  def jm_initMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_close, [])
        JR.call(this, :jm_open, [])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_addListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
        JR.call(GameKeyEventHandler.jm_getInstance(), :jm_removeListener, [JR.call(this, :jm_getMenuInputProcessor, [])])
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    StartCanvas.jstatic_id()
  end


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyPressedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(RunnableCanvas, :jm_keyPressed, [this, a1])


  def jm_keyReleased(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyReleasedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyReleased(this, a1), do: JR.scall(RunnableCanvas, :jm_keyReleased, [this, a1])


  def jm_keyRepeated(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyRepeatedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyRepeated(this, a1), do: JR.scall(RunnableCanvas, :jm_keyRepeated, [this, a1])


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addGameKeyEvent(this, p_keyCode, false)
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_removeGameKeyEvent(this, p_keyCode, false)
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_keyReleasedByDevice, [this, a1, a2])


  def jm_keyRepeatedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :isSingleKeyRepeatableProcessing) do
            __MODULE__.jm_addGameKeyEvent(this, p_keyCode, true)
        end
    end)
  end

  def jm_keyRepeatedByDevice(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_keyRepeatedByDevice, [this, a1, a2])


  def jm_addGameKeyEvent(this, p_keyCode, p_repeated) when is_integer(p_keyCode) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [this, p_keyCode])
            if (l_gameKey != JR.get(this, :NONE)) do
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, l_gameKey])
                JR.call(DownGameKeyEventHandler.jm_getInstance(), :jm_fireEvent, [l_gameKeyEvent])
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

  def jm_addGameKeyEvent(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_addGameKeyEvent, [this, a1, a2])


  def jm_removeGameKeyEvent(this, p_keyCode, p_repeated) when is_integer(p_keyCode) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [this, p_keyCode])
            if (l_gameKey != JR.get(this, :NONE)) do
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, l_gameKey])
                JR.call(UpGameKeyEventHandler.jm_getInstance(), :jm_fireEvent, [l_gameKeyEvent])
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

  def jm_removeGameKeyEvent(this, a1, a2), do: JR.scall(RunnableCanvas, :jm_removeGameKeyEvent, [this, a1, a2])


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_close, [])
            JR.call(this, :jm_setPaused, [true])
        end)
    end)
  end


  def jm_unPause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_open, [])
            JR.call(this, :jm_setPaused, [false])
        end)
    end)
  end


  def jm_isPausable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(CurrentDisplayableFactory.jm_getInstance(), :jm_getUsedRunnable, []) == NullWaitGameRunnable.jm_getInstance()) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isGameOver(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED)]), :jm_append, [" since not a game"]), :jm_toString, []), this, "isGameOver"])
        throw({:jreturn, false})
    end)
  end


  def jm_setLoadStateHashtable(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable"])
    end)
  end


  def jm_getLoadStateHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable"])
        throw({:jreturn, JR.get(JR.get(this, :stdUtil), :NULL_TABLE)})
    end)
  end


  def jm_getCurrentStateHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Trying to save the AI lol", this, "getCurrentStateHashtable"])
        throw({:jreturn, JR.get(JR.get(this, :stdUtil), :NULL_TABLE)})
    end)
  end


  def jm_setHighScoreSubmitted(this, p_isNotUsed) when is_boolean(p_isNotUsed) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setHighScoreSubmitted(this, a1), do: JR.scall(RunnableCanvas, :jm_setHighScoreSubmitted, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paintableInterface), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :paintedSpecialAnimationInterface), :jm_paintXY, [p_graphics, 0, 0])
        JR.call(JR.get(this, :highScoresPaintable), :jm_paint, [p_graphics])
        JR.call(JR.call(this, :jm_getBasicGameDemoPaintable, []), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :overlayPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :progressPaintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paintableInterface), :jm_paintThreed, [p_graphics])
        JR.call(JR.get(this, :paintedSpecialAnimationInterface), :jm_paintThreedXYZ, [p_graphics, 0, 0, 0])
    end)
  end


  def jm_processGameOver(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Not Implemented since not a game", this, "setGameOver"])
        end)
    end)
  end


  def jm_demoStateChange(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newState, JR.int32(JR.get(this, :state) + 1))
        if (JR.lget(f, :newState) > 2) do
            JR.lset(f, :newState, 0)
        else
            if (JR.lget(f, :newState) == 2) do
            if !JR.call(JR.get(this, :highScoresHelper), :jm_isAnyHighScores, []) do
                JR.lset(f, :newState, 0)
            else
                l_highScores = JR.call(JR.get(this, :highScoresHelper), :jm_getNextHighScores, [])
                if (l_highScores == NullHighScoresSingletonFactory.jm_getInstance()) do
                    JR.lset(f, :newState, 0)
                else
                    JR.call(JR.call(this, :jm_getRealHighScoresPaintable, []), :jm_setHighScores, [l_highScores])
                end
            end
        end
        end
        JR.call(this, :jm_setState, [JR.lget(f, :newState)])
        JR.call(this, :jm_updateDemoState, [])
    end)
  end


  def jm_updateDemoState(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_createInstance, [JR.get(this, :state)]), :jm_toString, []), this, JR.get(this, :SET_STATE))
        JR.call(JR.call(this, :jm_getBasicGameDemoPaintable, []), :jm_setState, [JR.get(this, :state)])
        if (JR.get(this, :state) == 0) do
            JR.rput(this, :highScoresPaintable, NullPaintable.jm_getInstance())
            JR.rput(this, :paintedSpecialAnimationInterface, JR.call(this, :jm_getSpecialAnimationInterface, []))
            JR.call(JR.call(this, :jm_getSpecialAnimationInterface, []), :jm_reset, [])
        else
            if (JR.get(this, :state) == 1) do
            JR.rput(this, :paintedSpecialAnimationInterface, SpecialAnimation.jm_getInstance())
        else
            if (JR.get(this, :state) == 2) do
            JR.rput(this, :highScoresPaintable, JR.call(this, :jm_getRealHighScoresPaintable, []))
        end
        end
        end
        l_gameAdState = JR.call(JR.get(this, :gameAdStateFactory), :jm_getCurrentInstance, [])
        JR.call(l_gameAdState, :jm_processPageAdState, [])
    end)
  end


  def jm_getNextRandom(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_createGameLayerManager(this, p_randomValue) when is_integer(p_randomValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_createGameLayerManager(this, a1), do: JR.scall(RunnableCanvas, :jm_createGameLayerManager, [this, a1])


  def jm_createRunnable(this, p_randomLevel) when is_integer(p_randomLevel) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_createRunnable(this, a1), do: JR.scall(RunnableCanvas, :jm_createRunnable, [this, a1])


  def jm_createCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :highScoresPaintable, NullPaintable.jm_getInstance())
        l_randomLevel = JR.call(this, :jm_getNextRandom, [])
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_preDemoProcess(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :overlayPaintable), :jm_update, [])
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getMenuInputProcessor, []), :jm_processInputList, [])
        JR.call(this, :jm_preDemoProcess, [])
        if (JR.get(this, :state) == 0) do
            l_indexedAnimationBehavior = JR.call(JR.call(this, :jm_getSpecialAnimationInterface, []), :jm_getAnimationBehavior, [])
            if (JR.get(l_indexedAnimationBehavior, :loopIndex) < 1) do
                JR.call(JR.get(this, :timeDelayHelper), :jm_setStartTimeTNT, [])
            end
            l_demoGameMidlet = JR.call(this, :jm_getCustomCommandListener, [])
        end
    end)
  end


  def jm_startDemoGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gameRunnable), :jm_run, [])
        JR.call(JR.get(this, :specialAnimationInterface), :jm_nextFrame, [])
        JR.call(this, :jm_process, [])
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        try do
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Demo Thread"])
            JR.call(this, :jm_setCurrentThread, [])
            JR.call(this, :jm_setRunning, [true])
            if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :LOAD_ONDEMAND)]) do
                JR.call(l_progressCanvas, :jm_end, [])
            else
                JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Demo Thread Running"])
            end
            JR.call(JR.get(this, :fullScreenUtil), :jm_initOnRun, [this, JR.call(this, :jm_getCustomCommandListener, [])])
            JR.call(this, :jm_initMenu, [])
            JR.call(this, :jm_initPostPaint, [])
            JR.call(this, :jm_updateDemoState, [])
            if JR.call(JR.get(this, :features), :jm_isDefault, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL_AS_GAME_THREAD)]) do
                JR.call(OpenGLThreadUtil.jm_getInstance(), :jm_onResume, [])
            end
            if (JR.call(JR.get(this, :features), :jm_isDefault, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL_AS_GAME_THREAD)]) || J2MEUtil.jm_isHTML()) do
                nil
            else
                JR.jwhile(fn -> JR.call(this, :jm_isRunning, []) end, fn ->
                    JR.call(JR.get(this, :loopTimeHelper), :jm_setStartTimeTNT, [])
                    JR.call(this, :jm_processGame, [])
                    JR.call(this, :jm_processLoopSleep, [])
                end)
                JR.call(this, :jm_end, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
    end)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(RunnableCanvas, :jm_setRunning, [this, p_running])
        try do
            if (((JR.call(JR.get(this, :features), :jm_isDefault, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) || J2MEUtil.jm_isHTML())) && !p_running) do
                l_currentDisplayableFactory = CurrentDisplayableFactory.jm_getInstance()
                JR.call(l_currentDisplayableFactory, :jm_clearRunnable, [])
                JR.call(this, :jm_end, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :SET_RUNNING), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(RunnableCanvas, :jm_setRunning, [this, a1])


  def jm_end(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(JR.get(this, :baseGameStatistics), :jm_add, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [StartCanvas.jstatic_BOT_GAME_STATS()]), :jm_append, [JR.call(JR.get(this, :baseGameStatistics), :jm_toString, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)]), :jm_toString, [])])
        JR.call(JR.get(this, :baseGameStatistics), :jm_init, [])
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :LOAD_ONDEMAND)]) do
            JR.call(l_progressCanvas, :jm_start, [])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Demo End", this, JR.get(JR.get(this, :commonStrings), :RUN)])
        JR.call(this, :jm_close, [])
        JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_removeListener, [this])
    end)
  end


  def jm_setGameState(this, p_gameState) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getGameState(this) do
    _ = this
    JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)
  end


  def jm_getState(this) do
    _ = this
    JR.get(this, :state)
  end


  def jm_setState(this, p_state) when is_integer(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :state, p_state)
    end)
  end

  def jm_setState(this, a1), do: JR.scall(RunnableCanvas, :jm_setState, [this, a1])


  def jm_isHighScoreSubmitted(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Wow the AI got a high score!", this, "isHighScoreSubmitted"])
        throw({:jreturn, false})
    end)
  end


  def jm_getRealHighScoresPaintable(this) do
    _ = this
    JR.get(this, :realHighScoresPaintable)
  end


  def jm_setSpecialAnimationInterface(this, p_specialAnimationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_specialAnimationInterface, :jm_setFrame, [0])
        JR.rput(this, :specialAnimationInterface, p_specialAnimationInterface)
    end)
  end


  def jm_getSpecialAnimationInterface(this) do
    _ = this
    JR.get(this, :specialAnimationInterface)
  end


  def jm_setPaintableInterface(this, p_paintableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paintableInterface, p_paintableInterface)
    end)
  end


  def jm_getPaintableInterface(this) do
    _ = this
    JR.get(this, :paintableInterface)
  end


  def jm_setDefaultPaintableInterface(this, p_defaultPaintableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :defaultPaintableInterface, p_defaultPaintableInterface)
    end)
  end


  def jm_getDefaultPaintableInterface(this) do
    _ = this
    JR.get(this, :defaultPaintableInterface)
  end


  def jm_getHighScoresFactoryInterface(this) do
    _ = this
    JR.get(this, :highScoresFactoryInterface)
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


  def jm_getMenuForm(this) do
    _ = this
    JR.get(this, :menuForm)
  end


  def jm_setMenuForm(this, p_menuForm) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :menuForm, p_menuForm)
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    JR.get(this, :initialized)
  end


  def jm_getOverlayPaintable(this) do
    _ = this
    JR.get(this, :overlayPaintable)
  end


  def jm_setBasicGameDemoPaintable(this, p_basicGameDemoPaintable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicGameDemoPaintable, p_basicGameDemoPaintable)
    end)
  end


  def jm_getBasicGameDemoPaintable(this) do
    _ = this
    JR.get(this, :basicGameDemoPaintable)
  end


  def jm_setTempWait(this, p_tempWait) when is_integer(p_tempWait) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :tempWait, p_tempWait)
    end)
  end

  def jm_setTempWait(this, a1), do: JR.scall(RunnableCanvas, :jm_setTempWait, [this, a1])


  def jm_getTempWait(this) do
    _ = this
    JR.get(this, :tempWait)
  end


  def jm_isSingleThread(this) do
    _ = this
    (JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, []) || SWTUtil.jstatic_isSWT())
  end


  def jm_isRunningInAnotherThread(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if JR.call(l_features, :jm_isDefault, [JR.get(l_openGLFeatureFactory, :OPENGL_AS_GAME_THREAD)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, JR.call(this, :jm_isRunning, [])})
        end
    end)
  end


  def jm_getGameInitializationInterfaceFactoryInterface(this) do
    _ = this
    JR.get(this, :gameInitializationInterfaceFactoryInterface)
  end


  def jm_getTitle(this) do
    _ = this
    JR.scall(RunnableCanvas, :jm_getTitle, [this])
  end


  def jm_isPaused(this) do
    _ = this
    JR.scall(RunnableCanvas, :jm_isPaused, [this])
  end


  def jm_getType(this) do
    _ = this
    JR.scall(RunnableCanvas, :jm_getType, [this])
  end
end


