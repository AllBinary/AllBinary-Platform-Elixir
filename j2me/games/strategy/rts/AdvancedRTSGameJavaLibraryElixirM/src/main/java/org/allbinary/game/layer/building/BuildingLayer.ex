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
# package org.allbinary.game.layer.building

defmodule BuildingLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AdvancedRTSGameLayer
  def jinterfaces(), do: [RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface]
  def jstatic_method?(:jm_createSimulated, 0), do: true
  def jstatic_method?(:jm_getStaticType, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initVisibility), do: RTSPlayerLayerInterface
  def jparam_type(:jm_construct), do: RTSPlayerLayerInterface
  def jparam_type(:jm_onMovement), do: TrackingEvent
  def jparam_type(:jm_processBuiltTick), do: AllBinaryLayerManager
  def jparam_type(:jm_getMoveOutOfBuildAreaPath), do: GeographicMapCellPosition
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :buildingLevelCost, 0)
    JR.put(this, :productivity, 0)
    JR.put(this, :efficiency, 0)
    JR.put(this, :efficiencyPerLevel, 0)
    JR.put(this, :trackingEvent, nil)
    JR.put(this, :damageFloaters, nil)
    JR.put(this, :damageFloatersPaintableInterface, nil)
    JR.put(this, :healthBar, nil)
    JR.put(this, :pathsHashtable, nil)
    JR.put(this, :local, false)
    JR.put(this, :timeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(3000))
    nil
  end


  def jm_createSimulated() do
    JR.method(fn ->
      _ = nil
        l_nullAnimationInterfaceFactoryInterface = NullAnimationFactory.jm_getFactoryInstance()
        l_nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.jm_getFactoryInstance()
        throw({:jreturn, BuildingLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), SimulatedBuildingPropertiesFactory.jm_getInstance(), AdvancedRTSProperties.jm_createPropertiesSimulated(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0)})
    end)
  end


  def jnew(p_remoteInfo, p_buildingPropertiesFactory, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_buildingPropertiesFactory, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y)
    this
  end

  def jinit(this, p_remoteInfo, p_buildingPropertiesFactory, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AdvancedRTSGameLayer.jinit(this, p_remoteInfo, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, TileLayerPositionIntoViewPosition.jnew())
        BuildingLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableRTSBehavior.jnew(true)])
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [Waypoint.jnew(this, SelectSound.jm_getInstance())])
        JR.rput(this, :damageFloaters, JR.call(p_buildingPropertiesFactory, :jm_getDamageFloaters, [this]))
        JR.rput(this, :damageFloatersPaintableInterface, JR.get(p_buildingPropertiesFactory, :damageFloatersPaintableInterface))
        JR.rput(this, :healthBar, JR.call(p_buildingPropertiesFactory, :jm_getHealthBar, [this]))
        JR.rput(this, :pathsHashtable, JR.call(p_buildingPropertiesFactory, :jm_getHashtable, []))
        JR.call(this, :jm_setMaxLevel, [30])
        JR.call(this, :jm_setProductivity, [1])
        JR.call(this, :jm_setEfficiency, [__MODULE__.jm_calculateEfficiency(this)])
        JR.put(this, :efficiencyPerLevel, JR.call(p_buildingPropertiesFactory, :jm_getEfficiencyPerLevel, [this]))
        JR.put(this, :efficiency, JR.get(this, :efficiencyPerLevel))
        __MODULE__.jm_generateMoveOutOfBuildAreaPaths(this)
        JR.rput(this, :trackingEvent, JR.call(p_buildingPropertiesFactory, :jm_getTrackingEvent, [this]))
    end)
  end


  def jm_initVisibility(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advancedRTSPlayerLayerInterface = p_rtsPlayerLayerInterface
        if JR.call(l_advancedRTSPlayerLayerInterface, :jm_isLocalPlayer, []) do
            JR.put(this, :local, true)
            JR.call(this, :jm_addVisibility, [])
        else
            JR.put(this, :local, false)
        end
        JR.scall(AdvancedRTSGameLayer, :jm_initVisibility, [this, p_rtsPlayerLayerInterface])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_construct, [this, p_rtsPlayerLayerInterface])
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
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
                JR.call(l_layerInterface, :jm_onMovementFound, [JR.get(this, :trackingEvent)])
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


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isDamaged, []) do
            JR.call(this, :jm_setAnimationInterface, [JR.get(this, :destroyAnimationInterface)])
        end
        if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
            if JR.call(this, :jm_isReadyForExplosion, []) do
                l_currentFrame = JR.call(JR.get(this, :destroyAnimationInterface), :jm_getFrame, [])
                l_size = JR.int32(JR.call(JR.get(this, :destroyAnimationInterface), :jm_getSize, []) - 1)
                if ((l_currentFrame == l_size) && !JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, [])) do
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
                JR.call(JR.get(this, :timeDelayHelper), :jm_setStartTimeTNT, [])
                JR.call(this, :jm_setReadyForExplosion, [true])
            end
        else
            JR.scall(AdvancedRTSGameLayer, :jm_processBuiltTick, [this, p_allBinaryLayerManager])
        end
        JR.call(JR.get(this, :indexedButShouldBeRotationAnimationInterface), :jm_nextFrame, [])
    end)
  end


  def jm_calculateEfficiency(this) do
    _ = this
    JR.get(this, :efficiencyPerLevel)
  end


  def jm_getCost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_total = JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [(JR.int32(JR.call(this, :jm_getLevel, []) * __MODULE__.jm_getBuildingLevelCost(this)))])
        throw({:jreturn, JR.int32(l_total)})
    end)
  end


  def jm_getDowngradeCost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_downgradeCost = JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [(JR.int32((JR.int32(JR.call(this, :jm_getLevel, []) - 1)) * __MODULE__.jm_getBuildingLevelCost(this)))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Cost: " <> JR.str(l_downgradeCost), this, "getDowngradeCost"])
        throw({:jreturn, div(JR.int32(JR.int32(l_downgradeCost) * 9), 10)})
    end)
  end


  def jm_getUpgradeCost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_upgradeCost = JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [(JR.int32((JR.int32(JR.call(this, :jm_getLevel, []) + 1)) * __MODULE__.jm_getBuildingLevelCost(this)))])
        throw({:jreturn, JR.int32(l_upgradeCost)})
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_downgrade, [this])
        JR.call(this, :jm_setProductivity, [JR.int32(JR.call(this, :jm_getProductivity, []) - 1)])
        JR.call(this, :jm_setEfficiency, [JR.int32(JR.call(this, :jm_getEfficiency, []) - __MODULE__.jm_calculateEfficiency(this))])
        JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_setMaxHealth, [JR.int32(JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, []) - (JR.int32((JR.int32(JR.call(this, :jm_getLevel, []) + 1)) * 100)))])
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_upgrade, [this])
        JR.call(this, :jm_setProductivity, [JR.int32(JR.call(this, :jm_getProductivity, []) + 1)])
        JR.call(this, :jm_setEfficiency, [JR.int32(JR.call(this, :jm_getEfficiency, []) + __MODULE__.jm_calculateEfficiency(this))])
        JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_setMaxHealth, [JR.int32(JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, []) + (JR.int32(JR.call(this, :jm_getLevel, []) * 100)))])
    end)
  end


  def jm_getBuildingLevelCost(this) do
    _ = this
    JR.get(this, :buildingLevelCost)
  end


  def jm_setBuildingLevelCost(this, p_buildingLevelCost) when is_integer(p_buildingLevelCost) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :buildingLevelCost, p_buildingLevelCost)
    end)
  end

  def jm_setBuildingLevelCost(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setBuildingLevelCost, [this, a1])


  def jm_getProductivity(this) do
    _ = this
    JR.get(this, :productivity)
  end


  def jm_setProductivity(this, p_productivity) when is_integer(p_productivity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :productivity, p_productivity)
    end)
  end

  def jm_setProductivity(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setProductivity, [this, a1])


  def jm_getEfficiency(this) do
    _ = this
    JR.get(this, :efficiency)
  end


  def jm_setEfficiency(this, p_efficiency) when is_integer(p_efficiency) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :efficiency, p_efficiency)
    end)
  end

  def jm_setEfficiency(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setEfficiency, [this, a1])


  def jm_generateMoveOutOfBuildAreaPaths(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_occupyList = JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, [])
        l_surroundList = JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])
        l_NO_DIRECTION = JR.get(DirectionFactory.jm_getInstance(), :NO_DIRECTION)
        l_geographicMapDirectionUtil = GeographicMapDirectionUtil.jm_getInstance()
        JR.lset(f, :pathsList, nil)
        JR.lset(f, :occupyGeographicMapCellPosition, nil)
        JR.lset(f, :surroundGeographicMapCellPosition, nil)
        JR.lset(f, :list, nil)
        (jloop_n90709 = fn jloop_n90709, l_index2 ->
          if (l_index2 >= 0) do
            JR.lset(f, :pathsList, BasicArrayListD.jnew())
            JR.lset(f, :occupyGeographicMapCellPosition, JR.call(l_occupyList, :jm_get, [l_index2]))
            (jloop_n90802 = fn jloop_n90802, l_index ->
              if (l_index >= 0) do
                JR.lset(f, :surroundGeographicMapCellPosition, JR.call(l_surroundList, :jm_get, [l_index]))
                if (JR.call(l_geographicMapDirectionUtil, :jm_getEightDirectionFromCellPositionToAdjacentCellPosition, [JR.lget(f, :surroundGeographicMapCellPosition), JR.lget(f, :occupyGeographicMapCellPosition)]) != l_NO_DIRECTION) do
                    JR.lset(f, :list, BasicArrayListS.jnew(1))
                    JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :surroundGeographicMapCellPosition)])
                    JR.call(JR.lget(f, :pathsList), :jm_add, [JR.lget(f, :list)])
                end
                jloop_n90802.(jloop_n90802, JR.int32(l_index - 1))
              end
            end
            jloop_n90802.(jloop_n90802, JR.int32(JR.call(l_surroundList, :jm_size, []) - 1)))
            JR.call(JR.get(this, :pathsHashtable), :jm_put, [JR.lget(f, :occupyGeographicMapCellPosition), JR.lget(f, :pathsList)])
            jloop_n90709.(jloop_n90709, JR.int32(l_index2 - 1))
          end
        end
        jloop_n90709.(jloop_n90709, JR.int32(JR.call(l_occupyList, :jm_size, []) - 1)))
    end)
  end


  def jm_getMoveOutOfBuildAreaPath(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pathsList = JR.call(JR.get(this, :pathsHashtable), :jm_get, [p_geographicMapCellPosition])
        throw({:jreturn, l_pathsList})
    end)
  end


  def jm_getEndGeographicMapCellPositionList(this) do
    _ = this
    JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])
  end


  def jm_shouldHandleStartSameAsEnd(this) do
    _ = this
    false
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isVisible, []) do
            JR.scall(AdvancedRTSGameLayer, :jm_paint, [this, p_graphics])
            JR.call(JR.get(this, :damageFloatersPaintableInterface), :jm_paint, [p_graphics])
            JR.call(JR.get(this, :healthBar), :jm_paint, [p_graphics])
        end
    end)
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


  def jm_addVisibility(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionArea = JR.get(this, :geographicMapCellPositionAreaBase)
        l_occupyList = JR.call(l_geographicMapCellPositionArea, :jm_getOccupyingGeographicMapCellPositionList, [])
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_addStationaryCellPositions, [l_occupyList])
        l_surroundList = JR.call(l_geographicMapCellPositionArea, :jm_getSurroundingGeographicMapCellPositionList, [])
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_addStationaryCellPositions, [l_surroundList])
    end)
  end


  def jm_removeVisibility(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_occupyList = JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, [])
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_removeStationaryCellPositions, [l_occupyList])
        l_surroundList = JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_removeStationaryCellPositions, [l_surroundList])
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, p_destroyed])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(DropCellPositionHistory.jm_getInstance(), :jm_removeAll, [this])
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            if JR.get(this, :local) do
                JR.call(this, :jm_removeVisibility, [])
            end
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


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buildingInfoHudPaintable = BuildingInfoHudPaintable.jm_getInstance()
        JR.call(l_buildingInfoHudPaintable, :jm_setBasicColorP, [JR.call(JR.get(this, :allBinaryGameLayerManagerP), :jm_getForegroundBasicColor, [])])
        JR.call(l_buildingInfoHudPaintable, :jm_setRtsLayer, [this])
        throw({:jreturn, l_buildingInfoHudPaintable})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buildingInfoHudPaintable = BuildingInfoHudPaintable.jm_getInstance()
        throw({:jreturn, l_buildingInfoHudPaintable})
    end)
  end


  def jm_getType(this) do
    _ = this
    BuildingLayer.jm_getStaticType()
  end


  def jm_getStaticType() do
    2
  end


  def jm_getRotationAnimationInterface(this) do
    _ = this
    JR.scall(AdvancedRTSGameLayer, :jm_getRotationAnimationInterface, [this])
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_setFrame, [this, p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setFrame, [this, a1])
end


