# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

defmodule RTSLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MultiPlayerGameLayer
  def jinterfaces(), do: [TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface]
  def jstatic_method?(:jm_createSimulatedInstance, 1), do: true
  def jstatic_method?(:jm_getMinStaticType, 0), do: true
  def jstatic_method?(:jm_getMaxStaticType, 0), do: true
  def jstatic_method?(:jm_isRTSLayer, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_updateWaypointBehavior), do: BasicGeographicMap
  def jparam_type(:jm_construct), do: RTSPlayerLayerInterface
  def jparam_type(:jm_processBuiltTick), do: AllBinaryLayerManager
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_onMovement), do: TrackingEvent
  def jparam_type(:jm_onMovementFound), do: TrackingEvent
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setAnimationInterface), do: Animation
  def jparam_type(:jm_setTarget), do: PathFindingLayerInterface
  def jparam_type(:jm_setHealthInterface), do: Health
  def jparam_type(:jm_handleCost), do: PathFindingLayerInterface
  def jparam_type(:jm_getMoveOutOfBuildAreaPath), do: GeographicMapCellPosition
  def jparam_type(:jm_setClosestGeographicMapCellHistory), do: BasicArrayList
  def jparam_type(:jm_teleportTo), do: GeographicMapCellPosition
  def jparam_type(:jm_trackTo), do: String
  def jparam_type(:jm_setRotationAnimationInterface), do: RotationAnimation
  def jparam_type(_), do: nil

def jstatic_id(), do: 0
  def jstatic_set_id(value), do: JR.static_put(__MODULE__, :id, value)
def jstatic_MAIN_INDEX(), do: 0
  def jstatic_set_MAIN_INDEX(value), do: JR.static_put(__MODULE__, :MAIN_INDEX, value)
