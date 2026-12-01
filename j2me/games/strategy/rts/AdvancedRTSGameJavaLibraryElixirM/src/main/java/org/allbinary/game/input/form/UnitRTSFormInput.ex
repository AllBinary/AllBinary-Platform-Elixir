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

defmodule UnitRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(_), do: nil

def jstatic_DECAL_ID(), do: JR.static_get(__MODULE__, :DECAL_ID, fn -> JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [23]) end)
  def jstatic_set_DECAL_ID(value), do: JR.static_put(__MODULE__, :DECAL_ID, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    JR.put(this, :newUnitGameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_groupInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface)
    this
  end

  def jinit(this, p_groupInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
        RTSFormInput.jinit(this, JR.lget(f, :groupInterface))
        UnitRTSFormInput.jinitfields(this)
        JR.lset(f, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :newUnitGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NEW_UNIT), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [WorkWaypoint.jstatic_ID(), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [50])])
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :allBinaryGameLayerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :newUnitGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.scall(RTSFormInput, :jm_process, [this, JR.lget(f, :layerManager)])
        JR.lset(f, :associatedRtsLayer2, JR.lget(f, :associatedRtsLayer))
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :associatedRtsLayer2), :geographicMapCellPositionAreaBase))
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getNextSurroundingGeographicMapCellPosition, []))
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [Layer.jstatic_ID(), JR.lget(f, :associatedRtsLayer)])
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [UnitRTSFormInput.jstatic_DECAL_ID(), JR.call((JR.lget(f, :rtsPlayerLayerInterface)), :jm_getDecalBasicColor, [])])
        if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex), JR.call(this, :jm_getInstance, [JR.lget(f, :layerManager), JR.lget(f, :item), JR.lget(f, :geographicMapCellPosition)]))
        else
            JR.lset(f, :selectedCellPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
            JR.lset(f, :positionedLayer, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)))
            JR.call(JR.lget(f, :positionedLayer), :jm_setPosition, [JR.call(JR.lget(f, :selectedCellPoint), :jm_getX, []), JR.call(JR.lget(f, :selectedCellPoint), :jm_getY, []), JR.call(JR.lget(f, :positionedLayer), :jm_getZP, [])])
            JR.lset(f, :geographicMapCompositeInterface, JR.get(JR.lget(f, :positionedLayer), :allBinaryGameLayerManagerP))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.call(JR.get(JR.lget(f, :positionedLayer), :geographicMapCellPositionAreaBase), :jm_update, [JR.lget(f, :geographicMapInterface)])
        end
        JR.lset(f, :cellPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
        JR.lset(f, :rtsLayer, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)))
        JR.call(JR.lget(f, :rtsLayer), :jm_setPosition, [(JR.call(JR.lget(f, :cellPoint), :jm_getX, []) - JR.call(JR.lget(f, :rtsLayer), :jm_getHalfWidth, [])), (JR.call(JR.lget(f, :cellPoint), :jm_getY, []) - JR.call(JR.lget(f, :rtsLayer), :jm_getHalfHeight, [])), JR.call(JR.lget(f, :rtsLayer), :jm_getZP, [])])
        JR.call(this, :jm_attemptBuild, [JR.lget(f, :associatedRtsLayer2), JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :rtsLayer), JR.lget(f, :itemIndex)])
    end)
  end

  def jm_processGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_attemptBuild(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.lset(f, :cost, JR.call(JR.lget(f, :layerInterface), :jm_getCost, []))
        JR.lset(f, :capital, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getCapital, []))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Trying to Build: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :layerInterface), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" for: $"])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :cost)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" with "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :capital), :jm_getTotalMoney, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "attemptBuild"])
        if (JR.lget(f, :cost) <= JR.call(JR.lget(f, :capital), :jm_getTotalMoney, [])) do
            JR.call(JR.lget(f, :layerInterface), :jm_construct, [JR.lget(f, :rtsPlayerLayerInterface)])
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex), CollidableDestroyableDamageableLayer.jm_getNullInstance())
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [BuildingSound.jm_getInstance()])
            JR.call(JR.lget(f, :capital), :jm_removeMoney, [JR.lget(f, :cost)])
            JR.call(AssignWaypointsUtil.jm_getInstance(), :jm_set, [JR.lget(f, :layerInterface), JR.lget(f, :associatedRtsLayer)])
            JR.call(JR.lget(f, :layerManager), :jm_appendAt, [JR.lget(f, :layerInterface), PlayersSingletonFactory.jstatic_total()])
            JR.lset(f, :advancedRTSPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
            JR.lset(f, :advancedPlayerOwnedRTSLayers, JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_getAdvancedPlayerOwnedRTSLayers, []))
            JR.call(JR.lget(f, :advancedPlayerOwnedRTSLayers), :jm_addUnit, [JR.lget(f, :layerInterface)])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :newUnitGameNotificationEvent)])
            end
        else
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
            end
        end
    end)
  end

  def jm_attemptBuild(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_attemptBuild, [this, a1, a2, a3, a4, a5])
end


