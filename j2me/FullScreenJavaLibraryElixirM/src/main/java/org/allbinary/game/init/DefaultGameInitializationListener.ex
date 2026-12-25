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
# package org.allbinary.game.init

defmodule DefaultGameInitializationListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameInitializedListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onGameInitialized), do: GameInitializedEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :swtJOGLProcessor, nil)
    JR.put(this, :firstTime, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :swtJOGLProcessor, SWTJOGLProcessor.jm_getInstance())
        JR.put(this, :firstTime, true)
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
      JObject.jinit(this)
      jinitfields(this)
        l_gameInitializedEventHandler = GameInitializedEventHandler.jm_getInstance()
        JR.call(l_gameInitializedEventHandler, :jm_removeAllListeners, [])
        JR.call(l_gameInitializedEventHandler, :jm_addListenerInterface, [this])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onGameInitialized(this, p_gameInitializedEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_ON_GAME_INITIALIZED = "onGameInitialized"
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, l_ON_GAME_INITIALIZED])
            JR.jwhile(fn -> !JR.call(JR.get(this, :swtJOGLProcessor), :jm_isHolderCreated, []) end, fn ->
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :UPDATE), this, l_ON_GAME_INITIALIZED])
                J.Thread.jm_sleep(20)
            end)
            JR.call(FeatureResourceInitializationUtil.jm_getInstance(), :jm_init, [JR.call(p_gameInitializedEvent, :jm_getLevel, [])])
            if JR.get(this, :firstTime) do
                JR.put(this, :firstTime, false)
            else
                JR.call(JR.get(this, :swtJOGLProcessor), :jm_onSurfaceChanged, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, l_ON_GAME_INITIALIZED, JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