def jstatic_SECONDARY_INDEX(), do: 1
  def jstatic_set_SECONDARY_INDEX(value), do: JR.static_put(__MODULE__, :SECONDARY_INDEX, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :debug, false)
    JR.put(this, :showMoreCaptionStates, false)
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :rtsLayer2LogHelper, nil)
    JR.put(this, :waypointLogHelperP, nil)
    JR.put(this, :waypoint2LogHelperP, nil)
    JR.put(this, :waypointRunnableLogHelperP, nil)
    JR.put(this, :rtsFormInput, nil)
    JR.put(this, :verticleBuildAnimationInterface, nil)
    JR.put(this, :rangeAnimation, nil)
    JR.put(this, :initRangeAnimation, nil)
    JR.put(this, :sensorRangeAnimation, nil)
    JR.put(this, :initSensorRangeAnimation, nil)
    JR.put(this, :baseAnimationInterface, nil)
    JR.put(this, :buildFrameTimeHelper, nil)
    JR.put(this, :buildAnimationInterface, nil)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :initAnimationInterface, nil)
    JR.put(this, :indexedButShouldBeRotationAnimationInterface, nil)
    JR.put(this, :emptyAnimationInterface, nil)
    JR.put(this, :destroyAnimationInterface, nil)
    JR.put(this, :fireTimeHelper, nil)
    JR.put(this, :rootName, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :BUILD_VALUE, 0)
    JR.put(this, :geographicMapCellPositionAreaBase, nil)
    JR.put(this, :healthInterface, nil)
    JR.put(this, :level, 0)
    JR.put(this, :maxLevel, 0)
    JR.put(this, :hackVerticleBuild, 0)
    JR.put(this, :slightAngle, 0)
    JR.put(this, :percentCompleteP, 0)
    JR.put(this, :destroyed, false)
    JR.put(this, :selected, false)
    JR.put(this, :rtsLayerUtil, nil)
    JR.put(this, :layerDistanceUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :debug, true)
        JR.put(this, :showMoreCaptionStates, JR.get(this, :debug))
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.rput(this, :rtsLayer2LogHelper, RTSLayer2LogHelper.jm_getInstance())
        JR.rput(this, :waypointLogHelperP, WaypointLogHelper.jm_getInstance())
        JR.rput(this, :waypoint2LogHelperP, Waypoint2LogHelper.jm_getInstance())
        JR.rput(this, :waypointRunnableLogHelperP, WaypointRunnableLogHelper.jm_getInstance())
        
        
        
        
        
        
        
        JR.rput(this, :buildFrameTimeHelper, TimeDelayHelper.jnew(50))
        
        
        
        
        
        
        JR.rput(this, :fireTimeHelper, TimeDelayHelper.jnew(700))
        
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.put(this, :BUILD_VALUE, 63)
        
        JR.rput(this, :healthInterface, Health.jstatic_NULL_HEALTH())
        JR.put(this, :level, 1)
        JR.put(this, :maxLevel, 1)
        JR.put(this, :hackVerticleBuild, JR.get(this, :BUILD_VALUE))
        JR.put(this, :slightAngle, 0)
        
        JR.put(this, :destroyed, false)
        JR.put(this, :selected, false)
        JR.rput(this, :rtsLayerUtil, RTSLayerUtil.jm_getInstance())
        JR.rput(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
    nil
  end


  def jm_createSimulatedInstance(p_remoteInfo) do
    JR.method(fn ->
      _ = nil
        l_nullAnimationInterfaceFactoryInterface = NullAnimationFactory.jm_getFactoryInstance()
        l_nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.jm_getFactoryInstance()
        throw({:jreturn, RTSLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew())})
    end)
  end


  def jnew(p_remoteInfo, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition)
    this
  end

  def jinit(this, p_remoteInfo, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MultiPlayerGameLayer.jinit(this, p_remoteInfo, p_groupInterface, p_name, p_rectangle, p_viewPosition)
        RTSLayer.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.rput(this, :rootName, p_rootName)
        JR.rput(this, :healthInterface, p_healthInterface)
        JR.rput(this, :rtsFormInput, p_rtsFormInput)
        JR.call(this, :jm_setPosition, [p_x, p_y, JR.get(this, :z)])
        JR.rput(this, :verticleBuildAnimationInterface, JR.call(p_verticleBuildAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :buildAnimationInterface, JR.call(p_buildAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :baseAnimationInterface, JR.call(p_baseAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :emptyAnimationInterface, JR.call(p_emptyAnimationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :indexedButShouldBeRotationAnimationInterface, JR.call(p_animationInterfaceFactoryInterface, :jm_getInstance, [0]))
        JR.rput(this, :initAnimationInterface, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
        JR.rput(this, :destroyAnimationInterface, JR.call(p_proceduralAnimationInterfaceFactoryInterface, :jm_getInstanceAnimation, [JR.get(this, :indexedButShouldBeRotationAnimationInterface)]))
        l_animation = JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0])
        JR.rput(this, :rangeAnimation, l_animation)
        JR.rput(this, :initRangeAnimation, l_animation)
        JR.rput(this, :sensorRangeAnimation, l_animation)
        JR.rput(this, :initSensorRangeAnimation, l_animation)
        JR.rput(this, :animationInterface, JR.get(this, :initAnimationInterface))
        JR.rput(this, :geographicMapCellPositionAreaBase, GeographicMapCellPositionArea.jnew(this))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MultiPlayerGameLayer, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
        l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_tiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_viewPosition2 = JR.call(this, :jm_getViewPosition, [])
        JR.call(l_viewPosition2, :jm_setTiledLayer, [l_tiledLayer])
        JR.call(this, :jm_updateWaypointBehavior, [l_geographicMapInterface])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_update, [p_geographicMapInterface])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ViewPositionEventHandler.jm_getInstance(), :jm_addListener, [this])
        JR.rput(this, :animationInterface, JR.get(this, :buildAnimationInterface))
        JR.put(this, :hackVerticleBuild, 0)
    end)
  end


  def jm_select(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rangeAnimation, JR.get(this, :initRangeAnimation))
        JR.rput(this, :sensorRangeAnimation, JR.get(this, :initSensorRangeAnimation))
        JR.call(this, :jm_setSelected, [true])
    end)
  end


  def jm_deselect(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_animation = JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0])
        JR.rput(this, :rangeAnimation, l_animation)
        JR.rput(this, :sensorRangeAnimation, l_animation)
        JR.call(this, :jm_setSelected, [false])
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :selected, p_selected)
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setSelected, [this, a1])


  def jm_isSelected(this) do
    _ = this
    JR.get(this, :selected)
  end


  def jm_getPercentComplete(this) do
    _ = this
    JR.get(this, :percentCompleteP)
  end


  def jm_getScrollSelectionForm(this) do
    _ = this
    ScrollSelectionForm.jm_getNullScrollSelectionForm()
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(this, :jm_isCompleted, []) do
                JR.call(this, :jm_processBuiltTick, [p_allBinaryLayerManager])
            else
                __MODULE__.jm_build(this)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processTick", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reload(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onMovementFound(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MultiPlayerGameLayer, :jm_paintFirst, [this, p_graphics])
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_damage, [this, a1, a2])


  def jm_getSourceId(this) do
    _ = this
    RTSLayer.jstatic_id()
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rtsLayerUtil), :jm_downgrade, [this])
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rtsLayerUtil), :jm_upgrade, [this])
    end)
  end


  def jm_isCompleted(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :hackVerticleBuild) < JR.get(this, :BUILD_VALUE)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_build(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :buildFrameTimeHelper), :jm_isTimeTNT, []) do
            JR.rput(this, :animationInterface, JR.get(this, :buildAnimationInterface))
            JR.call(JR.get(this, :verticleBuildAnimationInterface), :jm_nextFrame, [])
            JR.postinc(this, :hackVerticleBuild, 1, :int32)
        end
        JR.put(this, :percentCompleteP, JR.idiv(JR.int32(100 * JR.get(this, :hackVerticleBuild)), JR.get(this, :BUILD_VALUE)))
        JR.call(JR.call(this, :jm_getHudPaintable, []), :jm_updateInfo, [])
    end)
  end


  def jm_isSelfUpgradeable(this) do
    _ = this
    true
  end


  def jm_getCost(this) do
    _ = this
    JR.call(JR.get(this, :rtsLayerUtil), :jm_getCost, [this])
  end


  def jm_getDowngradeCost(this) do
    _ = this
    JR.call(JR.get(this, :rtsLayerUtil), :jm_getDowngradeCost, [this])
  end


  def jm_getUpgradeCost(this) do
    _ = this
    JR.call(JR.get(this, :rtsLayerUtil), :jm_getUpgradeCost, [this])
  end


  def jm_isUpgradeable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getLevel, []) < JR.call(this, :jm_getMaxLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isDowngradeable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getLevel, []) > 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getLevel(this) do
    _ = this
    JR.get(this, :level)
  end


  def jm_setLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :level, p_level)
    end)
  end

  def jm_setLevel(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setLevel, [this, a1])


  def jm_getVerticleBuildAnimationInterface(this) do
    _ = this
    JR.get(this, :verticleBuildAnimationInterface)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_setTarget(this, p_targetGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anotherTargetDistance = JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [this, p_targetGameLayer])
        l_waypointBehaviorBase = JR.call(this, :jm_getWaypointBehavior, [])
        JR.call(l_waypointBehaviorBase, :jm_setTargetWithDistance, [p_targetGameLayer, l_anotherTargetDistance])
    end)
  end


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getMaxLevel(this) do
    _ = this
    JR.get(this, :maxLevel)
  end


  def jm_setMaxLevel(this, p_maxLevel) when is_integer(p_maxLevel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxLevel, p_maxLevel)
    end)
  end

  def jm_setMaxLevel(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setMaxLevel, [this, a1])


  def jm_getHealthInterface(this) do
    _ = this
    JR.get(this, :healthInterface)
  end


  def jm_setHealthInterface(this, p_healthInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :healthInterface, p_healthInterface)
    end)
  end


  def jm_getRTSFormInput(this) do
    _ = this
    JR.get(this, :rtsFormInput)
  end


  def jm_isDestroyed(this) do
    _ = this
    JR.get(this, :destroyed)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :destroyed, p_destroyed)
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(DestroyedLayerProcessor.jm_getInstance(), :jm_add, [this])
            JR.call(ViewPositionEventHandler.jm_getInstance(), :jm_removeListener, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getEndGeographicMapCellPositionList(this) do
    _ = this
    JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, [])
  end


  def jm_getGeographicMapCellPositionArea(this) do
    _ = this
    JR.get(this, :geographicMapCellPositionAreaBase)
  end


  def jm_shouldHandleStartSameAsEnd(this) do
    _ = this
    true
  end


  def jm_handleCost(this, p_ownerLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getWaypointBehavior(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getParentLayer(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getRTSLayer2LogHelper(this) do
    _ = this
    JR.get(this, :rtsLayer2LogHelper)
  end


  def jm_getWaypointLogHelper(this) do
    _ = this
    JR.get(this, :waypointLogHelperP)
  end


  def jm_getWaypoint2LogHelper(this) do
    _ = this
    JR.get(this, :waypoint2LogHelperP)
  end


  def jm_getWaypointRunnableLogHelper(this) do
    _ = this
    JR.get(this, :waypointRunnableLogHelperP)
  end


  def jm_shouldAddWaypointFromBuilding(this) do
    _ = this
    false
  end


  def jm_getCaptionAnimationHelper(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isShowMoreCaptionStates(this) do
    _ = this
    JR.get(this, :showMoreCaptionStates)
  end


  def jm_init(this, p_geographicMapCellHistory, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getTopLeftGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getMoveOutOfBuildAreaPath(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setClosestGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_teleportTo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setLoad(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setLoad, [this, a1])


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_trackTo(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_trackTo(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_trackTo, [this, a1])


  def jm_trackToDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_trackToDXY(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_trackToDXY, [this, a1, a2])


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    _ = this
    false
  end


  def jm_getTrackingEvent(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    _ = this
    false
  end


  def jm_allStop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getMinStaticType() do
    1
  end


  def jm_getMaxStaticType() do
    4
  end


  def jm_isRTSLayer(p_layerInterface) do
    JR.method(fn ->
      _ = nil
        if ((JR.call(p_layerInterface, :jm_getType, []) >= RTSLayer.jm_getMinStaticType()) && (JR.call(p_layerInterface, :jm_getType, []) <= RTSLayer.jm_getMaxStaticType())) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_implmentsTickableInterface(this) do
    _ = this
    true
  end


  def jm_implmentsGameInputInterface(this) do
    _ = this
    true
  end


  def jm_getRootName(this) do
    _ = this
    JR.get(this, :rootName)
  end


  def jm_getRotationAnimationInterface(this) do
    _ = this
    JR.get(this, :indexedButShouldBeRotationAnimationInterface)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getRotationAnimationInterface, []), :jm_setFrame, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setFrame, [this, a1])


  def jm_setRotationAnimationInterface(this, p_rotationAnimationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :indexedButShouldBeRotationAnimationInterface, p_rotationAnimationInterface)
    end)
  end
end


