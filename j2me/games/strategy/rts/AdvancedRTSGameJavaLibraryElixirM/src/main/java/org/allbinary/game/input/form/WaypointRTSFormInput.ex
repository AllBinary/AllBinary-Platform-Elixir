# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

defmodule WaypointRTSFormInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSFormInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_addWayPoint), do: WaypointLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :WAYPOINT_EVENT, nil)
    JR.put(this, :dragToSpotGameNotificationEvent, nil)
    JR.put(this, :spotTakenGameNotificationEvent, nil)
    JR.put(this, :buildingCollisionGameNotificationEvent, nil)
    JR.put(this, :roadCollisionGameNotificationEvent, nil)
    JR.put(this, :newWaypointGameNotificationEvent, nil)
    JR.put(this, :noMoneyGameNotificationEvent, nil)
    JR.put(this, :isPrimaryWaypointCreator, false)
    JR.put(this, :stickyAssociatedRtsLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :WAYPOINT_EVENT, RTSLayerEvent.jnew(NullRTSLayer.jstatic_NULL_RTS_LAYER()))
        
        
        
        
        
        
        
        JR.put(this, :stickyAssociatedRtsLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
    nil
  end


  def jnew(p_groupInterface, p_isPrimaryWaypointCreator) when is_boolean(p_isPrimaryWaypointCreator) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface, p_isPrimaryWaypointCreator)
    this
  end

  def jinit(this, p_groupInterface, p_isPrimaryWaypointCreator) when is_boolean(p_isPrimaryWaypointCreator) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :isPrimaryWaypointCreator, p_isPrimaryWaypointCreator)
        RTSFormInput.jinit(this, JR.lget(f, :groupInterface))
        WaypointRTSFormInput.jinitfields(this)
        JR.put(this, :isPrimaryWaypointCreator, JR.lget(f, :isPrimaryWaypointCreator))
        JR.lset(f, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :dragToSpotGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :DRAG_TO_SPOT), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :spotTakenGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SPOT_TAKEN), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :buildingCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING_COLLISION), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :roadCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :ROAD_COLLISION), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :newWaypointGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NEW_WAYPOINT), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.put(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [2]), JR.get(JR.lget(f, :basicColorFactory), :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
        JR.call(JR.get(this, :dragToSpotGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :spotTakenGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :roadCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :newWaypointGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processAtPoint(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :point, p_point)
        JR.scall(RTSFormInput, :jm_process, [this, JR.lget(f, :layerManager)])
        if (JR.call(this, :jm_isStickyItemSelected, []) || (JR.lget(f, :associatedRtsLayer) == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_isStickyItemSelected, []) && (JR.lget(f, :associatedRtsLayer) == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
                JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :layerManager))
                JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
                JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
                JR.lset(f, :x, JR.add(JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getXP, [])))
                JR.lset(f, :y, JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getYP, [])))
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.lget(f, :x), JR.lget(f, :y)]))
                JR.call(this, :jm_processCellPosition, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.lget(f, :geographicMapCellPosition)])
            else
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :dragToSpotGameNotificationEvent)])
                end
            end
        else
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :spotTakenGameNotificationEvent)])
            end
        end
    end)
  end


  def jm_processCellPosition(this, p_rtsPlayerLayerInterface, p_layerManager, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :itemIndex, JR.call(this, :jm_getSelectedStickyItemIndex, []))
        if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex), JR.call(this, :jm_getInstance, [JR.lget(f, :layerManager), JR.call(this, :jm_getSelectedStickyItem, []), JR.lget(f, :geographicMapCellPosition)]))
        else
            JR.lset(f, :cellPoint, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
            JR.lset(f, :rtsLayer, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)))
            JR.call(JR.lget(f, :rtsLayer), :jm_setPosition, [JR.call(JR.lget(f, :cellPoint), :jm_getX, []), JR.call(JR.lget(f, :cellPoint), :jm_getY, []), JR.call(JR.lget(f, :rtsLayer), :jm_getZP, [])])
            JR.lset(f, :geographicMapCompositeInterface, JR.get(JR.lget(f, :rtsLayer), :allBinaryGameLayerManagerP))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.call(JR.get(JR.lget(f, :rtsLayer), :geographicMapCellPositionAreaBase), :jm_update, [JR.lget(f, :geographicMapInterface)])
        end
        JR.call(this, :jm_attemptBuild, [JR.lget(f, :rtsPlayerLayerInterface), JR.lget(f, :layerManager), JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), JR.lget(f, :itemIndex)), JR.lget(f, :itemIndex)])
    end)
  end


  def jm_processStickyGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedRtsLayer, p_associatedRtsLayer)
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :item, p_item)
      JR.lset(f, :index, p_index)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Set Sticking Item: " <> JR.str(JR.lget(f, :item)), this, "processSticky"])
        JR.call(this, :jm_setSelectedStickyItem, [JR.lget(f, :item)])
        JR.call(this, :jm_setSelectedStickyItemIndex, [JR.lget(f, :index)])
        JR.call(this, :jm_setStickyItemSelected, [true])
        JR.put(this, :stickyAssociatedRtsLayer, JR.lget(f, :associatedRtsLayer))
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [Layer.jstatic_ID(), JR.lget(f, :associatedRtsLayer)])
    end)
  end

  def jm_processStickyGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processStickyGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_attemptBuild(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :itemIndex, p_itemIndex)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Layer: " <> JR.str(JR.lget(f, :layerInterface)), this, "attemptBuild"])
        if (JR.lget(f, :layerInterface) == nil) do
            JR.call(JR.get(this, :logUtil), :jm_put, ["Layer was null", this, "attemptBuild", JR.exception("Exception", "")])
            throw({:jreturn, false})
        end
        JR.lset(f, :geographicMapCellPositionArea, JR.get(JR.lget(f, :layerInterface), :geographicMapCellPositionAreaBase))
        JR.lset(f, :list, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        if (JR.call(DropCellPositionHistory.jm_getInstance(), :jm_anyCellPositionWithDrop, [JR.lget(f, :list)]) || JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_anyCellPositionWithDrop, [JR.lget(f, :list)])) do
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        JR.lset(f, :geographicMapCompositeInterface, JR.lget(f, :layerManager))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, []))
        JR.lset(f, :geographicMapCellType, nil)
        JR.lset(f, :index, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapCellType, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellTypeAt, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)])]))
            if JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :roadCollisionGameNotificationEvent)])
                end
                throw({:jreturn, false})
            end
        end)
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
            JR.call(JR.lget(f, :capital), :jm_removeMoney, [JR.lget(f, :cost)])
            JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_addList, [JR.lget(f, :list), JR.lget(f, :layerInterface)])
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getYP, [])]))
            JR.lset(f, :waypointLayer, JR.lget(f, :layerInterface))
            JR.call(this, :jm_addWayPoint, [JR.lget(f, :waypointLayer)])
            JR.lset(f, :rtsPlayerGameInput, JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_getPlayerGameInput, []))
            JR.call(JR.lget(f, :rtsPlayerGameInput), :jm_setSelectedRTSLayer, [JR.lget(f, :layerInterface), JR.lget(f, :geographicMapCellPosition)])
            JR.lset(f, :advancedRTSPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
            JR.call(JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_getAdvancedPlayerOwnedRTSLayers, []), :jm_addWaypoint, [JR.lget(f, :layerInterface)])
            JR.call(JR.lget(f, :layerManager), :jm_append, [JR.lget(f, :layerInterface)])
            JR.lset(f, :waypointAvancedRTSGameLayer, JR.lget(f, :waypointLayer))
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [JR.call(JR.call(JR.call(JR.lget(f, :waypointAvancedRTSGameLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getSound, [])])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :newWaypointGameNotificationEvent)])
            end
            throw({:jreturn, true})
        else
            JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(JR.lget(f, :rtsPlayerLayerInterface), :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :noMoneyGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
    end)
  end

  def jm_attemptBuild(this, a1, a2, a3, a4), do: JR.scall(RTSFormInput, :jm_attemptBuild, [this, a1, a2, a3, a4])


  def jm_addWayPoint(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :stickyAssociatedAdvandedRtsLayer, JR.get(this, :stickyAssociatedRtsLayer))
        JR.lset(f, :list, JR.call(JR.call(JR.lget(f, :stickyAssociatedAdvandedRtsLayer), :jm_getWaypointBehavior, []), :jm_getOwnedWaypointList, []))
        JR.call(RTSLayerUtil.jm_getInstance(), :jm_destroyAndClear, [JR.lget(f, :list)])
        JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :layerInterface)])
        if JR.get(this, :isPrimaryWaypointCreator) do
            JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_setWaypointLayer, [JR.lget(f, :layerInterface)])
        end
        JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [JR.lget(f, :layerInterface)])
        JR.call(WaypointEventHandlerFactory.jm_getInstance(JR.aget(JR.call(JR.lget(f, :layerInterface), :jm_getGroupInterface, []), 0)), :jm_fireEvent, [JR.get(this, :WAYPOINT_EVENT)])
    end)
  end
end


