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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        JR.rput(this, :inputTimeHelper, TimeDelayHelper.jnew(650))
        
        
        JR.rput(this, :abRunnable, MapSelectionRunnable.jnew(this, this))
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
      Processor.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameCanvas, p_gameCanvas)
        JR.rput(this, :raceTrackGeographicMapInterfaceFactoryInterface, p_raceTrackGeographicMapInterfaceFactoryInterface)
        JR.rput(this, :preGameSelectorPaintable, p_mapSelectorPaintable)
        JR.rput(this, :playerGameInput, GameInputProcessorComposite.jnew("Map Selection", this))
        JR.put(this, :lockedIndex, p_lockedIndex)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getPlayerGameInput, []), :jm_update, [])
    end)
  end


  def jm_onInput(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_list, :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_anyType = JR.call(p_list, :jm_get, [JR.lget(f, :index)])
            l_key = GameKeyEventUtil.jm_getKey(l_anyType)
            if ((((l_key == MidpCanvas.jstatic_LEFT()) || (l_key == MidpCanvas.jstatic_RIGHT())) || (l_key == MidpCanvas.jstatic_UP())) || (l_key == MidpCanvas.jstatic_DOWN())) do
                if JR.call(JR.get(this, :inputTimeHelper), :jm_isTimeTNT, []) do
                    JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
                    JR.call(JR.call(JR.get(this, :preGameSelectorPaintable), :jm_getPreGameSelectionForm, []), :jm_processInputKey, [l_key])
                    throw(:jbreak)
                end
            else
                if (l_key == MidpCanvas.jstatic_KEY_NUM0()) do
                l_selectedIndex = JR.call(JR.call(JR.get(this, :preGameSelectorPaintable), :jm_getPreGameSelectionForm, []), :jm_getSelectedIndex, [])
                if ((l_selectedIndex < JR.get(this, :lockedIndex)) || !JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, [])) do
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
            JR.call(p_list, :jm_clear, [])
        end)
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.call(this, :jm_toString, [])
  end


  def jm_getPlayerGameInput(this) do
    _ = this
    JR.get(this, :playerGameInput)
  end
end


