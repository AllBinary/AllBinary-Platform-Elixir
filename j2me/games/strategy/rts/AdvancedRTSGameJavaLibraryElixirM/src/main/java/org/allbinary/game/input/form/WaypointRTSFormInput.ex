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

  def jrc(), do: 1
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
        JR.rput(this, :WAYPOINT_EVENT, RTSLayerEvent.jnew(NullRTSLayer.jstatic_NULL_RTS_LAYER()))
        
        
        
        
        
        
        
        JR.rput(this, :stickyAssociatedRtsLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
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
        RTSFormInput.jinit(this, p_groupInterface)
        WaypointRTSFormInput.jinitfields(this)
        JR.put(this, :isPrimaryWaypointCreator, p_isPrimaryWaypointCreator)
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        JR.rput(this, :dragToSpotGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :DRAG_TO_SPOT), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :spotTakenGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :SPOT_TAKEN), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :buildingCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :BUILDING_COLLISION), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :roadCollisionGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :ROAD_COLLISION), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :newWaypointGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NEW_WAYPOINT), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
        JR.rput(this, :noMoneyGameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(RTSGameStrings.jm_getInstance(), :NO_MONEY), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.get(l_basicColorFactory, :WHITE), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = p_allBinaryGameLayerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :dragToSpotGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :spotTakenGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :buildingCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :roadCollisionGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :newWaypointGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
        JR.call(JR.get(this, :noMoneyGameNotificationEvent), :jm_setBasicColorP, [JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])])
    end)
  end


  def jm_processAtPoint(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSFormInput, :jm_process, [this, p_layerManager])
        if (JR.call(this, :jm_isStickyItemSelected, []) || (p_associatedRtsLayer == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
            if (JR.call(this, :jm_isStickyItemSelected, []) && (p_associatedRtsLayer == CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
                l_geographicMapCompositeInterface = p_layerManager
                l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
                l_allBinaryTiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
                l_x = JR.int32(JR.call(p_point, :jm_getX, []) + JR.call(l_allBinaryTiledLayer, :jm_getXP, []))
                l_y = JR.int32(JR.call(p_point, :jm_getY, []) + JR.call(l_allBinaryTiledLayer, :jm_getYP, []))
                l_geographicMapCellPosition = JR.call(l_geographicMapInterface, :jm_getCellPositionAtXY, [l_x, l_y])
                __MODULE__.jm_processCellPosition(this, p_rtsPlayerLayerInterface, p_layerManager, l_geographicMapCellPosition)
            else
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :dragToSpotGameNotificationEvent)])
                end
            end
        else
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :spotTakenGameNotificationEvent)])
            end
        end
    end)
  end


  def jm_processCellPosition(this, p_rtsPlayerLayerInterface, p_layerManager, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemIndex = JR.call(this, :jm_getSelectedStickyItemIndex, [])
        if (JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), l_itemIndex) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), l_itemIndex, JR.call(this, :jm_getInstance, [p_layerManager, JR.call(this, :jm_getSelectedStickyItem, []), p_geographicMapCellPosition]))
        else
            l_cellPoint = JR.call(p_geographicMapCellPosition, :jm_getPoint, [])
            l_rtsLayer = JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), l_itemIndex)
            JR.call(l_rtsLayer, :jm_setPosition, [JR.call(l_cellPoint, :jm_getX, []), JR.call(l_cellPoint, :jm_getY, []), JR.call(l_rtsLayer, :jm_getZP, [])])
            l_geographicMapCompositeInterface = JR.get(l_rtsLayer, :allBinaryGameLayerManagerP)
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            JR.call(JR.get(l_rtsLayer, :geographicMapCellPositionAreaBase), :jm_update, [l_geographicMapInterface])
        end
        JR.call(this, :jm_attemptBuild, [p_rtsPlayerLayerInterface, p_layerManager, JR.aget(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), l_itemIndex), l_itemIndex])
    end)
  end


  def jm_processStickyGameSpecific(this, p_associatedRtsLayer, p_rtsPlayerLayerInterface, p_layerManager, p_item, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Set Sticking Item: " <> JR.str(p_item), this, "processSticky"])
        JR.call(this, :jm_setSelectedStickyItem, [p_item])
        JR.call(this, :jm_setSelectedStickyItemIndex, [p_index])
        JR.call(this, :jm_setStickyItemSelected, [true])
        JR.rput(this, :stickyAssociatedRtsLayer, p_associatedRtsLayer)
        JR.call(JR.call(this, :jm_getHashtable, []), :jm_put, [Layer.jstatic_ID(), p_associatedRtsLayer])
    end)
  end

  def jm_processStickyGameSpecific(this, a1, a2, a3, a4, a5), do: JR.scall(RTSFormInput, :jm_processStickyGameSpecific, [this, a1, a2, a3, a4, a5])


  def jm_attemptBuild(this, p_rtsPlayerLayerInterface, p_layerManager, p_layerInterface, p_itemIndex) when is_integer(p_itemIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Layer: " <> JR.str(p_layerInterface), this, "attemptBuild"])
        if (p_layerInterface == nil) do
            JR.call(JR.get(this, :logUtil), :jm_put, ["Layer was null", this, "attemptBuild", JR.exception("Exception", "")])
            throw({:jreturn, false})
        end
        l_geographicMapCellPositionArea = JR.get(p_layerInterface, :geographicMapCellPositionAreaBase)
        l_list = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        if (JR.call(DropCellPositionHistory.jm_getInstance(), :jm_anyCellPositionWithDrop, [l_list]) || JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_anyCellPositionWithDrop, [l_list])) do
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :buildingCollisionGameNotificationEvent)])
            end
            throw({:jreturn, false})
        end
        l_geographicMapCompositeInterface = p_layerManager
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_raceTrackGeographicMapCellTypeFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellTypeFactory, [])
        JR.lset(f, :geographicMapCellType, nil)
        JR.lset(f, :index, JR.call(l_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapCellType, JR.call(l_geographicMapInterface, :jm_getCellTypeAt, [JR.call(l_list, :jm_get, [JR.lget(f, :index)])]))
            if JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
                if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                    JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :roadCollisionGameNotificationEvent)])
                end
                throw({:jreturn, false})
            end
        end)
        l_cost = JR.call(p_layerInterface, :jm_getCost, [])
        l_capital = JR.call(p_rtsPlayerLayerInterface, :jm_getCapital, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Trying to Build: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_layerInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" for: $"])
        JR.call(l_stringBuffer, :jm_appendint, [l_cost])
        JR.call(l_stringBuffer, :jm_append, [" with "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_capital, :jm_getTotalMoney, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "attemptBuild"])
        if (l_cost <= JR.call(l_capital, :jm_getTotalMoney, [])) do
            JR.call(p_layerInterface, :jm_construct, [p_rtsPlayerLayerInterface])
            JR.aset(JR.get(this, :newUnconstructedRTSLayerInterfaceArray), p_itemIndex, CollidableDestroyableDamageableLayer.jm_getNullInstance())
            JR.call(l_capital, :jm_removeMoney, [l_cost])
            JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_addList, [l_list, p_layerInterface])
            l_geographicMapCellPosition = JR.call(l_geographicMapInterface, :jm_getCellPositionAtXY, [JR.call(p_layerInterface, :jm_getXP, []), JR.call(p_layerInterface, :jm_getYP, [])])
            l_waypointLayer = p_layerInterface
            __MODULE__.jm_addWayPoint(this, l_waypointLayer)
            l_rtsPlayerGameInput = JR.call(p_rtsPlayerLayerInterface, :jm_getPlayerGameInput, [])
            JR.call(l_rtsPlayerGameInput, :jm_setSelectedRTSLayer, [p_layerInterface, l_geographicMapCellPosition])
            l_advancedRTSPlayerLayerInterface = p_rtsPlayerLayerInterface
            JR.call(JR.call(l_advancedRTSPlayerLayerInterface, :jm_getAdvancedPlayerOwnedRTSLayers, []), :jm_addWaypoint, [p_layerInterface])
            JR.call(p_layerManager, :jm_append, [p_layerInterface])
            l_waypointAvancedRTSGameLayer = l_waypointLayer
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [JR.call(JR.call(JR.call(l_waypointAvancedRTSGameLayer, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getSound, [])])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
                JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :newWaypointGameNotificationEvent)])
            end
            throw({:jreturn, true})
        else
            JR.call(p_rtsPlayerLayerInterface, :jm_add, [ErrorSound.jm_getInstance()])
            if !JR.call(p_rtsPlayerLayerInterface, :jm_implmentsArtificialIntelligenceCompositeInterface, []) do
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
      _ = nil
        l_stickyAssociatedAdvandedRtsLayer = JR.get(this, :stickyAssociatedRtsLayer)
        l_list = JR.call(JR.call(l_stickyAssociatedAdvandedRtsLayer, :jm_getWaypointBehavior, []), :jm_getOwnedWaypointList, [])
        JR.call(RTSLayerUtil.jm_getInstance(), :jm_destroyAndClear, [l_list])
        JR.call(l_list, :jm_add, [p_layerInterface])
        if JR.get(this, :isPrimaryWaypointCreator) do
            JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_setWaypointLayer, [p_layerInterface])
        end
        JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [p_layerInterface])
        JR.call(WaypointEventHandlerFactory.jm_getInstance(JR.aget(JR.call(p_layerInterface, :jm_getGroupInterface, []), 0)), :jm_fireEvent, [JR.get(this, :WAYPOINT_EVENT)])
    end)
  end
end


