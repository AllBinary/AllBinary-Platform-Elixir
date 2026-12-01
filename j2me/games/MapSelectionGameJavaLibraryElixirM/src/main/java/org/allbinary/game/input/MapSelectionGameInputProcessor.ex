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
# package org.allbinary.game.input

defmodule MapSelectionGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Processor
  def jinterfaces(), do: [GameInputProcessorInterface, PlayerGameInputCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onInput), do: BasicArrayList
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameCanvas, nil)
    JR.put(this, :raceTrackGeographicMapInterfaceFactoryInterface, nil)
    JR.put(this, :preGameSelectorPaintable, nil)
    JR.put(this, :inputTimeHelper, nil)
    JR.put(this, :playerGameInput, nil)
    JR.put(this, :lockedIndex, 0)
    JR.put(this, :abRunnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        JR.put(this, :inputTimeHelper, TimeDelayHelper.jnew(650))
        
        
        JR.put(this, :abRunnable, MapSelectionRunnable.jnew(this))
    nil
  end


  def jnew(p_gameCanvas, p_raceTrackGeographicMapInterfaceFactoryInterface, p_mapSelectorPaintable, p_lockedIndex) when is_integer(p_lockedIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas, p_raceTrackGeographicMapInterfaceFactoryInterface, p_mapSelectorPaintable, p_lockedIndex)
    this
  end

  def jinit(this, p_gameCanvas, p_raceTrackGeographicMapInterfaceFactoryInterface, p_mapSelectorPaintable, p_lockedIndex) when is_integer(p_lockedIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :gameCanvas, p_gameCanvas)
      JR.lset(f, :raceTrackGeographicMapInterfaceFactoryInterface, p_raceTrackGeographicMapInterfaceFactoryInterface)
      JR.lset(f, :mapSelectorPaintable, p_mapSelectorPaintable)
      JR.lset(f, :lockedIndex, p_lockedIndex)
      Processor.jinit(this)
      jinitfields(this)
        JR.put(this, :gameCanvas, JR.lget(f, :gameCanvas))
        JR.put(this, :raceTrackGeographicMapInterfaceFactoryInterface, JR.lget(f, :raceTrackGeographicMapInterfaceFactoryInterface))
        JR.put(this, :preGameSelectorPaintable, JR.lget(f, :mapSelectorPaintable))
        JR.put(this, :playerGameInput, GameInputProcessorComposite.jnew("Map Selection", this))
        JR.put(this, :lockedIndex, JR.lget(f, :lockedIndex))
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(this, :jm_getPlayerGameInput, []), :jm_update, [])
    end)
  end


  def jm_onInput(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :anyType, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :key, GameKeyEventUtil.jm_getKey(JR.lget(f, :anyType)))
            if ((((JR.lget(f, :key) == Canvas.jstatic_LEFT()) || (JR.lget(f, :key) == Canvas.jstatic_RIGHT())) || (JR.lget(f, :key) == Canvas.jstatic_UP())) || (JR.lget(f, :key) == Canvas.jstatic_DOWN())) do
                if JR.call(JR.get(this, :inputTimeHelper), :jm_isTimeTNT, []) do
                    JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
                    JR.call(JR.call(JR.get(this, :preGameSelectorPaintable), :jm_getPreGameSelectionForm, []), :jm_processInputKey, [JR.lget(f, :key)])
                    throw(:jbreak)
                end
            else
                if (JR.lget(f, :key) == Canvas.jstatic_KEY_NUM0()) do
                JR.lset(f, :selectedIndex, JR.call(JR.call(JR.get(this, :preGameSelectorPaintable), :jm_getPreGameSelectionForm, []), :jm_getSelectedIndex, []))
                if ((JR.lget(f, :selectedIndex) < JR.get(this, :lockedIndex)) || !JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, [])) do
                    if !JR.call(JR.get(this, :abRunnable), :jm_isRunning, []) do
                        JR.call(JR.get(this, :abRunnable), :jm_setRunning, [true])
                        JR.call(ThreadObjectUtil.jm_getInstance(), :jm_processThread, [JR.get(this, :abRunnable)])
                    end
                    throw(:jbreak)
                else
                    JR.call(LockedFeatureNotificationUtil.jm_getInstance(), :jm_fire, [])
                end
            end
            end
            JR.call(JR.lget(f, :list), :jm_clear, [])
        end)
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        nil
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(this, :jm_toString, [])})
    end)
  end


  def jm_getPlayerGameInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :playerGameInput)})
    end)
  end
end


