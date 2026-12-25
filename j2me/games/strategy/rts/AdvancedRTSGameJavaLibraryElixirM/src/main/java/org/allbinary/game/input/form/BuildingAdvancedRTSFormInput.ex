# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

defmodule BuildingAdvancedRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BuildingRTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :atLeastOneHouseGameNotificationEvent, nil)
    JR.put(this, :BUILD_BUILDING_RTS_LAYER_EVENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :BUILD_BUILDING_RTS_LAYER_EVENT, RTSLayerEvent.jnew(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()))
    nil
  end


  def jnew(p_groupInterface, p_isUnitProducer) when is_boolean(p_isUnitProducer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface, p_isUnitProducer)
    this
  end

  def jinit(this, p_groupInterface, p_isUnitProducer) when is_boolean(p_isUnitProducer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BuildingRTSFormInput.jinit(this, p_groupInterface, p_isUnitProducer)
        BuildingAdvancedRTSFormInput.jinitfields(this)
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :atLeastOneHouseGameNotificationEvent, GameNotificationEvent.jnew(this, "Build At Least One House First", JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BuildingRTSFormInput, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :atLeastOneHouseGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_isPositionBlocked(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(DropCellPositionHistory.jm_getInstance(), :jm_isCellPositionWithDrop, [JR.call(this, :jm_getSelectedGeographicCellPosition, [])]) || JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_isCellPositionWithDrop, [JR.call(this, :jm_getSelectedGeographicCellPosition, [])])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isBuildAttemptValid(this, p_rtsPlayerLayerInterface, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advancedRTSPlayerLayerInterface = p_rtsPlayerLayerInterface
        l_advancedPlayerOwnedRTSLayers = JR.call(l_advancedRTSPlayerLayerInterface, :jm_getAdvancedPlayerOwnedRTSLayers, [])
        l_totalHouses = JR.call(JR.call(l_advancedPlayerOwnedRTSLayers, :jm_getHouseList, []), :jm_size, [])
        if ((l_totalHouses < 1) && (JR.call(JR.call(p_layerInterface, :jm_getName, []), :jm_indexOf, [" House"]) < 0)) do
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :atLeastOneHouseGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        throw({:jreturn, JR.scall(BuildingRTSFormInput, :jm_isBuildAttemptValid, [this, p_rtsPlayerLayerInterface, p_layerInterface])})
    end)
  end


  def jm_add(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT), :jm_setRtsLayer, [p_layerInterface])
        JR.call(BuildingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT)])
        if JR.call((p_rtsPlayerLayerInterface), :jm_isLocalPlayer, []) do
            JR.call(LocalPlayerBuildingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT)])
        end
        JR.scall(BuildingRTSFormInput, :jm_add, [this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface])
    end)
  end
end


