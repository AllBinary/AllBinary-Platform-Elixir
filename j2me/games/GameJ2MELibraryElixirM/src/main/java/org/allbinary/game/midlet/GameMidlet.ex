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
# package org.allbinary.game.midlet

defmodule GameMidlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProgressMidlet
  def jinterfaces(), do: [CommandListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_setGameCanvasRunnableInterface), do: GameCanvasRunnableInterface
  def jparam_type(:jm_setLoadGameForm), do: LoadGameForm
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :midletStrings, nil)
    JR.put(this, :myCommandsFactory, nil)
    JR.put(this, :gameStrings, nil)
    JR.put(this, :gameAdStateFactory, nil)
    JR.put(this, :gameStateFactory, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :DISPLAYABLE, nil)
    JR.put(this, :COMMAND_NAME, nil)
    JR.put(this, :NO_COMMAND, nil)
    JR.put(this, :NO_DISPLAYABLE, nil)
    JR.put(this, :COMMAND_ACTION, nil)
    JR.put(this, :PAUSE_APP_BACKGROUND, nil)
    JR.put(this, :UN_PAUSE_APP_BACKGROUND, nil)
    JR.put(this, :aboutCommandProcessor, nil)
    JR.put(this, :webCommandProcessor, nil)
    JR.put(this, :gameMidletStateFactory, nil)
    JR.put(this, :gameStartTimeHelper, nil)
    JR.put(this, :fullScreenUtil, nil)
    JR.put(this, :debugInterface, nil)
    JR.put(this, :allbinaryGameCanvasRunnableInterface, nil)
    JR.put(this, :thread, nil)
    JR.put(this, :loadGameForm, nil)
    JR.put(this, :isFullScreen, false)
    JR.put(this, :resized, false)
    JR.put(this, :startedBefore, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        JR.rput(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :midletStrings, MidletStrings.jm_getInstance())
        JR.rput(this, :myCommandsFactory, MyCommandsFactory.jm_getInstance())
        JR.rput(this, :gameStrings, GameStrings.jm_getInstance())
        JR.rput(this, :gameAdStateFactory, GameAdStateFactory.jm_getInstance())
        JR.rput(this, :gameStateFactory, GameStateFactory.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :DISPLAYABLE, " Displayable: ")
        JR.rput(this, :COMMAND_NAME, "command Name/Label: ")
        JR.rput(this, :NO_COMMAND, "No Command")
        JR.rput(this, :NO_DISPLAYABLE, "No Displayable")
        JR.rput(this, :COMMAND_ACTION, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["GameMidlet::"]), :jm_append, [JR.get(JR.get(this, :midletStrings), :COMMAND_ACTION)]), :jm_toString, []))
        JR.rput(this, :PAUSE_APP_BACKGROUND, "pauseAppBackground")
        JR.rput(this, :UN_PAUSE_APP_BACKGROUND, "unPauseAppBackground")
        JR.rput(this, :aboutCommandProcessor, AboutCommandProcessor.jm_getInstance())
        JR.rput(this, :webCommandProcessor, WebCommandProcessor.jm_getInstance())
        JR.rput(this, :gameMidletStateFactory, GameMidletStateFactory.jm_getInstance())
        JR.rput(this, :gameStartTimeHelper, TimeDelayHelper.jnew(240))
        JR.rput(this, :fullScreenUtil, FullScreenUtil.jm_getInstance())
        
        JR.rput(this, :allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())
        JR.rput(this, :thread, NullThread.jstatic_NULL_THREAD())
        
        
        
        JR.put(this, :startedBefore, false)
    nil
  end


  def jnew(p_clientInformationFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clientInformationFactory)
    this
  end

  def jinit(this, p_clientInformationFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ProgressMidlet.jinit(this, p_clientInformationFactory)
        GameMidlet.jinitfields(this)
        JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_initWithRange, [JR.int32(0x291), 6])
        JR.rput(this, :loadGameForm, CommandForm.jm_getNullCommandForm())
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(l_progressCanvas, :jm_init, [this])
        JR.call(GameFeatureEventHandler.jm_getInstance(), :jm_addListenerInterface, [ChangedGameFeatureListener.jm_getInstance()])
        JR.call(GamePersistanceSingleton.jm_getInstance(), :jm_clear, [])
        JR.rput(this, :debugInterface, DebugFactory.jm_getInstance())
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setDemo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_createGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_mediaShutdown(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_stopAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_pauseApp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_pauseAppBackground, [true])
        l_gameAdState = JR.call(JR.get(this, :gameAdStateFactory), :jm_getCurrentInstance, [])
        JR.call(JR.call(l_gameAdState, :jm_getAdvertisements, []), :jm_stopAll, [])
    end)
  end


  def jm_pauseAppBackground(this, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :PAUSE_APP_BACKGROUND)])
        if (JR.get(this, :allbinaryGameCanvasRunnableInterface) != NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()) do
            JR.call(JR.get(this, :allbinaryGameCanvasRunnableInterface), :jm_pause, [])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["<<<<<< Null", this, JR.get(this, :PAUSE_APP_BACKGROUND)])
        end
        JR.call(AllBinarySensorManager.jm_getInstance(), :jm_shutdown, [])
    end)
  end

  def jm_pauseAppBackground(this, a1), do: JR.scall(ProgressMidlet, :jm_pauseAppBackground, [this, a1])


  def jm_unPauseApp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_unPauseAppBackground, [true])
        l_gameAdState = JR.call(JR.get(this, :gameAdStateFactory), :jm_getCurrentInstance, [])
        JR.call(JR.call(l_gameAdState, :jm_getAdvertisements, []), :jm_startAll, [])
    end)
  end


  def jm_unPauseAppBackground(this, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :UN_PAUSE_APP_BACKGROUND)])
        JR.call(AllBinarySensorManager.jm_getInstance(), :jm_init, [])
        l_gameCanvasRunnableInterface = JR.get(this, :allbinaryGameCanvasRunnableInterface)
        if (l_gameCanvasRunnableInterface != NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()) do
            JR.call(l_gameCanvasRunnableInterface, :jm_unPause, [])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["<<<<<< Null", this, JR.get(this, :UN_PAUSE_APP_BACKGROUND)])
        end
    end)
  end

  def jm_unPauseAppBackground(this, a1), do: JR.scall(ProgressMidlet, :jm_unPauseAppBackground, [this, a1])


  def jm_destroyAppInRunnable(this, p_unconditional, p_isProgress) when is_boolean(p_unconditional) and is_boolean(p_isProgress) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        if p_isProgress do
            JR.call(l_progressCanvas, :jm_start, [])
            JR.call(this, :jm_commandAction, [JR.get(JR.get(this, :myCommandsFactory), :SET_DISPLAYABLE), l_progressCanvas])
        end
        JR.call(this, :jm_destroyApp, [p_unconditional])
        if p_isProgress do
            JR.call(l_progressCanvas, :jm_end, [])
        end
    end)
  end

  def jm_destroyAppInRunnable(this, a1, a2), do: JR.scall(ProgressMidlet, :jm_destroyAppInRunnable, [this, a1, a2])


  def jm_destroyApp(this, p_unconditional) when is_boolean(p_unconditional) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "GameMidlet::destroyApp"
        try do
            PreLogUtil.jm_put(JR.call(GameStatisticsFactory.jm_getInstance(), :jm_toString, []), this, l_METHOD_NAME)
            l_gameAdState = JR.call(JR.get(this, :gameAdStateFactory), :jm_getCurrentInstance, [])
            JR.call(JR.call(l_gameAdState, :jm_getAdvertisements, []), :jm_stopAll, [])
            if !JR.call(this, :jm_isDestroyed, []) do
                JR.call(this, :jm_stopGameCanvasRunnableInterface, [])
                JR.call(this, :jm_setGameCanvasRunnableInterface, [NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()])
                JR.call(this, :jm_mediaShutdown, [])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, l_METHOD_NAME])
            end
            JR.scall(ProgressMidlet, :jm_destroyApp, [this, true])
            PreLogUtil.jm_put(JR.get(JR.get(this, :commonStrings), :END), this, l_METHOD_NAME)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, l_METHOD_NAME])
    end)
  end

  def jm_destroyApp(this, a1), do: JR.scall(ProgressMidlet, :jm_destroyApp, [this, a1])


  def jm_startApp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameAdState = JR.call(JR.get(this, :gameAdStateFactory), :jm_getCurrentInstance, [])
            JR.call(JR.call(l_gameAdState, :jm_getAdvertisements, []), :jm_startAll, [])
            l_START_APP = "startApp"
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, l_START_APP])
            l_gameCanvasRunnableInterface = JR.get(this, :allbinaryGameCanvasRunnableInterface)
            if (l_gameCanvasRunnableInterface == NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()) do
                JR.call(JR.get(this, :gameMidletStateFactory), :jm_setCurrentGameState, [JR.get(JR.get(this, :gameStateFactory), :NO_GAME_STATE)])
                JR.call(this, :jm_setDemo, [])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["GameCanvasRunnableInterface is available", this, l_START_APP])
                if (l_gameCanvasRunnableInterface == JR.call(this, :jm_getCurrentDisplayable, [])) do
                    JR.call(this, :jm_unPauseAppBackground, [false])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["GameCanvasRunnableInterface is not current displayable", this, l_START_APP])
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "startApp", JR.lget(f, :e)])
            JR.call(this, :jm_destroyApp, [false])
            JR.call(this, :jm_notifyDestroyed, [])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_commandAction(this, p_command, p_displayable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            try do
                JR.lset(f, :displayableAsString, JR.get(this, :NO_DISPLAYABLE))
                if (p_displayable != nil) do
                    JR.lset(f, :displayableAsString, JR.call(p_displayable, :jm_toString, []))
                end
                JR.lset(f, :label, JR.get(this, :NO_COMMAND))
                if (p_command != nil) do
                    JR.lset(f, :label, JR.call(p_command, :jm_getLabel, []))
                end
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :COMMAND_NAME)]), :jm_append, [JR.lget(f, :label)]), :jm_append, [JR.get(this, :DISPLAYABLE)]), :jm_append, [JR.lget(f, :displayableAsString)]), :jm_toString, []), this, JR.get(this, :COMMAND_ACTION))
                l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
                l_allbinaryGameCanvasRunnableInterface = JR.get(this, :allbinaryGameCanvasRunnableInterface)
                l_gameCanvasRunnableInterface = l_allbinaryGameCanvasRunnableInterface
                if (p_command == JR.get(l_gameCommandsFactory, :SHOW_GAME_CANVAS)) do
                    if ((JR.call(JR.call(this, :jm_getDisplay, []), :jm_getCurrent, []) != l_gameCanvasRunnableInterface) && (JR.call(l_allbinaryGameCanvasRunnableInterface, :jm_getType, []) != JR.call(NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE(), :jm_getType, []))) do
                        JR.call(this, :jm_setDisplay, [l_gameCanvasRunnableInterface])
                    end
                    JR.call(this, :jm_unPauseAppBackground, [false])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS)) do
                    JR.lset(f, :menuListener, p_displayable)
                    JR.call(JR.lget(f, :menuListener), :jm_close, [])
                    JR.call(this, :jm_setDisplay, [l_gameCanvasRunnableInterface])
                    JR.call(this, :jm_unPauseAppBackground, [false])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :EXIT_COMMAND)) do
                    if (JR.call(JR.call(GameMidletEventHandler.jm_getInstance(), :jm_getEventListenerInterfaceListP, []), :jm_size, []) == 0) do
                        JR.call(this, :jm_exitProgress, [true])
                    end
                    JR.call(GameMidletEventHandler.jm_getInstance(), :jm_fireEvent, [DemoGameMidletEvent.jnew(this, JR.get(DemoGameMidletStateFactory.jm_getInstance(), :NONE))])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :EXIT_WITHOUT_PROGRESS_COMMAND)) do
                    JR.call(this, :jm_exitProgress, [false])
                else
                    if (((p_command == JR.get(l_gameCommandsFactory, :START_COMMAND)) || (p_command == JR.get(l_gameCommandsFactory, :RESTART_COMMAND))) || (p_command == JR.get(l_gameCommandsFactory, :CONTINUE_COMMAND))) do
                    if ((JR.call(JR.get(this, :gameMidletStateFactory), :jm_getCurrentGameState, []) != JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)) || (p_command == JR.get(l_gameCommandsFactory, :RESTART_COMMAND))) do
                        if JR.call(JR.get(this, :gameStartTimeHelper), :jm_isTimeTNT, []) do
                            if ((p_command == JR.get(l_gameCommandsFactory, :START_COMMAND)) && JR.call(this, :jm_isDemoLoading, [])) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Trying to Start Game Before Loading Complete", this, JR.get(JR.get(this, :midletStrings), :COMMAND_ACTION)])
                            else
                                JR.put(this, :startedBefore, true)
                                JR.call(this, :jm_createGame, [])
                                JR.call(JR.get(this, :gameMidletStateFactory), :jm_setCurrentGameState, [JR.get(JR.get(this, :gameStateFactory), :PLAYING_GAME_STATE)])
                            end
                        else
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting Game Too Often", this, JR.get(JR.get(this, :midletStrings), :COMMAND_ACTION)])
                        end
                    else
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Already in playing state", this, JR.get(this, :COMMAND_ACTION)])
                    end
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :BUY_COMMAND)) do
                    l_inApplicationPurchaseFactory = InApplicationPurchaseFactory.jm_getInstance()
                    l_list = JR.call(LockableFeatureFactory.jm_getInstance(), :jm_getList, [])
                    l_lockableFeature = JR.call(l_list, :jm_get, [0])
                    if ((JR.call(l_list, :jm_size, []) > 0) && !JR.call(l_inApplicationPurchaseFactory, :jm_isPurchased, [l_lockableFeature])) do
                        JR.call(l_inApplicationPurchaseFactory, :jm_purchase, [l_lockableFeature])
                    else
                        JR.call(TextNotificationUtil.jm_getInstance(), :jm_fireSuccess, ["Already Purchased"])
                    end
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :QUIT_COMMAND)) do
                    if JR.call(JR.get(this, :gameStartTimeHelper), :jm_isTimeTNT, []) do
                        if JR.instance_of(p_displayable, HighScoreTextBox) do
                            JR.lset(f, :menuListener, p_displayable)
                            JR.call(JR.lget(f, :menuListener), :jm_close, [])
                        end
                        JR.call(this, :jm_stopGameCanvasRunnableInterface, [])
                        JR.call(JR.get(this, :gameMidletStateFactory), :jm_setCurrentGameState, [JR.get(JR.get(this, :gameStateFactory), :NO_GAME_STATE)])
                        JR.call(this, :jm_setDemo, [])
                    end
                else
                    if (p_command == JR.get(JR.get(this, :myCommandsFactory), :RESUME_COMMAND)) do
                    JR.call(this, :jm_unPauseAppBackground, [false])
                else
                    if (p_command == JR.get(JR.get(this, :myCommandsFactory), :PAUSE_COMMAND)) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                else
                    if (p_command == JR.get(JR.get(this, :myCommandsFactory), :SET_DISPLAYABLE)) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                    JR.call(this, :jm_setDisplay, [p_displayable])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE)) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                    JR.lset(f, :menuListener, p_displayable)
                    JR.call(JR.lget(f, :menuListener), :jm_open, [])
                    JR.call(this, :jm_setDisplay, [p_displayable])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :START_TRACE)) do
                    JR.call(JR.get(this, :debugInterface), :jm_start, [])
                    JR.lset(f, :gameCanvas, l_allbinaryGameCanvasRunnableInterface)
                    JR.call(JR.lget(f, :gameCanvas), :jm_addCommand, [JR.get(l_gameCommandsFactory, :STOP_TRACE)])
                    JR.call(JR.lget(f, :gameCanvas), :jm_removeCommand, [JR.get(l_gameCommandsFactory, :START_TRACE)])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :STOP_TRACE)) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                    JR.call(JR.get(this, :debugInterface), :jm_stop, [])
                    JR.call(this, :jm_unPauseAppBackground, [false])
                    JR.lset(f, :gameCanvas, l_allbinaryGameCanvasRunnableInterface)
                    JR.call(JR.lget(f, :gameCanvas), :jm_addCommand, [JR.get(l_gameCommandsFactory, :START_TRACE)])
                    JR.call(JR.lget(f, :gameCanvas), :jm_removeCommand, [JR.get(l_gameCommandsFactory, :STOP_TRACE)])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :DEFAULT_OPTIONS)) do
                    JR.lset(f, :tempDisplayable, p_displayable)
                    if JR.instance_of(JR.lget(f, :tempDisplayable), GameOptionsForm) do
                        JR.call(GameFeatureFormUtil.jm_getInstance(), :jm_setDefault, [JR.lget(f, :tempDisplayable)])
                    end
                else
                    if (p_command == GameInputMappingInstructionsCanvas.jstatic_DISPLAY()) do
                    JR.lset(f, :tempDisplayable, p_displayable)
                    if JR.instance_of(JR.lget(f, :tempDisplayable), GameInputMappingCanvas) do
                        JR.lset(f, :gameInputMappingCanvas, JR.lget(f, :tempDisplayable))
                        JR.call(JR.lget(f, :gameInputMappingCanvas), :jm_update, [])
                    end
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_getInputMappingInstructionsCanvas, [])])
                else
                    if JR.call(HighScoreCommandsFactory.jm_getInstance(), :jm_isHighScoreCommand, [p_command]) do
                    JR.lset(f, :tempDisplayable, p_displayable)
                    if JR.instance_of(JR.lget(f, :tempDisplayable), HighScoresCanvas) do
                        l_highScoresCanvas = JR.lget(f, :tempDisplayable)
                        JR.call(l_highScoresCanvas, :jm_updateCommand, [p_command])
                    end
                else
                    if (p_command == JR.get(HighScoreCommands.jm_getInstance(), :DISPLAY)) do
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_createHighScoresCanvas, [])])
                else
                    if (p_command == GameInputMappingInstructionsCanvas.jstatic_CLOSE()) do
                    JR.lset(f, :menuListener, p_displayable)
                    JR.call(JR.lget(f, :menuListener), :jm_close, [])
                    JR.call(this, :jm_commandAction, [GameInputMappingCanvas.jstatic_DISPLAY(), NullCanvas.jstatic_NULL_CANVAS()])
                else
                    if (p_command == GameInputMappingCanvas.jstatic_DISPLAY()) do
                    if J2MEUtil.jm_isHTML() do
                        JR.call(this, :jm_pauseAppBackground, [false])
                    end
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_getInputMappingCanvas, [])])
                else
                    if (p_command == GameInputMappingCanvas.jstatic_DEFAULT()) do
                    JR.lset(f, :tempDisplayable, p_displayable)
                    if JR.instance_of(JR.lget(f, :tempDisplayable), GameInputMappingCanvas) do
                        JR.lset(f, :gameInputMappingCanvas, JR.lget(f, :tempDisplayable))
                        JR.call(JR.lget(f, :gameInputMappingCanvas), :jm_setDefault, [])
                    end
                else
                    if (p_command == InGameOptionsForm.jstatic_DISPLAY()) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                    l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
                    JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "In Game Options"])
                    JR.lset(f, :layerManager, JR.call(this, :jm_createGameLayerManager, []))
                    l_inGameOptionsFormFactory = InGameOptionsFormFactory.jm_getInstance()
                    JR.call(l_inGameOptionsFormFactory, :jm_init, [this, InGameFeatures.jnew(), "Options In Game", JR.call(JR.lget(f, :layerManager), :jm_getBackgroundBasicColor, []), JR.call(JR.lget(f, :layerManager), :jm_getForegroundBasicColor, [])])
                    JR.lset(f, :inGameOptionsForm, JR.call(l_inGameOptionsFormFactory, :jm_get, []))
                    JR.call(JR.lget(f, :inGameOptionsForm), :jm_setItemStateListener, [l_allbinaryGameCanvasRunnableInterface])
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.lget(f, :inGameOptionsForm)])
                else
                    if (p_command == InGameOptionsForm.jstatic_DEFAULT()) do
                    JR.lset(f, :inGameOptionsForm, JR.call(InGameOptionsFormFactory.jm_getInstance(), :jm_get, []))
                    JR.call(GameFeatureFormUtil.jm_getInstance(), :jm_setDefault, [JR.lget(f, :inGameOptionsForm)])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :DISPLAY_OPTIONS)) do
                    AllBinaryMediaManager.jm_setMuted(true)
                    JR.call(this, :jm_stopAll, [])
                    JR.lset(f, :mainFeatureFactory, MainFeatureFactory.jm_getInstance())
                    JR.put(this, :isFullScreen, JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.lget(f, :mainFeatureFactory), :FULL_SCREEN)]))
                    JR.call(ResizableListenerHandler.jm_getInstance(), :jm_fireEvent, [true])
                    JR.call(this, :jm_setResized, [false])
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_getGameOptionsForm, [])])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :CLOSE_OPTIONS)) do
                    JR.call(ResizableListenerHandler.jm_getInstance(), :jm_fireEvent, [false])
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS), p_displayable])
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["Close isFullScreen/change: "])
                    JR.call(l_stringBuffer, :jm_appendboolean, [JR.get(this, :isFullScreen)])
                    JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(JR.get(this, :fullScreenUtil), :jm_isScreenChange, [JR.get(this, :isFullScreen)])])
                    JR.call(l_stringBuffer, :jm_append, [" isResized: "])
                    JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isResized, [])])
                    PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :COMMAND_ACTION))
                    if (JR.call(this, :jm_isResized, []) || JR.call(JR.get(this, :fullScreenUtil), :jm_isScreenChange, [JR.get(this, :isFullScreen)])) do
                        __MODULE__.jm_updateFullScreen(this)
                    end
                    AllBinaryMediaManager.jm_setMuted(false)
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :DISPLAY_LOAD_FORM)) do
                    JR.call(this, :jm_pauseAppBackground, [false])
                    JR.lset(f, :keyValuePersistance, GamePersistanceSingleton.jm_getInstance())
                    JR.call(JR.lget(f, :keyValuePersistance), :jm_clear, [])
                    JR.call(JR.lget(f, :keyValuePersistance), :jm_loadAll, [JR.get(this, :abeClientInformation)])
                    if (JR.call(this, :jm_getLoadGameForm, []) == CommandForm.jm_getNullCommandForm()) do
                        JR.lset(f, :layerManager, JR.call(this, :jm_createGameLayerManager, []))
                        JR.call(this, :jm_setLoadGameForm, [LoadGameForm.jnew(this, "Load Game", JR.call(JR.lget(f, :layerManager), :jm_getBackgroundBasicColor, []), JR.call(JR.lget(f, :layerManager), :jm_getForegroundBasicColor, []))])
                    else
                        JR.call(JR.call(this, :jm_getLoadGameForm, []), :jm_update, [])
                    end
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_getLoadGameForm, [])])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :LOAD_FILE)) do
                    JR.lset(f, :loadGameForm, JR.call(this, :jm_getLoadGameForm, []))
                    JR.lset(f, :index, JR.call(JR.lget(f, :loadGameForm), :jm_getSelectedId, []))
                    if (JR.lget(f, :index) != -1) do
                        JR.lset(f, :keyValuePersistance, GamePersistanceSingleton.jm_getInstance())
                        JR.call(this, :jm_setStartStateHashtable, [JR.call(JR.lget(f, :keyValuePersistance), :jm_get, [JR.lget(f, :index)])])
                        JR.lset(f, :menuListener, JR.call(this, :jm_getLoadGameForm, []))
                        JR.call(JR.lget(f, :menuListener), :jm_close, [])
                        PreLogUtil.jm_put(JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_toString, []), this, JR.get(this, :COMMAND_ACTION))
                        JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :START_COMMAND), NullCanvas.jstatic_NULL_CANVAS()])
                        PreLogUtil.jm_put(JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_toString, []), this, JR.get(this, :COMMAND_ACTION))
                    end
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :DELETE_FILE)) do
                    JR.lset(f, :loadGameForm, JR.call(this, :jm_getLoadGameForm, []))
                    JR.lset(f, :index, JR.call(JR.lget(f, :loadGameForm), :jm_getSelectedText, []))
                    if (JR.lget(f, :index) != -1) do
                        JR.lset(f, :keyValuePersistance, GamePersistanceSingleton.jm_getInstance())
                        JR.call(JR.lget(f, :keyValuePersistance), :jm_delete, [JR.get(this, :abeClientInformation), JR.lget(f, :index)])
                        JR.call(JR.lget(f, :keyValuePersistance), :jm_clear, [])
                        JR.call(JR.lget(f, :keyValuePersistance), :jm_loadAllSize, [JR.get(this, :abeClientInformation), 1])
                        JR.call(JR.call(this, :jm_getLoadGameForm, []), :jm_update, [])
                    end
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :SAVE)) do
                    JR.lset(f, :keyValuePersistance, GamePersistanceSingleton.jm_getInstance())
                    JR.call(this, :jm_pauseAppBackground, [false])
                    JR.call(JR.lget(f, :keyValuePersistance), :jm_save, [JR.get(this, :abeClientInformation), JR.call(this, :jm_getCurrentStateHashtable, [])])
                    JR.call(this, :jm_unPauseAppBackground, [false])
                else
                    if (p_command == HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND()) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Submitted Score", this, JR.get(this, :COMMAND_ACTION)])
                    if JR.instance_of(p_displayable, HighScoreTextBox) do
                        l_highScoreTextBox = p_displayable
                        JR.put(l_highScoreTextBox, :submitted, true)
                    end
                    JR.call(l_allbinaryGameCanvasRunnableInterface, :jm_setHighScoreSubmitted, [true])
                    JR.call(this, :jm_commandAction, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS), p_displayable])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :DISPLAY_ABOUT)) do
                    JR.call(JR.get(this, :aboutCommandProcessor), :jm_process, [this, JR.get(l_gameCommandsFactory, :SET_MENU_DISPLAYABLE), JR.call(this, :jm_getAboutCanvas, [])])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :OPEN_WEB_URL)) do
                    JR.call(JR.get(this, :webCommandProcessor), :jm_process, [this, JR.get(l_gameCommandsFactory, :OPEN_WEB_URL), NullCanvas.jstatic_NULL_CANVAS()])
                else
                    if (p_command == JR.get(l_gameCommandsFactory, :TOGGLE_KEYBOARD)) do
                    l_virtualKeyboardEventHandler = VirtualKeyboardEventHandler.jm_getInstance()
                    JR.call(l_virtualKeyboardEventHandler, :jm_fireEvent, [JR.get(l_virtualKeyboardEventHandler, :SHOW_EVENT)])
                else
                    if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.call(p_command, :jm_getLabel, []), JR.call(JR.get(l_gameCommandsFactory, :TOGGLE_FULLSCREEN), :jm_getLabel, [])]) == 0) do
                    JR.lset(f, :mainFeatureFactory, MainFeatureFactory.jm_getInstance())
                    l_isFullScreen = JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.lget(f, :mainFeatureFactory), :FULL_SCREEN)])
                    if l_isFullScreen do
                        JR.call(JR.get(this, :features), :jm_removeDefault, [JR.get(JR.lget(f, :mainFeatureFactory), :FULL_SCREEN)])
                    else
                        JR.call(JR.get(this, :features), :jm_addDefault, [JR.get(JR.lget(f, :mainFeatureFactory), :FULL_SCREEN)])
                    end
                    __MODULE__.jm_updateFullScreen(this)
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)]), :jm_append, [JR.call(p_command, :jm_getLabel, [])]), :jm_toString, []), this, JR.get(JR.get(this, :midletStrings), :COMMAND_ACTION), JR.lget(f, :e)])
                if (p_command != JR.get(GameCommandsFactory.jm_getInstance(), :EXIT_COMMAND)) do
                    JR.call(this, :jm_exitProgress, [false])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
    end)
  end


  def jm_updateFullScreen(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mainFeatureFactory = MainFeatureFactory.jm_getInstance()
        l_isFullScreen = JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(l_mainFeatureFactory, :FULL_SCREEN)])
        l_displayable = JR.call(JR.call(this, :jm_getDisplay, []), :jm_getCurrent, [])
        if JR.instance_of(l_displayable, MidpCanvas) do
            l_canvas = l_displayable
            JR.call(l_canvas, :jm_setFullScreenMode, [l_isFullScreen])
        end
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_getInputMappingInstructionsCanvas(this) do
    _ = this
    GameInputMappingInstructionsCanvas.jnew(this, JR.call(this, :jm_createGameLayerManager, []))
  end


  def jm_getInputMappingCanvas(this) do
    _ = this
    GameInputMappingCanvas.jnew(JR.get(this, :abeClientInformation), this, JR.call(this, :jm_createGameLayerManager, []), JR.call(this, :jm_getHelpPaintable, []))
  end


  def jm_getAboutCanvas(this) do
    _ = this
    BasicPaintablesCanvas.jnew(this, JR.get(CanvasStrings.jm_getInstance(), :ABOUT), JR.call(this, :jm_createGameLayerManager, []), JR.get(AboutPaintableFactory.jm_getInstance(), :paintableArray))
  end


  def jm_getHelpPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_createHighScoresCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_startGameCanvasRunnableInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_threadFactoryUtil = ThreadFactoryUtil.jm_getInstance()
        JR.rput(this, :thread, JR.call(l_threadFactoryUtil, :jm_getInstanceGameCanvasRunnable, [JR.get(this, :allbinaryGameCanvasRunnableInterface)]))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Thread Priority: "]), :jm_appendint, [JR.call(JR.get(this, :thread), :jm_getPriority, [])]), :jm_toString, []), this, "startGameCanvasRunnableInterface"])
        JR.call(JR.get(this, :allbinaryGameCanvasRunnableInterface), :jm_setThread, [JR.get(this, :thread)])
        JR.call(l_threadFactoryUtil, :jm_start, [JR.get(this, :thread)])
    end)
  end


  def jm_stopGameCanvasRunnableInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :gameStrings), :STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])
        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_removeAllListeners, [])
        JR.call(ColorChangeEventHandler.jm_getInstance(), :jm_removeAllListeners, [])
        GameEventHandlerUtil.jm_removeAllListeners()
        l_gameCanvasRunnableInterface = JR.get(this, :allbinaryGameCanvasRunnableInterface)
        if (l_gameCanvasRunnableInterface != NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Set Running False: "]), :jm_append, [JR.call(l_gameCanvasRunnableInterface, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :gameStrings), :STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])
            JR.call(l_gameCanvasRunnableInterface, :jm_setRunning, [false])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["StopGame - Could Not Stop", this, JR.get(JR.get(this, :gameStrings), :STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])
        end
        JR.call(ThreadUtil.jm_getInstance(), :jm_join, [JR.get(this, :thread)])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :LOAD_ALL)]) do
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Stopped Game Runnable"])
        else
            JR.call(l_progressCanvas, :jm_addNormalPortion, [50, "Stopped Main Runnable"])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :gameStrings), :STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])
    end)
  end


  def jm_getGameCanvasRunnableInterface(this) do
    _ = this
    JR.get(this, :allbinaryGameCanvasRunnableInterface)
  end


  def jm_setGameCanvasRunnableInterface(this, p_gameCanvasRunnableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allbinaryGameCanvasRunnableInterface, p_gameCanvasRunnableInterface)
    end)
  end


  def jm_createGameLayerManager(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameInfo = GameInfo.jnew(JR.get(GameTypeFactory.jm_getInstance(), :SINGLE_PLAYER), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance(), :PLAYER_TYPE_ONE), 1, 1)
        throw({:jreturn, AllBinaryGameLayerManager.jnew(JR.get(JR.get(this, :basicColorFactory), :BLACK), JR.get(JR.get(this, :basicColorFactory), :WHITE), l_gameInfo)})
    end)
  end


  def jm_getGameOptionsForm(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerManager = JR.call(this, :jm_createGameLayerManager, [])
        throw({:jreturn, JR.call(GameOptionsFormFactory.jm_getInstance(), :jm_init, [this, "Game Options", JR.call(l_layerManager, :jm_getBackgroundBasicColor, []), JR.call(l_layerManager, :jm_getForegroundBasicColor, [])])})
    end)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
        l_hashtable = JR.call(this, :jm_getCurrentStateHashtable, [])
        JR.call(GamePersistanceSingleton.jm_getInstance(), :jm_save, [JR.get(this, :abeClientInformation), l_hashtable])
    end)
  end


  def jm_getCurrentStateHashtable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getCurrentStateHashtable"])
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        if (JR.get(this, :allbinaryGameCanvasRunnableInterface) != NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()) do
            l_currentHashtable = JR.call(JR.get(this, :allbinaryGameCanvasRunnableInterface), :jm_getCurrentStateHashtable, [])
            l_enumeration = JR.call(l_currentHashtable, :jm_keys, [])
            JR.lset(f, :key, nil)
            JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
                JR.lset(f, :key, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
                JR.call(l_hashtable, :jm_put, [JR.lget(f, :key), JR.call(l_currentHashtable, :jm_get, [JR.lget(f, :key)])])
            end)
        end
        throw({:jreturn, l_hashtable})
    end)
  end


  def jm_setLoadGameForm(this, p_loadGameForm) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :loadGameForm, p_loadGameForm)
    end)
  end


  def jm_getLoadGameForm(this) do
    _ = this
    JR.get(this, :loadGameForm)
  end


  def jm_setResized(this, p_resized) when is_boolean(p_resized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :resized, p_resized)
    end)
  end

  def jm_setResized(this, a1), do: JR.scall(ProgressMidlet, :jm_setResized, [this, a1])


  def jm_isResized(this) do
    _ = this
    JR.get(this, :resized)
  end


  def jm_isDemoLoading(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :startedBefore) do
            throw({:jreturn, false})
        end
        l_displayable = JR.call(JR.call(this, :jm_getDisplay, []), :jm_getCurrent, [])
        if JR.instance_of(l_displayable, DemoCanvas) do
            l_demoCanvas = l_displayable
            if JR.call(l_demoCanvas, :jm_isDemoLoading, []) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end
end


