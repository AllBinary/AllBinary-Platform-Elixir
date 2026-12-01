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
# package org.allbinary.game.layer.unit

defmodule UnitLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AdvancedRTSGameLayer
  def jinterfaces(), do: [BuildingEventListenerInterface, TrackingEventListenerInterface]
  def jstatic_method?(:jm_getStaticType, 0), do: true
  def jstatic_method?(:jm_getPartialpositionlist, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_updateWaypointBehavior), do: BasicGeographicMap
  def jparam_type(:jm_construct), do: RTSPlayerLayerInterface
  def jparam_type(:jm_setClosestGeographicMapCellHistory), do: BasicArrayList
  def jparam_type(:jm_onMovement), do: TrackingEvent
  def jparam_type(:jm_onMovementFound), do: TrackingEvent
  def jparam_type(:jm_processBuiltTick), do: AllBinaryLayerManager
  def jparam_type(:jm_teleportTo), do: GeographicMapCellPosition
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_accelerate), do: BasicDecimal
  def jparam_type(:jm_fireAll), do: AllBinaryLayerManager
  def jparam_type(:jm_trackTo), do: String
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_onBuildingEvent), do: RTSLayerEvent
  def jparam_type(:jm_handleCost), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_partialPositionList(), do: JR.static_get(__MODULE__, :partialPositionList, fn -> BasicArrayListS.jnew(4) end)
  def jstatic_set_partialPositionList(value), do: JR.static_put(__MODULE__, :partialPositionList, value)
def jstatic_SENSOR_RANGE_MULTIPLIER(), do: JR.static_get(__MODULE__, :SENSOR_RANGE_MULTIPLIER, fn -> 6 end)
  def jstatic_set_SENSOR_RANGE_MULTIPLIER(value), do: JR.static_put(__MODULE__, :SENSOR_RANGE_MULTIPLIER, value)
