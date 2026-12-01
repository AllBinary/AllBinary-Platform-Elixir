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
        
        JR.put(this, :BUILD_BUILDING_RTS_LAYER_EVENT, RTSLayerEvent.jnew(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()))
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
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :isUnitProducer, p_isUnitProducer)
        BuildingRTSFormInput.jinit(this, JR.lget(f, :groupInterface), JR.lget(f, :isUnitProducer))
        BuildingAdvancedRTSFormInput.jinitfields(this)
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :atLeastOneHouseGameNotificationEvent, GameNotificationEvent.jnew(this, "Build At Least One House First", JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(BuildingRTSFormInput, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :allBinaryGameLayerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.call(JR.get(this, :atLeastOneHouseGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_isPositionBlocked(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :advancedRTSPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
        JR.lset(f, :advancedPlayerOwnedRTSLayers, JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_getAdvancedPlayerOwnedRTSLayers, []))
        JR.lset(f, :totalHouses, JR.call(JR.call(JR.lget(f, :advancedPlayerOwnedRTSLayers), :jm_getHouseList, []), :jm_size, []))
        if ((JR.lget(f, :totalHouses) < 1) && (JR.call(JR.call(JR.lget(f, :layerInterface), :jm_getName, []), :jm_indexOf, [" House"]) < 0)) do
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :atLeastOneHouseGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        throw({:jreturn, JR.scall(BuildingRTSFormInput, :jm_isBuildAttemptValid, [this, JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerInterface)])})
    end)
  end


  def jm_add(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.call(JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT), :jm_setRtsLayer, [JR.lget(f, :layerInterface)])
        JR.call(BuildingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT)])
        if JR.call((JR.lget(f, :rtsPlayerLayerInterface)), :jm_isLocalPlayer, []) do
            JR.call(LocalPlayerBuildingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :BUILD_BUILDING_RTS_LAYER_EVENT)])
        end
        JR.scall(BuildingRTSFormInput, :jm_add, [this, JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :layerInterface)])
    end)
  end
end


