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

defmodule CreateGameRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :demoGameMidlet, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :startGameMidletEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_demoGameMidlet, p_hashtable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_demoGameMidlet, p_hashtable)
    this
  end

  def jinit(this, p_demoGameMidlet, p_hashtable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :demoGameMidlet, p_demoGameMidlet)
        JR.rput(this, :hashtable, p_hashtable)
        JR.rput(this, :startGameMidletEvent, DemoGameMidletEvent.jnew(this, JR.get(DemoGameMidletStateFactory.jm_getInstance(), :START_GAME)))
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(JR.get(this, :demoGameMidlet), :jm_commandAction, [JR.get(MyCommandsFactory.jm_getInstance(), :SET_DISPLAYABLE), l_progressCanvas])
            JR.call(JR.get(this, :demoGameMidlet), :jm_stopGameCanvasRunnableInterface, [])
            JR.call(JR.get(this, :demoGameMidlet), :jm_setGameCanvasRunnableInterface, [JR.call(JR.get(this, :demoGameMidlet), :jm_createGameCanvasRunnableInterface, [])])
            JR.call(JR.call(JR.get(this, :demoGameMidlet), :jm_getGameCanvasRunnableInterface, []), :jm_setLoadStateHashtable, [JR.get(this, :hashtable)])
            JR.call(JR.get(this, :demoGameMidlet), :jm_startGameCanvasRunnableInterface, [])
            JR.call(DemoGameMidletEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :startGameMidletEvent)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END_RUNNABLE), this, JR.get(JR.get(this, :commonStrings), :RUN)])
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
    end)
  end
end


