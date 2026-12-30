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

defmodule DemoGameMidlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameMidlet
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createGameCanvasRunnable), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
        GameMidlet.jinit(this, p_clientInformationFactory)
        DemoGameMidlet.jinitfields(this)
    end)
  end


  def jm_isContinue(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.call(this, :jm_getStartStateHashtable, [])
        if ((l_hashtable != nil) && (JR.call(l_hashtable, :jm_size, []) > 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getHighestLevel(this) do
    _ = this
    1
  end


  def jm_createDemoGameCanvasRunnableInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
        throw({:jreturn, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()})
    end)
  end


  def jm_createGameCanvasRunnable(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_createGameCanvasRunnableInterface(this) do
    _ = this
    JR.call(this, :jm_createGameCanvasRunnable, [JR.call(this, :jm_createGameLayerManager, [])])
  end


  def jm_demoSetup(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_postDemoSetup(this) do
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
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setDemo"])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_start, [])
            JR.call(PrimaryThreadPool.jm_getInstance(), :jm_runTask, [DemoRunnable.jnew(this)])
        end)
    end)
  end


  def jm_createGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_CREATE_GAME = "createGame"
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, l_CREATE_GAME])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            JR.call(l_progressCanvas, :jm_start, [])
            l_hashtable = JR.call(this, :jm_getStartStateHashtable, [])
            JR.call(this, :jm_setStartStateHashtable, [JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)])
            JR.call(PrimaryThreadPool.jm_getInstance(), :jm_runTask, [CreateGameRunnable.jnew(this, l_hashtable)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, l_CREATE_GAME])
        end)
    end)
  end


  def jm_isReady(this) do
    _ = this
    true
  end
end


