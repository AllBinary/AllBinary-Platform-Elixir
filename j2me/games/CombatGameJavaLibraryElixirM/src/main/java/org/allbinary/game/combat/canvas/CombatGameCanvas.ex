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
# package org.allbinary.game.combat.canvas

defmodule CombatGameCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initApp), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_basicLayerProcessor(), do: JR.static_get(__MODULE__, :basicLayerProcessor, fn -> nil end)
  def jstatic_set_basicLayerProcessor(value), do: JR.static_put(__MODULE__, :basicLayerProcessor, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :basicLayerProcessor, fn -> jstatic_set_basicLayerProcessor(JR.anew(0, nil)) end)
    end)
    nil
  end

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


  def jnew(p_cmdListener, p_gameLayerManager, p_highScoresFactoryInterface, p_gameInitializationInterfaceFactoryInterface, p_buffered) when is_boolean(p_buffered) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cmdListener, p_gameLayerManager, p_highScoresFactoryInterface, p_gameInitializationInterfaceFactoryInterface, p_buffered)
    this
  end

  def jinit(this, p_cmdListener, p_gameLayerManager, p_highScoresFactoryInterface, p_gameInitializationInterfaceFactoryInterface, p_buffered) when is_boolean(p_buffered) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryGameCanvas.jinit(this, p_cmdListener, p_gameLayerManager, p_highScoresFactoryInterface, p_gameInitializationInterfaceFactoryInterface, p_buffered)
        CombatGameCanvas.jinitfields(this)
    end)
  end


  def jm_CombatGameCanvas_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(DestroyEventCircularStaticPool.jm_getInstance(), :jm_init, [this])
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [50, "Destroy Events"])
    end)
  end


  def jm_initApp(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_CombatGameCanvas_init(this)
        JR.scall(AllBinaryGameCanvas, :jm_initApp, [this, p_abeClientInformation])
    end)
  end


  def jm_initConfigurablePortion(this, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        DestroyedLayerProcessor.jm_init()
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [p_portion, "Basic Processors"])
        l_features = Features.jm_getInstance()
        l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :DROPPED_ITEMS)]) && JR.call(l_features, :jm_isFeature, [JR.get(l_gameFeatureFactory, :DROPPED_ITEMS_FROM_DEATH)])) do
            CombatGameCanvas.jstatic_set_basicLayerProcessor(JR.anew(2, nil))
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 0, DestroyedLayerProcessor.jm_getInstance())
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 1, DropLayerProcessor.jm_getInstance())
        else
            CombatGameCanvas.jstatic_set_basicLayerProcessor(JR.anew(1, nil))
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 0, DestroyedLayerProcessor.jm_getInstance())
        end
    end)
  end

  def jm_initConfigurablePortion(this, a1), do: JR.scall(AllBinaryGameCanvas, :jm_initConfigurablePortion, [this, a1])


  def jm_processPlayingGame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(AllBinaryGameCanvas, :jm_processPlayingGame, [this])
        JR.lset(f, :index, JR.alength(CombatGameCanvas.jstatic_basicLayerProcessor()))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(CombatGameCanvas.jstatic_basicLayerProcessor(), JR.lget(f, :index)), :jm_process, [JR.get(this, :gameLayerManager)])
        end)
    end)
  end


  def jm_cleanupGame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(AllBinaryGameCanvas, :jm_cleanupGame, [this])
        JR.lset(f, :index, JR.alength(CombatGameCanvas.jstatic_basicLayerProcessor()))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.call(JR.aget(CombatGameCanvas.jstatic_basicLayerProcessor(), JR.lget(f, :index)), :jm_getList, []), :jm_clear, [])
        end)
        JR.call(GroupLayerManagerListener.jm_getInstance(), :jm_clear, [])
        JR.call(GroupLayerManagerListener.jm_getInstance(), :jm_log, [])
        JR.call(DestroyedEventHandler.jm_getInstance(), :jm_removeAllListeners, [])
        JR.call(this, :jm_cleanupManager, [])
    end)
  end


  def jm_cleanupManager(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gameLayerManager), :jm_cleanup, [])
    end)
  end
end


