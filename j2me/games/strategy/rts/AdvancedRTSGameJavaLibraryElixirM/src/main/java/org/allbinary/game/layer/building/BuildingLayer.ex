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
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :timeDelayHelper, TimeDelayHelper.jnew(3000))
    nil
  end


  def jm_createSimulated() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :nullAnimationInterfaceFactoryInterface, NullAnimationFactory.jm_getFactoryInstance())
        JR.lset(f, :nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance())
        throw({:jreturn, BuildingLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), SimulatedBuildingPropertiesFactory.jm_getInstance(), AdvancedRTSProperties.jm_createPropertiesSimulated(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0)})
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
      JR.lset(f, :remoteInfo, p_remoteInfo)
      JR.lset(f, :buildingPropertiesFactory, p_buildingPropertiesFactory)
      JR.lset(f, :advancedRTSProperties, p_advancedRTSProperties)
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :rootName, p_rootName)
      JR.lset(f, :name, p_name)
      JR.lset(f, :healthInterface, p_healthInterface)
      JR.lset(f, :rtsFormInput, p_rtsFormInput)
      JR.lset(f, :animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface)
      JR.lset(f, :emptyAnimationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface)
      JR.lset(f, :baseAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface)
      JR.lset(f, :buildAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface)
      JR.lset(f, :verticleBuildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface)
      JR.lset(f, :proceduralAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface)
      JR.lset(f, :rectangle, p_rectangle)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        AdvancedRTSGameLayer.jinit(this, JR.lget(f, :remoteInfo), NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), JR.lget(f, :advancedRTSProperties), JR.lget(f, :groupInterface), JR.lget(f, :rootName), JR.lget(f, :name), JR.lget(f, :healthInterface), JR.lget(f, :rtsFormInput), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :emptyAnimationInterfaceFactoryInterface), JR.lget(f, :baseAnimationInterfaceFactoryInterface), JR.lget(f, :buildAnimationInterfaceFactoryInterface), JR.lget(f, :verticleBuildAnimationInterfaceFactoryInterface), JR.lget(f, :proceduralAnimationInterfaceFactoryInterface), JR.lget(f, :rectangle), JR.lget(f, :x), JR.lget(f, :y), TileLayerPositionIntoViewPosition.jnew())
        BuildingLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableRTSBehavior.jnew(true)])
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [Waypoint.jnew(this, SelectSound.jm_getInstance())])
        JR.put(this, :damageFloaters, JR.call(JR.lget(f, :buildingPropertiesFactory), :jm_getDamageFloaters, [this]))
        JR.put(this, :damageFloatersPaintableInterface, JR.get(JR.lget(f, :buildingPropertiesFactory), :damageFloatersPaintableInterface))
        JR.put(this, :healthBar, JR.call(JR.lget(f, :buildingPropertiesFactory), :jm_getHealthBar, [this]))
        JR.put(this, :pathsHashtable, JR.call(JR.lget(f, :buildingPropertiesFactory), :jm_getHashtable, []))
        JR.call(this, :jm_setMaxLevel, [30])
        JR.call(this, :jm_setProductivity, [1])
        JR.call(this, :jm_setEfficiency, [JR.call(this, :jm_calculateEfficiency, [])])
        JR.put(this, :efficiencyPerLevel, JR.call(JR.lget(f, :buildingPropertiesFactory), :jm_getEfficiencyPerLevel, [this]))
        JR.put(this, :efficiency, JR.get(this, :efficiencyPerLevel))
        JR.call(this, :jm_generateMoveOutOfBuildAreaPaths, [])
        JR.put(this, :trackingEvent, JR.call(JR.lget(f, :buildingPropertiesFactory), :jm_getTrackingEvent, [this]))
    end)
  end


  def jm_initVisibility(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.lset(f, :advancedRTSPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
        if JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_isLocalPlayer, []) do
            JR.put(this, :local, true)
            JR.call(this, :jm_addVisibility, [])
        else
            JR.put(this, :local, false)
        end
        JR.scall(AdvancedRTSGameLayer, :jm_initVisibility, [this, JR.lget(f, :rtsPlayerLayerInterface)])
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
                JR.call(JR.lget(f, :layerInterface), :jm_onMovementFound, [JR.get(this, :trackingEvent)])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onMovement", JR.lget(f, :e)])
        end
    end)
  end


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        if JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isDamaged, []) do
            JR.call(this, :jm_setAnimationInterface, [JR.get(this, :destroyAnimationInterface)])
        end
        if !JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_isAlive, []) do
            if JR.call(this, :jm_isReadyForExplosion, []) do
                JR.lset(f, :currentFrame, JR.call(JR.get(this, :destroyAnimationInterface), :jm_getFrame, []))
                JR.lset(f, :size, (JR.call(JR.get(this, :destroyAnimationInterface), :jm_getSize, []) - 1))
                if ((JR.lget(f, :currentFrame) == JR.lget(f, :size)) && !JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, [])) do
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
            JR.scall(AdvancedRTSGameLayer, :jm_processBuiltTick, [this, JR.lget(f, :allBinaryLayerManager)])
        end
        JR.call(JR.get(this, :indexedButShouldBeRotationAnimationInterface), :jm_nextFrame, [])
    end)
  end


  def jm_calculateEfficiency(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :efficiencyPerLevel)})
    end)
  end


  def jm_getCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :total, JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [((JR.call(this, :jm_getLevel, []) * JR.call(this, :jm_getBuildingLevelCost, [])))]))
        throw({:jreturn, JR.int32(JR.lget(f, :total))})
    end)
  end


  def jm_getDowngradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :downgradeCost, JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [((((JR.call(this, :jm_getLevel, []) - 1)) * JR.call(this, :jm_getBuildingLevelCost, [])))]))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Cost: " <> JR.str(JR.lget(f, :downgradeCost)), this, "getDowngradeCost"])
        throw({:jreturn, div(JR.int32(JR.int32(JR.lget(f, :downgradeCost)) * 9), 10)})
    end)
  end


  def jm_getUpgradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :upgradeCost, JR.call(RTSLayerUtil.jm_getInstance(), :jm_getCostExponential, [(((JR.add(JR.call(this, :jm_getLevel, []), 1)) * JR.call(this, :jm_getBuildingLevelCost, [])))]))
        throw({:jreturn, JR.int32(JR.lget(f, :upgradeCost))})
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(AdvancedRTSGameLayer, :jm_downgrade, [this])
        JR.call(this, :jm_setProductivity, [JR.int32(JR.call(this, :jm_getProductivity, []) - 1)])
        JR.call(this, :jm_setEfficiency, [JR.int32(JR.call(this, :jm_getEfficiency, []) - JR.call(this, :jm_calculateEfficiency, []))])
        JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_setMaxHealth, [(JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, []) - (((JR.add(JR.call(this, :jm_getLevel, []), 1)) * 100)))])
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(AdvancedRTSGameLayer, :jm_upgrade, [this])
        JR.call(this, :jm_setProductivity, [JR.int32(JR.call(this, :jm_getProductivity, []) + 1)])
        JR.call(this, :jm_setEfficiency, [JR.int32(JR.call(this, :jm_getEfficiency, []) + JR.call(this, :jm_calculateEfficiency, []))])
        JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_setMaxHealth, [JR.add(JR.call(JR.call(this, :jm_getHealthInterface, []), :jm_getMaxHealth, []), ((JR.call(this, :jm_getLevel, []) * 100)))])
    end)
  end


  def jm_getBuildingLevelCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :buildingLevelCost)})
    end)
  end


  def jm_setBuildingLevelCost(this, p_buildingLevelCost) when is_integer(p_buildingLevelCost) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLevelCost, p_buildingLevelCost)
        JR.put(this, :buildingLevelCost, JR.lget(f, :buildingLevelCost))
    end)
  end

  def jm_setBuildingLevelCost(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setBuildingLevelCost, [this, a1])


  def jm_getProductivity(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :productivity)})
    end)
  end


  def jm_setProductivity(this, p_productivity) when is_integer(p_productivity) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :productivity, p_productivity)
        JR.put(this, :productivity, JR.lget(f, :productivity))
    end)
  end

  def jm_setProductivity(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setProductivity, [this, a1])


  def jm_getEfficiency(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :efficiency)})
    end)
  end


  def jm_setEfficiency(this, p_efficiency) when is_integer(p_efficiency) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :efficiency, p_efficiency)
        JR.put(this, :efficiency, JR.lget(f, :efficiency))
    end)
  end

  def jm_setEfficiency(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setEfficiency, [this, a1])


  def jm_generateMoveOutOfBuildAreaPaths(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :occupyList, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.lset(f, :surroundList, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, []))
        JR.lset(f, :NO_DIRECTION, JR.get(DirectionFactory.jm_getInstance(), :NO_DIRECTION))
        JR.lset(f, :geographicMapDirectionUtil, GeographicMapDirectionUtil.jm_getInstance())
        JR.lset(f, :pathsList, nil)
        JR.lset(f, :occupyGeographicMapCellPosition, nil)
        JR.lset(f, :surroundGeographicMapCellPosition, nil)
        JR.lset(f, :list, nil)
        JR.lset(f, :index2, JR.int32(JR.call(JR.lget(f, :occupyList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index2) >= 0) end, fn -> JR.lpostinc(f, :index2, -1) end, fn ->
            JR.lset(f, :pathsList, BasicArrayListD.jnew())
            JR.lset(f, :occupyGeographicMapCellPosition, JR.call(JR.lget(f, :occupyList), :jm_get, [JR.lget(f, :index2)]))
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :surroundList), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :surroundGeographicMapCellPosition, JR.call(JR.lget(f, :surroundList), :jm_get, [JR.lget(f, :index)]))
                if (JR.call(JR.lget(f, :geographicMapDirectionUtil), :jm_getEightDirectionFromCellPositionToAdjacentCellPosition, [JR.lget(f, :surroundGeographicMapCellPosition), JR.lget(f, :occupyGeographicMapCellPosition)]) != JR.lget(f, :NO_DIRECTION)) do
                    JR.lset(f, :list, BasicArrayListS.jnew(1))
                    JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :surroundGeographicMapCellPosition)])
                    JR.call(JR.lget(f, :pathsList), :jm_add, [JR.lget(f, :list)])
                end
            end)
            JR.call(JR.get(this, :pathsHashtable), :jm_put, [JR.lget(f, :occupyGeographicMapCellPosition), JR.lget(f, :pathsList)])
        end)
    end)
  end


  def jm_getMoveOutOfBuildAreaPath(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :pathsList, JR.call(JR.get(this, :pathsHashtable), :jm_get, [JR.lget(f, :geographicMapCellPosition)]))
        throw({:jreturn, JR.lget(f, :pathsList)})
    end)
  end


  def jm_getEndGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])})
    end)
  end


  def jm_shouldHandleStartSameAsEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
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
            JR.call(JR.get(this, :damageFloatersPaintableInterface), :jm_paint, [JR.lget(f, :graphics)])
            JR.call(JR.get(this, :healthBar), :jm_paint, [JR.lget(f, :graphics)])
        end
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


  def jm_addVisibility(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapCellPositionArea, JR.get(this, :geographicMapCellPositionAreaBase))
        JR.lset(f, :occupyList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_addStationaryCellPositions, [JR.lget(f, :occupyList)])
        JR.lset(f, :surroundList, JR.call(JR.lget(f, :geographicMapCellPositionArea), :jm_getSurroundingGeographicMapCellPositionList, []))
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_addStationaryCellPositions, [JR.lget(f, :surroundList)])
    end)
  end


  def jm_removeVisibility(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :occupyList, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_removeStationaryCellPositions, [JR.lget(f, :occupyList)])
        JR.lset(f, :surroundList, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, []))
        JR.call(VisibleCellPositionsSingleton.jm_getInstance(), :jm_removeStationaryCellPositions, [JR.lget(f, :surroundList)])
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, JR.lget(f, :destroyed)])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(DropCellPositionHistory.jm_getInstance(), :jm_removeAll, [this])
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            if JR.get(this, :local) do
                JR.call(this, :jm_removeVisibility, [])
            end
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


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :buildingInfoHudPaintable, BuildingInfoHudPaintable.jm_getInstance())
        JR.call(JR.lget(f, :buildingInfoHudPaintable), :jm_setBasicColorP, [JR.call(JR.get(this, :allBinaryGameLayerManagerP), :jm_getForegroundBasicColor, [])])
        JR.call(JR.lget(f, :buildingInfoHudPaintable), :jm_setRtsLayer, [this])
        throw({:jreturn, JR.lget(f, :buildingInfoHudPaintable)})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :buildingInfoHudPaintable, BuildingInfoHudPaintable.jm_getInstance())
        throw({:jreturn, JR.lget(f, :buildingInfoHudPaintable)})
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, BuildingLayer.jm_getStaticType()})
    end)
  end


  def jm_getStaticType() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, 2})
    end)
  end


  def jm_getRotationAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(AdvancedRTSGameLayer, :jm_getRotationAnimationInterface, [this])})
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :index, p_index)
        JR.scall(AdvancedRTSGameLayer, :jm_setFrame, [this, JR.lget(f, :index)])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setFrame, [this, a1])
end