def jstatic_MOVE(), do: JR.static_get(__MODULE__, :MOVE, fn -> "Moving" end)
  def jstatic_set_MOVE(value), do: JR.static_put(__MODULE__, :MOVE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :groupCommonFactory, nil)
    JR.put(this, :layerPartialCellPositionsUtil, nil)
    JR.put(this, :layerDistanceUtil, nil)
    JR.put(this, :angleFactory, nil)
    JR.put(this, :cellPositionFactory, nil)
    JR.put(this, :maxResourceLoad, 0)
    JR.put(this, :vehicleProperties, nil)
    JR.put(this, :accelerationBasicDecimal, nil)
    JR.put(this, :decelerationBasicDecimal, nil)
    JR.put(this, :trackingEvent, nil)
    JR.put(this, :damageFloaters, nil)
    JR.put(this, :damageFloatersPaintableInterface, nil)
    JR.put(this, :healthBar, nil)
    JR.put(this, :moveSoundInterface, nil)
    JR.put(this, :initResourceAnimation, nil)
    JR.put(this, :resourceAnimation, nil)
    JR.put(this, :initPathAnimation, nil)
    JR.put(this, :pathAnimation, nil)
    JR.put(this, :captionAnimationHelper, nil)
    JR.put(this, :decalAnimation, nil)
    JR.put(this, :waypointLayerInterfaceFactoryInterface, nil)
    JR.put(this, :resourceLoad, 0)
    JR.put(this, :weaponRange, 0)
    JR.put(this, :rtsLogHelper, nil)
    JR.put(this, :rotationAnimationInterfaceP, nil)
    JR.put(this, :movementAngle, nil)
    JR.put(this, :steeringInsideGeographicMapCellPosition, nil)
    JR.put(this, :sensorGeographicMapCellPositionList, nil)
    JR.put(this, :CAPITAL_EVENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.put(this, :layerPartialCellPositionsUtil, LayerPartialCellPositionsUtil.jm_getInstance())
        JR.put(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.put(this, :angleFactory, AngleFactory.jm_getInstance())
        JR.put(this, :cellPositionFactory, CellPositionFactory.jm_getInstance())
        
        
        JR.put(this, :accelerationBasicDecimal, BasicDecimal.jnew(1600))
        JR.put(this, :decelerationBasicDecimal, BasicDecimal.jnew(-1000))
        
        
        
        
        
        
        JR.put(this, :resourceAnimation, JR.call(NullIndexedAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        
        JR.put(this, :pathAnimation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.put(this, :captionAnimationHelper, CaptionAnimationHelper.jnew(JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(LayerCaptionResources.jm_getInstance(), :RESOURCE)]), :jm_getInstance, [0]), -23, -25, 6, 0))
        
        
        JR.put(this, :resourceLoad, 0)
        
        JR.put(this, :rtsLogHelper, RTSLayerLogHelper.jm_getInstance())
        
        JR.put(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :NOT_ANGLE))
        JR.put(this, :steeringInsideGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :sensorGeographicMapCellPositionList, BasicArrayListD.jnew())
        JR.put(this, :CAPITAL_EVENT, CapitalEvent.jnew(this))
    nil
  end


  def jnew(p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_vehicleProperties, p_healthInterface, p_maxResourceLoad, p_moveSoundInterface, p_waypointLayerInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_decalAnimationInterfaceFactoryInterface, p_resourceAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_direction, p_x, p_y, p_z, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_vehicleProperties, p_healthInterface, p_maxResourceLoad, p_moveSoundInterface, p_waypointLayerInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_decalAnimationInterfaceFactoryInterface, p_resourceAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_direction, p_x, p_y, p_z, p_viewPosition)
    this
  end

  def jinit(this, p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_vehicleProperties, p_healthInterface, p_maxResourceLoad, p_moveSoundInterface, p_waypointLayerInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_decalAnimationInterfaceFactoryInterface, p_resourceAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_direction, p_x, p_y, p_z, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :remoteInfo, p_remoteInfo)
      JR.lset(f, :parentLayer, p_parentLayer)
      JR.lset(f, :advancedRTSProperties, p_advancedRTSProperties)
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :rootName, p_rootName)
      JR.lset(f, :name, p_name)
      JR.lset(f, :vehicleProperties, p_vehicleProperties)
      JR.lset(f, :healthInterface, p_healthInterface)
      JR.lset(f, :maxResourceLoad, p_maxResourceLoad)
      JR.lset(f, :moveSoundInterface, p_moveSoundInterface)
      JR.lset(f, :waypointLayerInterfaceFactoryInterface, p_waypointLayerInterfaceFactoryInterface)
      JR.lset(f, :animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface)
      JR.lset(f, :emptyAnimationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface)
      JR.lset(f, :baseAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface)
      JR.lset(f, :buildAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface)
      JR.lset(f, :verticleBuildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface)
      JR.lset(f, :decalAnimationInterfaceFactoryInterface, p_decalAnimationInterfaceFactoryInterface)
      JR.lset(f, :resourceAnimationInterfaceFactoryInterface, p_resourceAnimationInterfaceFactoryInterface)
      JR.lset(f, :proceduralAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface)
      JR.lset(f, :rectangle, p_rectangle)
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      JR.lset(f, :viewPosition, p_viewPosition)
        AdvancedRTSGameLayer.jinit(this, JR.lget(f, :remoteInfo), JR.lget(f, :parentLayer), JR.lget(f, :advancedRTSProperties), JR.lget(f, :groupInterface), JR.lget(f, :rootName), JR.lget(f, :name), JR.lget(f, :healthInterface), WaypointRTSFormInput.jnew(JR.lget(f, :groupInterface), true), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :emptyAnimationInterfaceFactoryInterface), JR.lget(f, :baseAnimationInterfaceFactoryInterface), JR.lget(f, :buildAnimationInterfaceFactoryInterface), JR.lget(f, :verticleBuildAnimationInterfaceFactoryInterface), JR.lget(f, :proceduralAnimationInterfaceFactoryInterface), JR.lget(f, :rectangle), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :viewPosition))
        UnitLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableUnitBehavior.jnew(true)])
        JR.put(this, :waypointLayerInterfaceFactoryInterface, JR.lget(f, :waypointLayerInterfaceFactoryInterface))
        JR.put(this, :maxResourceLoad, JR.call(JR.lget(f, :maxResourceLoad), :jm_shortValue, []))
        JR.put(this, :moveSoundInterface, JR.lget(f, :moveSoundInterface))
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :DAMAGE_FLOATERS)]) do
            JR.put(this, :damageFloaters, PtsDamageFloaters.jnew(this))
            JR.put(this, :damageFloatersPaintableInterface, JR.get(this, :damageFloaters))
        else
            JR.put(this, :damageFloatersPaintableInterface, NullPaintable.jm_getInstance())
            JR.put(this, :damageFloaters, DamageFloaters.jnew())
        end
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :HEALTH_BARS)]) do
            JR.put(this, :healthBar, HealthBar.jnew(this, JR.call(this, :jm_getHealthInterface, []), HealthBarTwodAnimation.jnew(this, JR.get(BasicHudFactory.jm_getInstance(), :BOTTOMLEFT)), -1))
        else
            JR.put(this, :healthBar, NullPaintable.jm_getInstance())
        end
        JR.put(this, :decalAnimation, JR.call(JR.lget(f, :decalAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :initResourceAnimation, JR.call(JR.lget(f, :resourceAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.call(JR.get(this, :initResourceAnimation), :jm_setFrameByDirection, [JR.lget(f, :direction)])
        JR.call(JR.get(this, :decalAnimation), :jm_setFrameByDirection, [JR.lget(f, :direction)])
        JR.put(this, :rotationAnimationInterfaceP, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_setFrameByDirection, [JR.lget(f, :direction)])
        JR.call(this, :jm_setMaxLevel, [12])
        JR.put(this, :vehicleProperties, JR.lget(f, :vehicleProperties))
        JR.put(this, :trackingEvent, TrackingEvent.jnew(this))
        JR.put(this, :initPathAnimation, PathAnimation.jnew(this, LinePathRelativeAnimation.jm_getInstance()))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(AdvancedRTSGameLayer, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
        JR.call(JR.get(this, :initPathAnimation), :jm_setAllBinaryGameLayerManager, [JR.lget(f, :allBinaryGameLayerManager)])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.lset(f, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.call(JR.lget(f, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.call(this, :jm_getGroupInterface, [])])
        JR.call(JR.lget(f, :hashtable), :jm_put, [Layer.jstatic_ID(), this])
        JR.call(JR.lget(f, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), JR.get(this, :allBinaryGameLayerManagerP)])
        JR.call(this, :jm_setWaypointBehavior, [UnitWaypointBehavior2.jnew(this, JR.call(JR.get(this, :waypointLayerInterfaceFactoryInterface), :jm_getNextInstance, [JR.lget(f, :hashtable), JR.get(this, :x), JR.get(this, :y), JR.get(this, :z)]))])
        JR.lset(f, :features, Features.jm_getInstance())
        JR.lset(f, :waypoint, (if J2MEUtil.jm_isHTML(), do: MultipassNoCacheWaypoint.jnew(this, AttackSound.jm_getInstance()), else: NoCacheWaypoint.jnew(this, AttackSound.jm_getInstance())))
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [JR.lget(f, :waypoint)])
        JR.scall(AdvancedRTSGameLayer, :jm_updateWaypointBehavior, [this, JR.lget(f, :geographicMapInterface)])
        JR.call(this, :jm_initRangeHack, [])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.scall(AdvancedRTSGameLayer, :jm_construct, [this, JR.lget(f, :rtsPlayerLayerInterface)])
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.call(WaypointEventHandlerFactory.jm_getInstance(JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)), :jm_addListenerInterface, [JR.call(this, :jm_getUnitWaypointBehavior, [])])
        JR.call(BuildingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setCurrentPathGeographicMapCellPosition, [JR.call(this, :jm_getCurrentGeographicMapCellPosition, [])])
        JR.call(this, :jm_updateSensorGeographicMapCellPositionList, [])
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setLastPathGeographicMapCellPosition, [JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getCurrentPathGeographicMapCellPosition, [])])
    end)
  end


  def jm_updateSensorGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_shouldProcess, []) do
            JR.lset(f, :currentGeographicMapCellPosition, JR.call(this, :jm_getCurrentGeographicMapCellPosition, []))
            JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_clear, [])
            JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_add, [JR.lget(f, :currentGeographicMapCellPosition)])
            JR.lset(f, :sensorRange, JR.int32(JR.get(this, :weaponRange) * UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER()))
            JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
            JR.lset(f, :totalCells, JR.divide((JR.divide(JR.lget(f, :sensorRange), JR.call(JR.lget(f, :tiledLayer), :jm_getCellHeight, []))), 2))
            JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
            JR.lset(f, :column, JR.call(JR.lget(f, :currentGeographicMapCellPosition), :jm_getColumn, []))
            JR.lset(f, :row, JR.call(JR.lget(f, :currentGeographicMapCellPosition), :jm_getRow, []))
            JR.lset(f, :lastColumn, JR.int32(JR.lget(f, :column) + JR.lget(f, :totalCells)))
            JR.lset(f, :lastRow, JR.int32(JR.lget(f, :row) + JR.lget(f, :totalCells)))
            if (JR.lget(f, :lastColumn) > JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, [])) do
                JR.lset(f, :lastColumn, JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, []))
            end
            if (JR.lget(f, :lastRow) > JR.call(JR.lget(f, :tiledLayer), :jm_getRows, [])) do
                JR.lset(f, :lastRow, JR.call(JR.lget(f, :tiledLayer), :jm_getRows, []))
            end
            JR.lset(f, :firstColumn, JR.int32(JR.lget(f, :column) - JR.lget(f, :totalCells)))
            JR.lset(f, :firstRow, JR.int32(JR.lget(f, :row) - JR.lget(f, :totalCells)))
            if (JR.lget(f, :firstColumn) < 0) do
                JR.lset(f, :firstColumn, 0)
            end
            if (JR.lget(f, :firstRow) < 0) do
                JR.lset(f, :firstRow, 0)
            end
            JR.lset(f, :index, JR.int32(JR.lget(f, :lastColumn) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= JR.lget(f, :firstColumn)) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :index2, JR.int32(JR.lget(f, :lastRow) - 1))
                JR.jfor(fn -> (JR.lget(f, :index2) >= JR.lget(f, :firstRow)) end, fn -> JR.lpostinc(f, :index2, -1) end, fn ->
                    JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :index), JR.lget(f, :index2)]))
                    if !JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) do
                        JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
                    end
                end)
            end)
        end
    end)
  end


  def jm_getSensorGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :sensorGeographicMapCellPositionList)})
    end)
  end


  def jm_select(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :pathAnimation, JR.get(this, :initPathAnimation))
        JR.scall(AdvancedRTSGameLayer, :jm_select, [this])
    end)
  end


  def jm_deselect(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :pathAnimation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.scall(AdvancedRTSGameLayer, :jm_deselect, [this])
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selected, p_selected)
        JR.scall(AdvancedRTSGameLayer, :jm_setSelected, [this, JR.lget(f, :selected)])
        if JR.lget(f, :selected) do
            if JR.get(this, :debug) do
                JR.put(this, :rtsLogHelper, RTSLayerSelectedLogHelper.jm_getInstance())
            end
            JR.put(this, :rtsLayer2LogHelper, RTSLayer2SelectedLogHelper.jm_getInstance())
        else
            if JR.get(this, :debug) do
                JR.put(this, :rtsLogHelper, RTSLayerLogHelper.jm_getInstance())
            end
            JR.put(this, :rtsLayer2LogHelper, RTSLayer2LogHelper.jm_getInstance())
        end
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setSelected, [this, a1])


  def jm_setClosestGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathsList, p_pathsList)
        JR.call(JR.get(this, :rtsLogHelper), :jm_setClosestGeographicMapCellHistory, [this, JR.lget(f, :pathsList)])
        JR.lset(f, :closestIndex, -1)
        JR.lset(f, :shortestDistance, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :currentDistance, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :pathsList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(JR.lget(f, :pathsList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_get, [JR.int32(JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_size, []) - 1)]))
            JR.lset(f, :currentDistance, JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistanceAt, [this, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, [])]))
            if (JR.lget(f, :currentDistance) < JR.lget(f, :shortestDistance)) do
                JR.lset(f, :shortestDistance, JR.lget(f, :currentDistance))
                JR.lset(f, :closestIndex, JR.lget(f, :index))
            end
        end)
        if (JR.lget(f, :closestIndex) >= 0) do
            JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(JR.lget(f, :pathsList), :jm_get, [JR.lget(f, :closestIndex)]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_get, [0]))
            JR.call(this, :jm_teleportTo, [JR.lget(f, :geographicMapCellPosition)])
        end
    end)
  end


  def jm_init(this, p_geographicMapCellHistory, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :geographicMapCellPositionBasicArrayList, p_geographicMapCellPositionBasicArrayList)
        JR.call(JR.lget(f, :geographicMapCellHistory), :jm_trackAll, [JR.lget(f, :geographicMapCellPositionBasicArrayList)])
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :trackingEvent, p_trackingEvent)
        try do
            JR.lset(f, :layerInterface, JR.call(JR.lget(f, :trackingEvent), :jm_getLayerInterface, []))
            if (JR.aget(JR.call(JR.lget(f, :layerInterface), :jm_getGroupInterface, []), 0) != JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)) do
                JR.call(JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getPossibleTargetList, []), :jm_add, [JR.lget(f, :layerInterface)])
                JR.call(JR.lget(f, :layerInterface), :jm_onMovementFound, [JR.call(this, :jm_getTrackingEvent, [])])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onMovement", JR.lget(f, :e)])
        end
    end)
  end


  def jm_onMovementFound(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :trackingEvent, p_trackingEvent)
        JR.lset(f, :layerInterface, JR.call(JR.lget(f, :trackingEvent), :jm_getLayerInterface, []))
        if (JR.aget(JR.call(JR.lget(f, :layerInterface), :jm_getGroupInterface, []), 0) != JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)) do
            JR.call(JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getPossibleTargetList, []), :jm_add, [JR.lget(f, :layerInterface)])
        end
    end)
  end


  def jm_initRangeHack(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :basicWeaponPart, JR.aget(JR.call(this, :jm_getPartInterfaceArray, []), 0))
        JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :basicWeaponPart), :jm_getWeaponProperties, []))
        JR.put(this, :weaponRange, JR.call(JR.lget(f, :weaponProperties), :jm_getRange, []))
        JR.put(this, :initRangeAnimation, AdjustedCircleAnimation.jm_createW(JR.get(this, :weaponRange), JR.get(this, :weaponRange), JR.call(this, :jm_getWidth, []), JR.get(JR.get(this, :basicColorFactory), :GREEN)))
        JR.lset(f, :sensorRange, JR.int32(JR.get(this, :weaponRange) * UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER()))
        JR.put(this, :initSensorRangeAnimation, AdjustedCircleAnimation.jm_createW(JR.lget(f, :sensorRange), JR.lget(f, :sensorRange), JR.call(this, :jm_getWidth, []), JR.get(JR.get(this, :basicColorFactory), :RED)))
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_initRange, [JR.get(this, :weaponRange)])
        JR.put(JR.get(this, :fireTimeHelper), :delay, (JR.int32(JR.call(JR.lget(f, :weaponProperties), :jm_getReloadTime, []))))
    end)
  end


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
            if JR.call(this, :jm_isReadyForExplosion, []) do
                JR.lset(f, :currentFrame, JR.call(JR.get(this, :destroyAnimationInterface), :jm_getFrame, []))
                JR.lset(f, :size, (JR.call(JR.get(this, :destroyAnimationInterface), :jm_getSize, []) - 1))
                if (JR.lget(f, :currentFrame) == JR.lget(f, :size)) do
                    if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
                        JR.call(this, :jm_setDestroyed, [true])
                    end
                else
                    JR.call(JR.get(this, :destroyAnimationInterface), :jm_nextFrame, [])
                end
            else
                JR.call(this, :jm_setAnimationInterface, [JR.get(this, :destroyAnimationInterface)])
                JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ExplosionBasicSound.jm_getInstance()])
                JR.call(JR.get(this, :shakeListener), :jm_onSmallShakeEvent, [])
                JR.call(JR.get(this, :vibration), :jm_vibrate, [JR.get(this, :duration), 0, 0])
                JR.call(this, :jm_setReadyForExplosion, [true])
            end
        else
            JR.scall(AdvancedRTSGameLayer, :jm_processBuiltTick, [this, JR.lget(f, :allBinaryLayerManager)])
        end
        JR.call(JR.get(this, :captionAnimationHelper), :jm_tick, [])
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_processTick, [JR.lget(f, :allBinaryLayerManager)])
    end)
  end


  def jm_teleportTo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
        JR.call(this, :jm_setPosition, [(JR.call(JR.lget(f, :point), :jm_getX, []) - JR.call(this, :jm_getHalfWidth, [])), (JR.call(JR.lget(f, :point), :jm_getY, []) - JR.call(this, :jm_getHalfHeight, [])), JR.get(this, :z)])
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.add(JR.get(this, :x), JR.call(this, :jm_getHalfWidth, [])), JR.add(JR.get(this, :y), JR.call(this, :jm_getHalfHeight, []))]))
        JR.lset(f, :raceTrackGeographicMap, JR.lget(f, :geographicMapInterface))
        if !JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_isValid, [JR.lget(f, :geographicMapCellPosition)]) do
            throw({:jexception, JR.exception("Exception", "Position is not really on the map: " <> JR.str(JR.lget(f, :geographicMapCellPosition)))})
        end
        throw({:jreturn, JR.lget(f, :geographicMapCellPosition)})
    end)
  end


  def jm_fire(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
      JR.lset(f, :gameKeyEvent, p_gameKeyEvent)
        if JR.call(JR.get(this, :fireTimeHelper), :jm_isTimeTNT, []) do
            JR.call(this, :jm_fireAll, [JR.lget(f, :layerManager)])
        else
            JR.call(this, :jm_reload, [])
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :initResourceAnimation), :jm_previousRotation, [])
        JR.call(JR.get(this, :decalAnimation), :jm_previousRotation, [])
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_previousRotation, [])
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :initResourceAnimation), :jm_nextRotation, [])
        JR.call(JR.get(this, :decalAnimation), :jm_nextRotation, [])
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_nextRotation, [])
    end)
  end


  def jm_down(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :velocityProperties, JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []))
        if !JR.call(JR.lget(f, :velocityProperties), :jm_isOverXYMaxForwardVelocity, []) do
            JR.call(this, :jm_accelerate, [JR.get(this, :decelerationBasicDecimal)])
        end
    end)
  end


  def jm_up(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :velocityProperties, JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []))
        if !JR.call(JR.lget(f, :velocityProperties), :jm_isOverXYMaxForwardVelocity, []) do
            JR.call(this, :jm_accelerate, [JR.get(this, :accelerationBasicDecimal)])
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_RIGHT(), SpecialRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_LEFT(), SpecialLeftGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM0(), SpecialFireGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM0()))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_DOWN(), SpecialDownGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_UP(), SpecialUpGameInputProcessor.jnew(this))
        JR.scall(AdvancedRTSGameLayer, :jm_initInputProcessors, [this])
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        JR.lset(f, :list, JR.call(this, :jm_getGameKeyEventList, []))
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :anyType, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :key, GameKeyEventUtil.jm_getKey(JR.lget(f, :anyType)))
            JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [JR.lget(f, :layerManager), GameKeyEvent.jstatic_NONE()])
        end)
        JR.call(JR.lget(f, :list), :jm_clear, [])
        JR.call(this, :jm_groundFriction, [])
        JR.call(this, :jm_move, [])
    end)
  end


  def jm_accelerate(this, p_accelerate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :accelerate, p_accelerate)
        JR.call(JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), :jm_addVelocityi, [JR.call(JR.lget(f, :accelerate), :jm_getUnscaled, []), JR.int32(JR.call(JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, []), :jm_getAngle, [])), 90])
    end)
  end


  def jm_fireAll(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        JR.lset(f, :angleInfo, JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, []))
        JR.lset(f, :angle, JR.int32((JR.add(JR.call(JR.lget(f, :angleInfo), :jm_getAngle, []), JR.get(this, :slightAngle)))))
        JR.call(JR.get(this, :hashtable), :jm_put, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [1]), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.int32(JR.call(JR.call(AngleFactory.jm_getInstance(), :jm_getAt, [JR.lget(f, :angle)]), :jm_getValue, []))])])
        JR.lset(f, :salvoInterface, JR.aget(JR.call(this, :jm_getPartInterfaceArray, []), 0))
        JR.call(JR.lget(f, :salvoInterface), :jm_process, [JR.lget(f, :layerManager), JR.int16(JR.lget(f, :angle)), JR.int16(90)])
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(this, :jm_getLevel, []) > 1) do
            JR.scall(AdvancedRTSGameLayer, :jm_downgrade, [this])
        end
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(AdvancedRTSGameLayer, :jm_upgrade, [this])
        JR.call(this, :jm_initRangeHack, [])
    end)
  end


  def jm_groundFriction(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :vehicleFrictionProperties, JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []))
        JR.call(JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []), :jm_friction, [JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), JR.call(JR.lget(f, :vehicleFrictionProperties), :jm_getTireFrictionNominator, [])])
    end)
  end


  def jm_trackTo(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :reason, p_reason)
        JR.lset(f, :waypointBehaviorBase, JR.get(this, :waypointBehaviorBase))
        JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getNextUnvisitedPathGeographicMapCellPosition, []))
        JR.lset(f, :point, JR.call(JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition), :jm_getMidPoint, []))
        JR.lset(f, :dx, ((JR.add(JR.call(this, :jm_getXP, []), JR.call(this, :jm_getHalfWidth, []))) - JR.call(JR.lget(f, :point), :jm_getX, [])))
        JR.lset(f, :dy, ((JR.add(JR.call(this, :jm_getYP, []), JR.call(this, :jm_getHalfHeight, []))) - JR.call(JR.lget(f, :point), :jm_getY, [])))
        JR.call(JR.get(this, :rtsLogHelper), :jm_trackTo, [this, JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition), JR.lget(f, :dx), JR.lget(f, :dy), JR.lget(f, :reason)])
        JR.call(this, :jm_trackToDXY, [JR.lget(f, :dx), JR.lget(f, :dy)])
    end)
  end

  def jm_trackTo(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_trackTo, [this, a1])


  def jm_trackToDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :angleOfTarget, 0)
        JR.call(this, :jm_trackToDXYTargetAngle, [JR.lget(f, :dx), JR.lget(f, :dy), JR.lget(f, :angleOfTarget)])
    end)
  end

  def jm_trackToDXY(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_trackToDXY, [this, a1, a2])


  def jm_turnTo(this, p_dx, p_dy, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :targetAngle, p_targetAngle)
        JR.lset(f, :waypointBehaviorBase, JR.get(this, :waypointBehaviorBase))
        JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getNextUnvisitedPathGeographicMapCellPosition, []))
        JR.lset(f, :evading, false)
        if (JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getSensorAction, []) == JR.get(SensorActionFactory.jm_getInstance(), :EVADE)) do
            JR.call(JR.get(this, :rtsLogHelper), :jm_evade, [this])
            JR.lset(f, :evading, true)
            JR.lset(f, :targetAngle, JR.int32(JR.lget(f, :targetAngle) + 180))
        end
        JR.lset(f, :angleInfo, JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, []))
        JR.lset(f, :angle, JR.call(FrameUtil.jm_getInstance(), :jm_adjustAngleToFrameAngle, [(JR.call(JR.lget(f, :angleInfo), :jm_getAngle, []) - 270)]))
        JR.call(JR.get(this, :rtsLogHelper), :jm_turnTo, [this, JR.lget(f, :dx), JR.lget(f, :dy), JR.lget(f, :angleInfo), JR.lget(f, :angle), JR.get(this, :movementAngle), JR.lget(f, :evading), JR.lget(f, :targetAngle)])
        JR.lset(f, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        if ((JR.lget(f, :dx) == 0) && (JR.lget(f, :dy) == 0)) do
            JR.call(JR.get(this, :rtsLogHelper), :jm_doneMoving, [this])
            throw({:jreturn, true})
        else
            if ((JR.int32(JR.call(JR.get(this, :movementAngle), :jm_getValue, []))) == JR.lget(f, :angle)) do
            if ((JR.lget(f, :dx) > 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :LEFT))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingLeft, [this])
                throw({:jreturn, false})
            end
            if ((JR.lget(f, :dx) < 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :RIGHT))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingRight, [this])
                throw({:jreturn, false})
            end
            if ((JR.lget(f, :dy) > 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :UP))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingUp, [this])
                throw({:jreturn, false})
            end
            if ((JR.lget(f, :dy) < 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :DOWN))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingDown, [this])
                throw({:jreturn, false})
            end
            JR.call(JR.get(this, :rtsLogHelper), :jm_currentMoveEnded, [this])
            if ((JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :LEFT)) || (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :RIGHT))) do
                JR.call(this, :jm_handleDeltalY, [JR.lget(f, :dx), JR.lget(f, :dy)])
            else
                if ((JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :UP)) || (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :DOWN))) do
                JR.call(this, :jm_handleDeltalX, [JR.lget(f, :dx), JR.lget(f, :dy)])
            end
            end
            throw({:jreturn, true})
        else
            if (JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
                if (JR.get(this, :steeringInsideGeographicMapCellPosition) != JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition)) do
                    if ((abs(JR.lget(f, :dx)) > abs(JR.lget(f, :dy))) && (JR.lget(f, :dy) != 0)) do
                        JR.call(this, :jm_handleDeltalY, [JR.lget(f, :dx), JR.lget(f, :dy)])
                    else
                        if (JR.lget(f, :dx) != 0) do
                        JR.call(this, :jm_handleDeltalX, [JR.lget(f, :dx), JR.lget(f, :dy)])
                    else
                        JR.call(this, :jm_handleDeltalY, [JR.lget(f, :dx), JR.lget(f, :dy)])
                    end
                    end
                end
                JR.lset(f, :deltaAngle2, (JR.call(JR.get(this, :movementAngle), :jm_getValue, []) - JR.lget(f, :angle)))
                if (JR.lget(f, :deltaAngle2) > 0) do
                    JR.call(JR.get(this, :rtsLogHelper), :jm_rotateRight, [this])
                    JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_RIGHT()])])
                else
                    JR.call(JR.get(this, :rtsLogHelper), :jm_rotateLeft, [this])
                    JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_LEFT()])])
                end
                throw({:jreturn, true})
            else
                JR.call(JR.get(this, :rtsLogHelper), :jm_noRotation, [this])
            end
            throw({:jreturn, false})
        end
        end
    end)
  end

  def jm_turnTo(this, a1, a2, a3), do: JR.scall(AdvancedRTSGameLayer, :jm_turnTo, [this, a1, a2, a3])


  def jm_handleDeltalX(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :waypointBehaviorBase, JR.get(this, :waypointBehaviorBase))
        JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getNextUnvisitedPathGeographicMapCellPosition, []))
        if (JR.lget(f, :dx) > 0) do
            JR.put(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :LEFT))
            JR.put(this, :steeringInsideGeographicMapCellPosition, JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition))
        else
            JR.put(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :RIGHT))
            JR.put(this, :steeringInsideGeographicMapCellPosition, JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition))
        end
        JR.call(JR.get(this, :rtsLogHelper), :jm_handle, [this, JR.get(this, :movementAngle)])
    end)
  end

  def jm_handleDeltalX(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_handleDeltalX, [this, a1, a2])


  def jm_handleDeltalY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :waypointBehaviorBase, JR.get(this, :waypointBehaviorBase))
        JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getNextUnvisitedPathGeographicMapCellPosition, []))
        if (JR.lget(f, :dy) > 0) do
            JR.put(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :UP))
            JR.put(this, :steeringInsideGeographicMapCellPosition, JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition))
        else
            JR.put(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :DOWN))
            JR.put(this, :steeringInsideGeographicMapCellPosition, JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition))
        end
        JR.call(JR.get(this, :rtsLogHelper), :jm_handle, [this, JR.get(this, :movementAngle)])
    end)
  end

  def jm_handleDeltalY(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_handleDeltalY, [this, a1, a2])


  def jm_trackToDXYTargetAngle(this, p_dx, p_dy, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :targetAngle, p_targetAngle)
        JR.lset(f, :list, JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getSteeringVisitorList, []))
        if (JR.call(JR.lget(f, :list), :jm_size, []) > 0) do
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :steeringVisitor, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :anyType, JR.call(JR.lget(f, :steeringVisitor), :jm_visit, [this]))
                if (JR.lget(f, :anyType) == nil) do
                    JR.call(JR.lget(f, :list), :jm_removeAt, [JR.lget(f, :index)])
                end
            end)
            JR.call(this, :jm_fireOrMove, [])
        else
            if !JR.call(this, :jm_turnTo, [JR.lget(f, :dx), JR.lget(f, :dy), JR.lget(f, :targetAngle)]) do
            JR.call(this, :jm_fireOrMove, [])
        end
        end
    end)
  end

  def jm_trackToDXYTargetAngle(this, a1, a2, a3), do: JR.scall(AdvancedRTSGameLayer, :jm_trackToDXYTargetAngle, [this, a1, a2, a3])


  def jm_fireOrMove(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        if JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_needToMove, []) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_steeringUp, [this])
            if (JR.get(this, :showMoreCaptionStates) && !JR.call(JR.get(this, :captionAnimationHelper), :jm_isShowing, [])) do
                JR.call(JR.get(this, :captionAnimationHelper), :jm_update, [UnitLayer.jstatic_MOVE(), JR.get(JR.get(this, :basicColorFactory), :GREEN)])
            end
            JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_UP()])])
        else
            JR.call(JR.get(this, :captionAnimationHelper), :jm_update, [JR.get(CommonPhoneStrings.jm_getInstance(), :FIRE), JR.get(JR.get(this, :basicColorFactory), :RED)])
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_steeringFireOrStop, [this])
            JR.call(this, :jm_allStop, [])
            JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_KEY_NUM0()])])
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.call(this, :jm_getTrackingEvent, [])])
        end
    end)
  end


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :velocityProperties, JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []))
            JR.lset(f, :velocityXScaled, JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityXBasicDecimalP, []), :jm_getScaled, []))
            JR.lset(f, :velocityYScaled, JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_getScaled, []))
            JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_move, [])
            if ((JR.lget(f, :velocityXScaled) != 0) || (JR.lget(f, :velocityYScaled) != 0)) do
                JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setMoving, [true])
                JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
                JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
                JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [JR.lget(f, :geographicMapInterface), this, JR.int32(JR.lget(f, :velocityXScaled)), JR.int32(JR.lget(f, :velocityYScaled)), UnitLayer.jm_getPartialpositionlist()])
                JR.lset(f, :cellPosition, JR.call(DropCellPositionHistory.jm_getInstance(), :jm_getCellPositionWithDrop, [UnitLayer.jm_getPartialpositionlist()]))
                if (JR.lget(f, :cellPosition) == JR.get(JR.get(this, :cellPositionFactory), :NONE)) do
                    JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
                    JR.lset(f, :tiledLayerUtil, TiledLayerUtil.jm_getInstance())
                    JR.lset(f, :x, JR.add(JR.get(this, :x), JR.int32(JR.lget(f, :velocityXScaled))))
                    JR.lset(f, :y, JR.add(JR.get(this, :y), JR.int32(JR.lget(f, :velocityYScaled))))
                    JR.lset(f, :x, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapX, [JR.lget(f, :tiledLayer), JR.lget(f, :x), JR.call(this, :jm_getWidth, [])]))
                    JR.lset(f, :y, JR.call(JR.lget(f, :tiledLayerUtil), :jm_keepOnMapY, [JR.lget(f, :tiledLayer), JR.lget(f, :y), JR.call(this, :jm_getHeight, [])]))
                    JR.call(this, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.get(this, :z)])
                else
                    JR.lset(f, :allbinaryLayer, JR.call(DropCellPositionHistory.jm_getInstance(), :jm_getLayerInterface, [JR.lget(f, :cellPosition)]))
                    JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setMovingFromStopped, [false])
                    JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_addBuildingChase, [JR.lget(f, :allbinaryLayer), JR.lget(f, :cellPosition)])
                end
            end
            if JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_isMoving, []) do
                JR.call(TrackingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.call(this, :jm_getTrackingEvent, [])])
            else
                JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setMovingFromStopped, [false])
            end
            if (JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_isMovingFromStopped, []) && JR.call(this, :jm_isVisible, [])) do
                JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [JR.get(this, :moveSoundInterface)])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "move", JR.lget(f, :e)])
        end
    end)
  end


  def jm_allStop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :velocityProperties, JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []))
        JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
        JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [0])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        if JR.call(this, :jm_isVisible, []) do
            JR.scall(AdvancedRTSGameLayer, :jm_paint, [this, JR.lget(f, :graphics)])
            JR.lset(f, :viewPosition, JR.call(this, :jm_getViewPosition, []))
            JR.lset(f, :viewX, JR.call(JR.lget(f, :viewPosition), :jm_getX, []))
            JR.lset(f, :viewY, JR.call(JR.lget(f, :viewPosition), :jm_getY, []))
            JR.call(JR.get(this, :decalAnimation), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
            JR.call(JR.get(this, :rangeAnimation), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
            JR.call(JR.get(this, :sensorRangeAnimation), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
            JR.call(JR.get(this, :damageFloatersPaintableInterface), :jm_paint, [JR.lget(f, :graphics)])
            JR.call(JR.get(this, :healthBar), :jm_paint, [JR.lget(f, :graphics)])
            JR.call(JR.get(this, :captionAnimationHelper), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
            JR.call(JR.get(this, :pathAnimation), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
            JR.call(JR.get(this, :resourceAnimation), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
        end
    end)
  end


  def jm_onBuildingEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        JR.lset(f, :buildingLayer, JR.call(JR.lget(f, :event), :jm_getRtsLayer, []))
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_moveAwayFromBuilding, [JR.lget(f, :buildingLayer)])
    end)
  end


  def jm_getVehicleProperties(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :vehicleProperties)})
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damage, p_damage)
      JR.lset(f, :damageType, p_damageType)
        JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, JR.lget(f, :damage), JR.lget(f, :damageType)])
        JR.call(JR.get(this, :damageFloaters), :jm_add, [JR.lget(f, :damage)])
        if (JR.lget(f, :damage) > 0) do
            JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_damage, [JR.lget(f, :damage)])
        end
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damageType, p_damageType)
        throw({:jreturn, 0})
    end)
  end

  def jm_getDamage(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_getDamage, [this, a1])


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setDestroyed"])
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, JR.lget(f, :destroyed)])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(WaypointEventHandlerFactory.jm_getInstance(JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)), :jm_removeListener, [JR.call(this, :jm_getUnitWaypointBehavior, [])])
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            JR.call(BuildingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
                JR.lset(f, :damage, JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, []))
                if (JR.lget(f, :damage) > 10) do
                    JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ExplosionBasicSound.jm_getInstance()])
                    if (JR.lget(f, :damage) < 100) do
                        JR.call(JR.get(this, :shakeListener), :jm_onSmallShakeEvent, [])
                        JR.call(JR.get(this, :vibration), :jm_vibrate, [JR.get(this, :duration), 0, 0])
                    else
                        if (JR.lget(f, :damage) < 1000) do
                        JR.call(JR.get(this, :shakeListener), :jm_onMediumShakeEvent, [])
                        JR.call(JR.get(this, :vibration), :jm_vibrate, [(JR.get(this, :duration) * 2), 0, 0])
                    else
                        if (JR.lget(f, :damage) < 3000) do
                        JR.call(JR.get(this, :shakeListener), :jm_onLargeShakeEvent, [])
                        JR.call(JR.get(this, :vibration), :jm_vibrate, [(JR.get(this, :duration) * 4), 0, 0])
                    end
                    end
                    end
                end
            end
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getLoad(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :resourceLoad)})
    end)
  end


  def jm_clearResourceAnimation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :resourceAnimation, JR.call(NullIndexedAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
    end)
  end


  def jm_setLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resource, p_resource)
        if (JR.lget(f, :resource) > 0) do
            JR.put(this, :resourceAnimation, JR.get(this, :initResourceAnimation))
        else
            JR.call(this, :jm_clearResourceAnimation, [])
        end
        JR.put(this, :resourceLoad, JR.lget(f, :resource))
    end)
  end

  def jm_setLoad(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setLoad, [this, a1])


  def jm_addLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resource, p_resource)
        JR.put(this, :resourceLoad, JR.int32(JR.get(this, :resourceLoad) + JR.lget(f, :resource)))
    end)
  end

  def jm_addLoad(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_addLoad, [this, a1])


  def jm_handleCost(this, p_ownerLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
        if (JR.call(this, :jm_getLoad, []) > 0) do
            JR.call(JR.get(this, :CAPITAL_EVENT), :jm_setValue, [JR.call(this, :jm_getLoad, [])])
            JR.call(CapitalEventHandlerFactory.jm_getInstance(JR.aget(JR.call(JR.lget(f, :ownerLayer), :jm_getGroupInterface, []), 0)), :jm_fireEvent, [JR.get(this, :CAPITAL_EVENT)])
            JR.call(this, :jm_setLoad, [0])
        end
    end)
  end


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rtsLayerHudPaintable, RTSLayerHudPaintable.jm_getInstance())
        JR.call(JR.lget(f, :rtsLayerHudPaintable), :jm_setBasicColorP, [JR.call(JR.get(this, :allBinaryGameLayerManagerP), :jm_getForegroundBasicColor, [])])
        JR.call(JR.lget(f, :rtsLayerHudPaintable), :jm_setRtsLayer, [this])
        throw({:jreturn, JR.lget(f, :rtsLayerHudPaintable)})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rtsLayerHudPaintable, RTSLayerHudPaintable.jm_getInstance())
        throw({:jreturn, JR.lget(f, :rtsLayerHudPaintable)})
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 1})
    end)
  end


  def jm_getStaticType() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, 1})
    end)
  end


  def jm_getUnitWaypointBehavior(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(this, :jm_getWaypointBehavior, [])})
    end)
  end


  def jm_getTrackingEvent(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :trackingEvent)})
    end)
  end


  def jm_getCaptionAnimationHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :captionAnimationHelper)})
    end)
  end


  def jm_isSelfUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getMaxResourceLoad(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :maxResourceLoad)})
    end)
  end


  def jm_getPartialpositionlist() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, UnitLayer.jstatic_partialPositionList()})
    end)
  end
end


