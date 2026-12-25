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

  def jrc(), do: 1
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

def jstatic_partialPositionList(), do: JR.static_get(__MODULE__, :partialPositionList, fn -> nil end)
  def jstatic_set_partialPositionList(value), do: JR.static_put(__MODULE__, :partialPositionList, value)
def jstatic_SENSOR_RANGE_MULTIPLIER(), do: 6
  def jstatic_set_SENSOR_RANGE_MULTIPLIER(value), do: JR.static_put(__MODULE__, :SENSOR_RANGE_MULTIPLIER, value)
def jstatic_MOVE(), do: "Moving"
  def jstatic_set_MOVE(value), do: JR.static_put(__MODULE__, :MOVE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :partialPositionList, fn -> jstatic_set_partialPositionList(BasicArrayListS.jnew(4)) end)
    end)
    nil
  end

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
        JR.rput(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.rput(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.rput(this, :layerPartialCellPositionsUtil, LayerPartialCellPositionsUtil.jm_getInstance())
        JR.rput(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.rput(this, :angleFactory, AngleFactory.jm_getInstance())
        JR.rput(this, :cellPositionFactory, CellPositionFactory.jm_getInstance())
        
        
        JR.rput(this, :accelerationBasicDecimal, BasicDecimal.jnew(1600))
        JR.rput(this, :decelerationBasicDecimal, BasicDecimal.jnew(-1000))
        
        
        
        
        
        
        JR.rput(this, :resourceAnimation, JR.call(NullIndexedAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        
        JR.rput(this, :pathAnimation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.rput(this, :captionAnimationHelper, CaptionAnimationHelper.jnew(JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(LayerCaptionResources.jm_getInstance(), :RESOURCE)]), :jm_getInstance, [0]), -23, -25, 6, 0))
        
        
        JR.put(this, :resourceLoad, 0)
        
        JR.rput(this, :rtsLogHelper, RTSLayerLogHelper.jm_getInstance())
        
        JR.rput(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :NOT_ANGLE))
        JR.rput(this, :steeringInsideGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :sensorGeographicMapCellPositionList, BasicArrayListD.jnew())
        JR.rput(this, :CAPITAL_EVENT, CapitalEvent.jnew(this))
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
        AdvancedRTSGameLayer.jinit(this, p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, WaypointRTSFormInput.jnew(p_groupInterface, true), p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition)
        UnitLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableUnitBehavior.jnew(true)])
        JR.rput(this, :waypointLayerInterfaceFactoryInterface, p_waypointLayerInterfaceFactoryInterface)
        JR.put(this, :maxResourceLoad, JR.call(p_maxResourceLoad, :jm_shortValue, []))
        JR.rput(this, :moveSoundInterface, p_moveSoundInterface)
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :DAMAGE_FLOATERS)]) do
            JR.rput(this, :damageFloaters, PtsDamageFloaters.jnew(this))
            JR.rput(this, :damageFloatersPaintableInterface, JR.get(this, :damageFloaters))
        else
            JR.rput(this, :damageFloatersPaintableInterface, NullPaintable.jm_getInstance())
            JR.rput(this, :damageFloaters, DamageFloaters.jnew())
        end
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :HEALTH_BARS)]) do
            JR.rput(this, :healthBar, HealthBar.jnew(this, JR.call(this, :jm_getHealthInterface, []), HealthBarTwodAnimation.jnew(this, JR.get(BasicHudFactory.jm_getInstance(), :BOTTOMLEFT)), -1))
        else
            JR.rput(this, :healthBar, NullPaintable.jm_getInstance())
        end
        JR.rput(this, :decalAnimation, JR.call(p_decalAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :initResourceAnimation, JR.call(p_resourceAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.call(JR.get(this, :initResourceAnimation), :jm_setFrameByDirection, [p_direction])
        JR.call(JR.get(this, :decalAnimation), :jm_setFrameByDirection, [p_direction])
        JR.rput(this, :rotationAnimationInterfaceP, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_setFrameByDirection, [p_direction])
        JR.call(this, :jm_setMaxLevel, [12])
        JR.rput(this, :vehicleProperties, p_vehicleProperties)
        JR.rput(this, :trackingEvent, TrackingEvent.jnew(this))
        JR.rput(this, :initPathAnimation, PathAnimation.jnew(this, LinePathRelativeAnimation.jm_getInstance()))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        JR.call(JR.get(this, :initPathAnimation), :jm_setAllBinaryGameLayerManager, [p_allBinaryGameLayerManager])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.call(this, :jm_getGroupInterface, [])])
        JR.call(l_hashtable, :jm_put, [Layer.jstatic_ID(), this])
        JR.call(l_hashtable, :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), JR.get(this, :allBinaryGameLayerManagerP)])
        JR.call(this, :jm_setWaypointBehavior, [UnitWaypointBehavior2.jnew(this, JR.call(JR.get(this, :waypointLayerInterfaceFactoryInterface), :jm_getNextInstance, [l_hashtable, JR.get(this, :x), JR.get(this, :y), JR.get(this, :z)]))])
        l_features = Features.jm_getInstance()
        l_waypoint = (if J2MEUtil.jm_isHTML(), do: MultipassNoCacheWaypoint.jnew(this, AttackSound.jm_getInstance()), else: NoCacheWaypoint.jnew(this, AttackSound.jm_getInstance()))
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [l_waypoint])
        JR.scall(AdvancedRTSGameLayer, :jm_updateWaypointBehavior, [this, p_geographicMapInterface])
        JR.call(this, :jm_initRangeHack, [])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_construct, [this, p_rtsPlayerLayerInterface])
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
            l_currentGeographicMapCellPosition = JR.call(this, :jm_getCurrentGeographicMapCellPosition, [])
            JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_clear, [])
            JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_add, [l_currentGeographicMapCellPosition])
            l_sensorRange = JR.int32(JR.get(this, :weaponRange) * UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER())
            l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            l_tiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
            l_totalCells = div((JR.idiv(l_sensorRange, JR.call(l_tiledLayer, :jm_getCellHeight, []))), 2)
            l_geographicMapCellPositionFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
            l_column = JR.call(l_currentGeographicMapCellPosition, :jm_getColumn, [])
            l_row = JR.call(l_currentGeographicMapCellPosition, :jm_getRow, [])
            JR.lset(f, :lastColumn, JR.int32(l_column + l_totalCells))
            JR.lset(f, :lastRow, JR.int32(l_row + l_totalCells))
            if (JR.lget(f, :lastColumn) > JR.call(l_tiledLayer, :jm_getColumns, [])) do
                JR.lset(f, :lastColumn, JR.call(l_tiledLayer, :jm_getColumns, []))
            end
            if (JR.lget(f, :lastRow) > JR.call(l_tiledLayer, :jm_getRows, [])) do
                JR.lset(f, :lastRow, JR.call(l_tiledLayer, :jm_getRows, []))
            end
            JR.lset(f, :firstColumn, JR.int32(l_column - l_totalCells))
            JR.lset(f, :firstRow, JR.int32(l_row - l_totalCells))
            if (JR.lget(f, :firstColumn) < 0) do
                JR.lset(f, :firstColumn, 0)
            end
            if (JR.lget(f, :firstRow) < 0) do
                JR.lset(f, :firstRow, 0)
            end
            (jloop_n100138 = fn jloop_n100138, l_index ->
              if (l_index >= JR.lget(f, :firstColumn)) do
                (jloop_n100146 = fn jloop_n100146, l_index2 ->
                  if (l_index2 >= JR.lget(f, :firstRow)) do
                    l_geographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [l_index, l_index2])
                    if !JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_contains, [l_geographicMapCellPosition]) do
                        JR.call(JR.get(this, :sensorGeographicMapCellPositionList), :jm_add, [l_geographicMapCellPosition])
                    end
                    jloop_n100146.(jloop_n100146, JR.int32(l_index2 - 1))
                  end
                end
                jloop_n100146.(jloop_n100146, JR.int32(JR.lget(f, :lastRow) - 1)))
                jloop_n100138.(jloop_n100138, JR.int32(l_index - 1))
              end
            end
            jloop_n100138.(jloop_n100138, JR.int32(JR.lget(f, :lastColumn) - 1)))
        end
    end)
  end


  def jm_getSensorGeographicMapCellPositionList(this) do
    _ = this
    JR.get(this, :sensorGeographicMapCellPositionList)
  end


  def jm_select(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pathAnimation, JR.get(this, :initPathAnimation))
        JR.scall(AdvancedRTSGameLayer, :jm_select, [this])
    end)
  end


  def jm_deselect(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pathAnimation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.scall(AdvancedRTSGameLayer, :jm_deselect, [this])
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_setSelected, [this, p_selected])
        if p_selected do
            if JR.get(this, :debug) do
                JR.rput(this, :rtsLogHelper, RTSLayerSelectedLogHelper.jm_getInstance())
            end
            JR.rput(this, :rtsLayer2LogHelper, RTSLayer2SelectedLogHelper.jm_getInstance())
        else
            if JR.get(this, :debug) do
                JR.rput(this, :rtsLogHelper, RTSLayerLogHelper.jm_getInstance())
            end
            JR.rput(this, :rtsLayer2LogHelper, RTSLayer2LogHelper.jm_getInstance())
        end
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setSelected, [this, a1])


  def jm_setClosestGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :rtsLogHelper), :jm_setClosestGeographicMapCellHistory, [this, p_pathsList])
        JR.lset(f, :closestIndex, -1)
        JR.lset(f, :shortestDistance, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :currentDistance, J.Integer.jstatic_MAX_VALUE())
        (jloop_n101172 = fn jloop_n101172, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(p_pathsList, :jm_get, [l_index]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_get, [JR.int32(JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_size, []) - 1)]))
            JR.lset(f, :currentDistance, JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistanceAt, [this, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, [])]))
            if (JR.lget(f, :currentDistance) < JR.lget(f, :shortestDistance)) do
                JR.lset(f, :shortestDistance, JR.lget(f, :currentDistance))
                JR.lset(f, :closestIndex, l_index)
            end
            jloop_n101172.(jloop_n101172, JR.int32(l_index - 1))
          end
        end
        jloop_n101172.(jloop_n101172, JR.int32(JR.call(p_pathsList, :jm_size, []) - 1)))
        if (JR.lget(f, :closestIndex) >= 0) do
            JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(p_pathsList, :jm_get, [JR.lget(f, :closestIndex)]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionBasicArrayList), :jm_get, [0]))
            JR.call(this, :jm_teleportTo, [JR.lget(f, :geographicMapCellPosition)])
        end
    end)
  end


  def jm_init(this, p_geographicMapCellHistory, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_geographicMapCellHistory, :jm_trackAll, [p_geographicMapCellPositionBasicArrayList])
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_layerInterface = JR.call(p_trackingEvent, :jm_getLayerInterface, [])
            if (JR.aget(JR.call(l_layerInterface, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)) do
                JR.call(JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getPossibleTargetList, []), :jm_add, [l_layerInterface])
                JR.call(l_layerInterface, :jm_onMovementFound, [JR.call(this, :jm_getTrackingEvent, [])])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onMovement", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onMovementFound(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerInterface = JR.call(p_trackingEvent, :jm_getLayerInterface, [])
        if (JR.aget(JR.call(l_layerInterface, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)) do
            JR.call(JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getPossibleTargetList, []), :jm_add, [l_layerInterface])
        end
    end)
  end


  def jm_initRangeHack(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicWeaponPart = JR.aget(JR.call(this, :jm_getPartInterfaceArray, []), 0)
        l_weaponProperties = JR.call(l_basicWeaponPart, :jm_getWeaponProperties, [])
        JR.put(this, :weaponRange, JR.call(l_weaponProperties, :jm_getRange, []))
        JR.rput(this, :initRangeAnimation, AdjustedCircleAnimation.jm_createW(JR.get(this, :weaponRange), JR.get(this, :weaponRange), JR.call(this, :jm_getWidth, []), JR.get(JR.get(this, :basicColorFactory), :GREEN)))
        l_sensorRange = JR.int32(JR.get(this, :weaponRange) * UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER())
        JR.rput(this, :initSensorRangeAnimation, AdjustedCircleAnimation.jm_createW(l_sensorRange, l_sensorRange, JR.call(this, :jm_getWidth, []), JR.get(JR.get(this, :basicColorFactory), :RED)))
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_initRange, [JR.get(this, :weaponRange)])
        JR.put(JR.get(this, :fireTimeHelper), :delay, (JR.int32(JR.call(l_weaponProperties, :jm_getReloadTime, []))))
    end)
  end


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
            if JR.call(this, :jm_isReadyForExplosion, []) do
                l_currentFrame = JR.call(JR.get(this, :destroyAnimationInterface), :jm_getFrame, [])
                l_size = JR.int32(JR.call(JR.get(this, :destroyAnimationInterface), :jm_getSize, []) - 1)
                if (l_currentFrame == l_size) do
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
            JR.scall(AdvancedRTSGameLayer, :jm_processBuiltTick, [this, p_allBinaryLayerManager])
        end
        JR.call(JR.get(this, :captionAnimationHelper), :jm_tick, [])
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_processTick, [p_allBinaryLayerManager])
    end)
  end


  def jm_teleportTo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = JR.call(p_geographicMapCellPosition, :jm_getMidPoint, [])
        JR.call(this, :jm_setPosition, [JR.int32(JR.call(l_point, :jm_getX, []) - JR.call(this, :jm_getHalfWidth, [])), JR.int32(JR.call(l_point, :jm_getY, []) - JR.call(this, :jm_getHalfHeight, [])), JR.get(this, :z)])
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_geographicMapCellPosition = JR.call(l_geographicMapInterface, :jm_getCellPositionAtXY, [JR.add(JR.get(this, :x), JR.call(this, :jm_getHalfWidth, [])), JR.add(JR.get(this, :y), JR.call(this, :jm_getHalfHeight, []))])
        l_raceTrackGeographicMap = l_geographicMapInterface
        if !JR.call(l_raceTrackGeographicMap, :jm_isValid, [l_geographicMapCellPosition]) do
            throw({:jexception, JR.exception("Exception", "Position is not really on the map: " <> JR.str(l_geographicMapCellPosition))})
        end
        throw({:jreturn, l_geographicMapCellPosition})
    end)
  end


  def jm_fire(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :fireTimeHelper), :jm_isTimeTNT, []) do
            JR.call(this, :jm_fireAll, [p_layerManager])
        else
            JR.call(this, :jm_reload, [])
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :initResourceAnimation), :jm_previousRotation, [])
        JR.call(JR.get(this, :decalAnimation), :jm_previousRotation, [])
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_previousRotation, [])
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :initResourceAnimation), :jm_nextRotation, [])
        JR.call(JR.get(this, :decalAnimation), :jm_nextRotation, [])
        JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_nextRotation, [])
    end)
  end


  def jm_down(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityProperties = JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, [])
        if !JR.call(l_velocityProperties, :jm_isOverXYMaxForwardVelocity, []) do
            JR.call(this, :jm_accelerate, [JR.get(this, :decelerationBasicDecimal)])
        end
    end)
  end


  def jm_up(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityProperties = JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, [])
        if !JR.call(l_velocityProperties, :jm_isOverXYMaxForwardVelocity, []) do
            JR.call(this, :jm_accelerate, [JR.get(this, :accelerationBasicDecimal)])
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_RIGHT(), SpecialRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_LEFT(), SpecialLeftGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM0(), SpecialFireGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_POUND(), JR.aget(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM0()))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_DOWN(), SpecialDownGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_UP(), SpecialUpGameInputProcessor.jnew(this))
        JR.scall(AdvancedRTSGameLayer, :jm_initInputProcessors, [this])
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(this, :jm_getGameKeyEventList, [])
        l_size = JR.call(l_list, :jm_size, [])
        (jloop_n105644 = fn jloop_n105644, l_index ->
          if (l_index < l_size) do
            l_anyType = JR.call(l_list, :jm_get, [l_index])
            l_key = GameKeyEventUtil.jm_getKey(l_anyType)
            JR.call(JR.aget(JR.get(this, :inputProcessorArray), l_key), :jm_processEvent, [p_layerManager, GameKeyEvent.jstatic_NONE()])
            jloop_n105644.(jloop_n105644, JR.int32(l_index + 1))
          end
        end
        jloop_n105644.(jloop_n105644, 0))
        JR.call(l_list, :jm_clear, [])
        JR.call(this, :jm_groundFriction, [])
        JR.call(this, :jm_move, [])
    end)
  end


  def jm_accelerate(this, p_accelerate) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), :jm_addVelocityi, [JR.call(p_accelerate, :jm_getUnscaled, []), JR.int32(JR.call(JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, []), :jm_getAngle, [])), 90])
    end)
  end


  def jm_fireAll(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angleInfo = JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, [])
        l_angle = JR.int32((JR.add(JR.call(l_angleInfo, :jm_getAngle, []), JR.get(this, :slightAngle))))
        JR.call(JR.get(this, :hashtable), :jm_put, [JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [1]), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.int32(JR.call(JR.call(AngleFactory.jm_getInstance(), :jm_getAt, [l_angle]), :jm_getValue, []))])])
        l_salvoInterface = JR.aget(JR.call(this, :jm_getPartInterfaceArray, []), 0)
        JR.call(l_salvoInterface, :jm_process, [p_layerManager, JR.int16(l_angle), JR.int16(90)])
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getLevel, []) > 1) do
            JR.scall(AdvancedRTSGameLayer, :jm_downgrade, [this])
        end
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_upgrade, [this])
        JR.call(this, :jm_initRangeHack, [])
    end)
  end


  def jm_groundFriction(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vehicleFrictionProperties = JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, [])
        JR.call(JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []), :jm_friction, [JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), JR.call(l_vehicleFrictionProperties, :jm_getTireFrictionNominator, [])])
    end)
  end


  def jm_trackTo(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_waypointBehaviorBase = JR.get(this, :waypointBehaviorBase)
        l_nextUnvisitedPathGeographicMapCellPosition = JR.call(l_waypointBehaviorBase, :jm_getNextUnvisitedPathGeographicMapCellPosition, [])
        l_point = JR.call(l_nextUnvisitedPathGeographicMapCellPosition, :jm_getMidPoint, [])
        l_dx = JR.int32((JR.int32(JR.call(this, :jm_getXP, []) + JR.call(this, :jm_getHalfWidth, []))) - JR.call(l_point, :jm_getX, []))
        l_dy = JR.int32((JR.int32(JR.call(this, :jm_getYP, []) + JR.call(this, :jm_getHalfHeight, []))) - JR.call(l_point, :jm_getY, []))
        JR.call(JR.get(this, :rtsLogHelper), :jm_trackTo, [this, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, p_reason])
        JR.call(this, :jm_trackToDXY, [l_dx, l_dy])
    end)
  end

  def jm_trackTo(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_trackTo, [this, a1])


  def jm_trackToDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angleOfTarget = 0
        __MODULE__.jm_trackToDXYTargetAngle(this, p_dx, p_dy, l_angleOfTarget)
    end)
  end

  def jm_trackToDXY(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_trackToDXY, [this, a1, a2])


  def jm_turnTo(this, p_dx, p_dy, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :targetAngle, p_targetAngle)
        l_waypointBehaviorBase = JR.get(this, :waypointBehaviorBase)
        l_nextUnvisitedPathGeographicMapCellPosition = JR.call(l_waypointBehaviorBase, :jm_getNextUnvisitedPathGeographicMapCellPosition, [])
        JR.lset(f, :evading, false)
        if (JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getSensorAction, []) == JR.get(SensorActionFactory.jm_getInstance(), :EVADE)) do
            JR.call(JR.get(this, :rtsLogHelper), :jm_evade, [this])
            JR.lset(f, :evading, true)
            JR.lset(f, :targetAngle, JR.int32(JR.lget(f, :targetAngle) + 180))
        end
        l_angleInfo = JR.call(JR.get(this, :rotationAnimationInterfaceP), :jm_getAngleInfoP, [])
        l_angle = JR.call(FrameUtil.jm_getInstance(), :jm_adjustAngleToFrameAngle, [JR.int32(JR.int32(JR.call(l_angleInfo, :jm_getAngle, [])) - 270)])
        JR.call(JR.get(this, :rtsLogHelper), :jm_turnTo, [this, p_dx, p_dy, l_angleInfo, l_angle, JR.get(this, :movementAngle), JR.lget(f, :evading), JR.lget(f, :targetAngle)])
        l_gameKeyEventFactory = GameKeyEventFactory.jm_getInstance()
        if ((p_dx == 0) && (p_dy == 0)) do
            JR.call(JR.get(this, :rtsLogHelper), :jm_doneMoving, [this])
            throw({:jreturn, true})
        else
            if ((JR.int32(JR.call(JR.get(this, :movementAngle), :jm_getValue, []))) == l_angle) do
            if ((p_dx > 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :LEFT))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingLeft, [this])
                throw({:jreturn, false})
            end
            if ((p_dx < 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :RIGHT))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingRight, [this])
                throw({:jreturn, false})
            end
            if ((p_dy > 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :UP))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingUp, [this])
                throw({:jreturn, false})
            end
            if ((p_dy < 0) && (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :DOWN))) do
                JR.call(JR.get(this, :rtsLogHelper), :jm_movingDown, [this])
                throw({:jreturn, false})
            end
            JR.call(JR.get(this, :rtsLogHelper), :jm_currentMoveEnded, [this])
            if ((JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :LEFT)) || (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :RIGHT))) do
                __MODULE__.jm_handleDeltalY(this, p_dx, p_dy)
            else
                if ((JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :UP)) || (JR.get(this, :movementAngle) == JR.get(JR.get(this, :angleFactory), :DOWN))) do
                __MODULE__.jm_handleDeltalX(this, p_dx, p_dy)
            end
            end
            throw({:jreturn, true})
        else
            if (l_nextUnvisitedPathGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
                if (JR.get(this, :steeringInsideGeographicMapCellPosition) != l_nextUnvisitedPathGeographicMapCellPosition) do
                    if ((JR.jabs(p_dx) > JR.jabs(p_dy)) && (p_dy != 0)) do
                        __MODULE__.jm_handleDeltalY(this, p_dx, p_dy)
                    else
                        if (p_dx != 0) do
                        __MODULE__.jm_handleDeltalX(this, p_dx, p_dy)
                    else
                        __MODULE__.jm_handleDeltalY(this, p_dx, p_dy)
                    end
                    end
                end
                l_deltaAngle2 = (JR.call(JR.get(this, :movementAngle), :jm_getValue, []) - l_angle)
                if (l_deltaAngle2 > 0) do
                    JR.call(JR.get(this, :rtsLogHelper), :jm_rotateRight, [this])
                    JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_RIGHT()])])
                else
                    JR.call(JR.get(this, :rtsLogHelper), :jm_rotateLeft, [this])
                    JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_LEFT()])])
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
      _ = nil
        l_waypointBehaviorBase = JR.get(this, :waypointBehaviorBase)
        l_nextUnvisitedPathGeographicMapCellPosition = JR.call(l_waypointBehaviorBase, :jm_getNextUnvisitedPathGeographicMapCellPosition, [])
        if (p_dx > 0) do
            JR.rput(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :LEFT))
            JR.rput(this, :steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition)
        else
            JR.rput(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :RIGHT))
            JR.rput(this, :steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition)
        end
        JR.call(JR.get(this, :rtsLogHelper), :jm_handle, [this, JR.get(this, :movementAngle)])
    end)
  end

  def jm_handleDeltalX(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_handleDeltalX, [this, a1, a2])


  def jm_handleDeltalY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_waypointBehaviorBase = JR.get(this, :waypointBehaviorBase)
        l_nextUnvisitedPathGeographicMapCellPosition = JR.call(l_waypointBehaviorBase, :jm_getNextUnvisitedPathGeographicMapCellPosition, [])
        if (p_dy > 0) do
            JR.rput(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :UP))
            JR.rput(this, :steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition)
        else
            JR.rput(this, :movementAngle, JR.get(JR.get(this, :angleFactory), :DOWN))
            JR.rput(this, :steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition)
        end
        JR.call(JR.get(this, :rtsLogHelper), :jm_handle, [this, JR.get(this, :movementAngle)])
    end)
  end

  def jm_handleDeltalY(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_handleDeltalY, [this, a1, a2])


  def jm_trackToDXYTargetAngle(this, p_dx, p_dy, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_getSteeringVisitorList, [])
        if (JR.call(l_list, :jm_size, []) > 0) do
            (jloop_n110611 = fn jloop_n110611, l_index ->
              if (l_index >= 0) do
                l_steeringVisitor = JR.call(l_list, :jm_get, [l_index])
                l_anyType = JR.call(l_steeringVisitor, :jm_visit, [this])
                if (l_anyType == nil) do
                    JR.call(l_list, :jm_removeAt, [l_index])
                end
                jloop_n110611.(jloop_n110611, JR.int32(l_index - 1))
              end
            end
            jloop_n110611.(jloop_n110611, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
            JR.call(this, :jm_fireOrMove, [])
        else
            if !__MODULE__.jm_turnTo(this, p_dx, p_dy, p_targetAngle) do
            JR.call(this, :jm_fireOrMove, [])
        end
        end
    end)
  end

  def jm_trackToDXYTargetAngle(this, a1, a2, a3), do: JR.scall(AdvancedRTSGameLayer, :jm_trackToDXYTargetAngle, [this, a1, a2, a3])


  def jm_fireOrMove(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameKeyEventFactory = GameKeyEventFactory.jm_getInstance()
        if JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_needToMove, []) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_steeringUp, [this])
            if (JR.get(this, :showMoreCaptionStates) && !JR.call(JR.get(this, :captionAnimationHelper), :jm_isShowing, [])) do
                JR.call(JR.get(this, :captionAnimationHelper), :jm_update, [UnitLayer.jstatic_MOVE(), JR.get(JR.get(this, :basicColorFactory), :GREEN)])
            end
            JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_UP()])])
        else
            JR.call(JR.get(this, :captionAnimationHelper), :jm_update, [JR.get(CommonPhoneStrings.jm_getInstance(), :FIRE), JR.get(JR.get(this, :basicColorFactory), :RED)])
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_steeringFireOrStop, [this])
            JR.call(this, :jm_allStop, [])
            JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_KEY_NUM0()])])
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
            l_velocityProperties = JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, [])
            l_velocityXScaled = JR.call(JR.call(l_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_getScaled, [])
            l_velocityYScaled = JR.call(JR.call(l_velocityProperties, :jm_getVelocityYBasicDecimalP, []), :jm_getScaled, [])
            JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_move, [])
            if ((l_velocityXScaled != 0) || (l_velocityYScaled != 0)) do
                JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setMoving, [true])
                l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
                l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
                JR.call(JR.get(this, :layerPartialCellPositionsUtil), :jm_getAllDXY, [l_geographicMapInterface, this, JR.int32(l_velocityXScaled), JR.int32(l_velocityYScaled), UnitLayer.jm_getPartialpositionlist()])
                l_cellPosition = JR.call(DropCellPositionHistory.jm_getInstance(), :jm_getCellPositionWithDrop, [UnitLayer.jm_getPartialpositionlist()])
                if (l_cellPosition == JR.get(JR.get(this, :cellPositionFactory), :NONE)) do
                    l_tiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
                    l_tiledLayerUtil = TiledLayerUtil.jm_getInstance()
                    JR.lset(f, :x, JR.add(JR.get(this, :x), JR.int32(l_velocityXScaled)))
                    JR.lset(f, :y, JR.add(JR.get(this, :y), JR.int32(l_velocityYScaled)))
                    JR.lset(f, :x, JR.call(l_tiledLayerUtil, :jm_keepOnMapX, [l_tiledLayer, JR.lget(f, :x), JR.call(this, :jm_getWidth, [])]))
                    JR.lset(f, :y, JR.call(l_tiledLayerUtil, :jm_keepOnMapY, [l_tiledLayer, JR.lget(f, :y), JR.call(this, :jm_getHeight, [])]))
                    JR.call(this, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.get(this, :z)])
                else
                    l_allbinaryLayer = JR.call(DropCellPositionHistory.jm_getInstance(), :jm_getLayerInterface, [l_cellPosition])
                    JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_setMovingFromStopped, [false])
                    JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_addBuildingChase, [l_allbinaryLayer, l_cellPosition])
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
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "move", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_allStop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityProperties = JR.call(JR.call(this, :jm_getVehicleProperties, []), :jm_getVelocityProperties, [])
        JR.call(JR.call(l_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
        JR.call(JR.call(l_velocityProperties, :jm_getVelocityYBasicDecimalP, []), :jm_setint, [0])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isVisible, []) do
            JR.scall(AdvancedRTSGameLayer, :jm_paint, [this, p_graphics])
            l_viewPosition = JR.call(this, :jm_getViewPosition, [])
            l_viewX = JR.call(l_viewPosition, :jm_getX, [])
            l_viewY = JR.call(l_viewPosition, :jm_getY, [])
            JR.call(JR.get(this, :decalAnimation), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
            JR.call(JR.get(this, :rangeAnimation), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
            JR.call(JR.get(this, :sensorRangeAnimation), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
            JR.call(JR.get(this, :damageFloatersPaintableInterface), :jm_paint, [p_graphics])
            JR.call(JR.get(this, :healthBar), :jm_paint, [p_graphics])
            JR.call(JR.get(this, :captionAnimationHelper), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
            JR.call(JR.get(this, :pathAnimation), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
            JR.call(JR.get(this, :resourceAnimation), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
        end
    end)
  end


  def jm_onBuildingEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buildingLayer = JR.call(p_event, :jm_getRtsLayer, [])
        JR.call(JR.call(this, :jm_getUnitWaypointBehavior, []), :jm_moveAwayFromBuilding, [l_buildingLayer])
    end)
  end


  def jm_getVehicleProperties(this) do
    _ = this
    JR.get(this, :vehicleProperties)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, p_damage, p_damageType])
        JR.call(JR.get(this, :damageFloaters), :jm_add, [p_damage])
        if (p_damage > 0) do
            JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_damage, [p_damage])
        end
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    _ = this
    0
  end

  def jm_getDamage(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_getDamage, [this, a1])


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setDestroyed"])
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, p_destroyed])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(WaypointEventHandlerFactory.jm_getInstance(JR.aget(JR.call(this, :jm_getGroupInterface, []), 0)), :jm_removeListener, [JR.call(this, :jm_getUnitWaypointBehavior, [])])
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            JR.call(BuildingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
                l_damage = JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, [])
                if (l_damage > 10) do
                    JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ExplosionBasicSound.jm_getInstance()])
                    if (l_damage < 100) do
                        JR.call(JR.get(this, :shakeListener), :jm_onSmallShakeEvent, [])
                        JR.call(JR.get(this, :vibration), :jm_vibrate, [JR.get(this, :duration), 0, 0])
                    else
                        if (l_damage < 1000) do
                        JR.call(JR.get(this, :shakeListener), :jm_onMediumShakeEvent, [])
                        JR.call(JR.get(this, :vibration), :jm_vibrate, [(JR.get(this, :duration) * 2), 0, 0])
                    else
                        if (l_damage < 3000) do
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
    _ = this
    JR.get(this, :resourceLoad)
  end


  def jm_clearResourceAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :resourceAnimation, JR.call(NullIndexedAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
    end)
  end


  def jm_setLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_resource > 0) do
            JR.rput(this, :resourceAnimation, JR.get(this, :initResourceAnimation))
        else
            JR.call(this, :jm_clearResourceAnimation, [])
        end
        JR.put(this, :resourceLoad, p_resource)
    end)
  end

  def jm_setLoad(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setLoad, [this, a1])


  def jm_addLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :resourceLoad, JR.int32(JR.get(this, :resourceLoad) + p_resource))
    end)
  end

  def jm_addLoad(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_addLoad, [this, a1])


  def jm_handleCost(this, p_ownerLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getLoad, []) > 0) do
            JR.call(JR.get(this, :CAPITAL_EVENT), :jm_setValue, [JR.call(this, :jm_getLoad, [])])
            JR.call(CapitalEventHandlerFactory.jm_getInstance(JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0)), :jm_fireEvent, [JR.get(this, :CAPITAL_EVENT)])
            JR.call(this, :jm_setLoad, [0])
        end
    end)
  end


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayerHudPaintable = RTSLayerHudPaintable.jm_getInstance()
        JR.call(l_rtsLayerHudPaintable, :jm_setBasicColorP, [JR.call(JR.get(this, :allBinaryGameLayerManagerP), :jm_getForegroundBasicColor, [])])
        JR.call(l_rtsLayerHudPaintable, :jm_setRtsLayer, [this])
        throw({:jreturn, l_rtsLayerHudPaintable})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayerHudPaintable = RTSLayerHudPaintable.jm_getInstance()
        throw({:jreturn, l_rtsLayerHudPaintable})
    end)
  end


  def jm_getType(this) do
    _ = this
    1
  end


  def jm_getStaticType() do
    JR.class_init(__MODULE__)
    1
  end


  def jm_getUnitWaypointBehavior(this) do
    _ = this
    JR.call(this, :jm_getWaypointBehavior, [])
  end


  def jm_getTrackingEvent(this) do
    _ = this
    JR.get(this, :trackingEvent)
  end


  def jm_getCaptionAnimationHelper(this) do
    _ = this
    JR.get(this, :captionAnimationHelper)
  end


  def jm_isSelfUpgradeable(this) do
    _ = this
    false
  end


  def jm_getMaxResourceLoad(this) do
    _ = this
    JR.get(this, :maxResourceLoad)
  end


  def jm_getPartialpositionlist() do
    JR.class_init(__MODULE__)
    UnitLayer.jstatic_partialPositionList()
  end
end


