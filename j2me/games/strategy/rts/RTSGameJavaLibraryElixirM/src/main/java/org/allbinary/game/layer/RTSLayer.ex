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

def jstatic_id(), do: JR.static_get(__MODULE__, :id, fn -> 0 end)
  def jstatic_set_id(value), do: JR.static_put(__MODULE__, :id, value)
def jstatic_MAIN_INDEX(), do: JR.static_get(__MODULE__, :MAIN_INDEX, fn -> 0 end)
  def jstatic_set_MAIN_INDEX(value), do: JR.static_put(__MODULE__, :MAIN_INDEX, value)
def jstatic_SECONDARY_INDEX(), do: JR.static_get(__MODULE__, :SECONDARY_INDEX, fn -> 1 end)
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
        JR.put(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.put(this, :rtsLayer2LogHelper, RTSLayer2LogHelper.jm_getInstance())
        JR.put(this, :waypointLogHelperP, WaypointLogHelper.jm_getInstance())
        JR.put(this, :waypoint2LogHelperP, Waypoint2LogHelper.jm_getInstance())
        JR.put(this, :waypointRunnableLogHelperP, WaypointRunnableLogHelper.jm_getInstance())
        
        
        
        
        
        
        
        JR.put(this, :buildFrameTimeHelper, TimeDelayHelper.jnew(50))
        
        
        
        
        
        
        JR.put(this, :fireTimeHelper, TimeDelayHelper.jnew(700))
        
        JR.put(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.put(this, :BUILD_VALUE, 63)
        
        JR.put(this, :healthInterface, Health.jstatic_NULL_HEALTH())
        JR.put(this, :level, 1)
        JR.put(this, :maxLevel, 1)
        JR.put(this, :hackVerticleBuild, JR.get(this, :BUILD_VALUE))
        JR.put(this, :slightAngle, 0)
        
        JR.put(this, :destroyed, false)
        JR.put(this, :selected, false)
        JR.put(this, :rtsLayerUtil, RTSLayerUtil.jm_getInstance())
        JR.put(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
    nil
  end


  def jm_createSimulatedInstance(p_remoteInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :remoteInfo, p_remoteInfo)
        JR.lset(f, :nullAnimationInterfaceFactoryInterface, NullAnimationFactory.jm_getFactoryInstance())
        JR.lset(f, :nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance())
        throw({:jreturn, RTSLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew())})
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
      JR.lset(f, :remoteInfo, p_remoteInfo)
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
      JR.lset(f, :viewPosition, p_viewPosition)
        MultiPlayerGameLayer.jinit(this, JR.lget(f, :remoteInfo), JR.lget(f, :groupInterface), JR.lget(f, :name), JR.lget(f, :rectangle), JR.lget(f, :viewPosition))
        RTSLayer.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.put(this, :rootName, JR.lget(f, :rootName))
        JR.put(this, :healthInterface, JR.lget(f, :healthInterface))
        JR.put(this, :rtsFormInput, JR.lget(f, :rtsFormInput))
        JR.call(this, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.get(this, :z)])
        JR.put(this, :verticleBuildAnimationInterface, JR.call(JR.lget(f, :verticleBuildAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :buildAnimationInterface, JR.call(JR.lget(f, :buildAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :baseAnimationInterface, JR.call(JR.lget(f, :baseAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :emptyAnimationInterface, JR.call(JR.lget(f, :emptyAnimationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :indexedButShouldBeRotationAnimationInterface, JR.call(JR.lget(f, :animationInterfaceFactoryInterface), :jm_getInstance, [0]))
        JR.put(this, :initAnimationInterface, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
        JR.put(this, :destroyAnimationInterface, JR.call(JR.lget(f, :proceduralAnimationInterfaceFactoryInterface), :jm_getInstanceAnimation, [JR.get(this, :indexedButShouldBeRotationAnimationInterface)]))
        JR.lset(f, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.put(this, :rangeAnimation, JR.lget(f, :animation))
        JR.put(this, :initRangeAnimation, JR.lget(f, :animation))
        JR.put(this, :sensorRangeAnimation, JR.lget(f, :animation))
        JR.put(this, :initSensorRangeAnimation, JR.lget(f, :animation))
        JR.put(this, :animationInterface, JR.get(this, :initAnimationInterface))
        JR.put(this, :geographicMapCellPositionAreaBase, GeographicMapCellPositionArea.jnew(this))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(MultiPlayerGameLayer, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
        JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :viewPosition2, JR.call(this, :jm_getViewPosition, []))
        JR.call(JR.lget(f, :viewPosition2), :jm_setTiledLayer, [JR.lget(f, :tiledLayer)])
        JR.call(this, :jm_updateWaypointBehavior, [JR.lget(f, :geographicMapInterface)])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_update, [JR.lget(f, :geographicMapInterface)])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.call(ViewPositionEventHandler.jm_getInstance(), :jm_addListener, [this])
        JR.put(this, :animationInterface, JR.get(this, :buildAnimationInterface))
        JR.put(this, :hackVerticleBuild, 0)
    end)
  end


  def jm_select(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :rangeAnimation, JR.get(this, :initRangeAnimation))
        JR.put(this, :sensorRangeAnimation, JR.get(this, :initSensorRangeAnimation))
        JR.call(this, :jm_setSelected, [true])
    end)
  end


  def jm_deselect(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.put(this, :rangeAnimation, JR.lget(f, :animation))
        JR.put(this, :sensorRangeAnimation, JR.lget(f, :animation))
        JR.call(this, :jm_setSelected, [false])
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selected, p_selected)
        JR.put(this, :selected, JR.lget(f, :selected))
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setSelected, [this, a1])


  def jm_isSelected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :selected)})
    end)
  end


  def jm_getPercentComplete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :percentCompleteP)})
    end)
  end


  def jm_getScrollSelectionForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, ScrollSelectionForm.jm_getNullScrollSelectionForm()})
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processBuiltTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        JR.put(this, :animationInterface, JR.get(this, :indexedButShouldBeRotationAnimationInterface))
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        try do
            if JR.call(this, :jm_isCompleted, []) do
                JR.call(this, :jm_processBuiltTick, [JR.lget(f, :allBinaryLayerManager)])
            else
                JR.call(this, :jm_build, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processTick", JR.lget(f, :e)])
        end
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        nil
    end)
  end


  def jm_reload(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :trackingEvent, p_trackingEvent)
        nil
    end)
  end


  def jm_onMovementFound(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :trackingEvent, p_trackingEvent)
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(MultiPlayerGameLayer, :jm_paintFirst, [this, JR.lget(f, :graphics)])
        JR.lset(f, :viewPosition, JR.call(this, :jm_getViewPosition, []))
        JR.lset(f, :viewX, JR.call(JR.lget(f, :viewPosition), :jm_getX, []))
        JR.lset(f, :viewY, JR.call(JR.lget(f, :viewPosition), :jm_getY, []))
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :viewX), JR.lget(f, :viewY)])
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damage, p_damage)
      JR.lset(f, :damageType, p_damageType)
        nil
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_damage, [this, a1, a2])


  def jm_getSourceId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, RTSLayer.jstatic_id()})
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :rtsLayerUtil), :jm_downgrade, [this])
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :rtsLayerUtil), :jm_upgrade, [this])
    end)
  end


  def jm_isCompleted(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :buildFrameTimeHelper), :jm_isTimeTNT, []) do
            JR.put(this, :animationInterface, JR.get(this, :buildAnimationInterface))
            JR.call(JR.get(this, :verticleBuildAnimationInterface), :jm_nextFrame, [])
            JR.postinc(this, :hackVerticleBuild, 1)
        end
        JR.put(this, :percentCompleteP, div(JR.int32(100 * JR.get(this, :hackVerticleBuild)), JR.get(this, :BUILD_VALUE)))
        JR.call(JR.call(this, :jm_getHudPaintable, []), :jm_updateInfo, [])
    end)
  end


  def jm_isSelfUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, true})
    end)
  end


  def jm_getCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :rtsLayerUtil), :jm_getCost, [this])})
    end)
  end


  def jm_getDowngradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :rtsLayerUtil), :jm_getDowngradeCost, [this])})
    end)
  end


  def jm_getUpgradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :rtsLayerUtil), :jm_getUpgradeCost, [this])})
    end)
  end


  def jm_isUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
        if (JR.call(this, :jm_getLevel, []) > 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :level)})
    end)
  end


  def jm_setLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :level, p_level)
        JR.put(this, :level, JR.lget(f, :level))
    end)
  end

  def jm_setLevel(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setLevel, [this, a1])


  def jm_getVerticleBuildAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :verticleBuildAnimationInterface)})
    end)
  end


  def jm_getAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :animationInterface)})
    end)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationInterface, p_animationInterface)
        JR.put(this, :animationInterface, JR.lget(f, :animationInterface))
    end)
  end


  def jm_setTarget(this, p_targetGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :targetGameLayer, p_targetGameLayer)
        JR.lset(f, :anotherTargetDistance, JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [this, JR.lget(f, :targetGameLayer)]))
        JR.lset(f, :waypointBehaviorBase, JR.call(this, :jm_getWaypointBehavior, []))
        JR.call(JR.lget(f, :waypointBehaviorBase), :jm_setTargetWithDistance, [JR.lget(f, :targetGameLayer), JR.lget(f, :anotherTargetDistance)])
    end)
  end


  def jm_createHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getMaxLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :maxLevel)})
    end)
  end


  def jm_setMaxLevel(this, p_maxLevel) when is_integer(p_maxLevel) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :maxLevel, p_maxLevel)
        JR.put(this, :maxLevel, JR.lget(f, :maxLevel))
    end)
  end

  def jm_setMaxLevel(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setMaxLevel, [this, a1])


  def jm_getHealthInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :healthInterface)})
    end)
  end


  def jm_setHealthInterface(this, p_healthInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :healthInterface, p_healthInterface)
        JR.put(this, :healthInterface, JR.lget(f, :healthInterface))
    end)
  end


  def jm_getRTSFormInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rtsFormInput)})
    end)
  end


  def jm_isDestroyed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :destroyed)})
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.put(this, :destroyed, JR.lget(f, :destroyed))
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(DestroyedLayerProcessor.jm_getInstance(), :jm_add, [this])
            JR.call(ViewPositionEventHandler.jm_getInstance(), :jm_removeListener, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getEndGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, [])})
    end)
  end


  def jm_getGeographicMapCellPositionArea(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapCellPositionAreaBase)})
    end)
  end


  def jm_shouldHandleStartSameAsEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, true})
    end)
  end


  def jm_handleCost(this, p_ownerLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
        nil
    end)
  end


  def jm_getWaypointBehavior(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getParentLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getRTSLayer2LogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rtsLayer2LogHelper)})
    end)
  end


  def jm_getWaypointLogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointLogHelperP)})
    end)
  end


  def jm_getWaypoint2LogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypoint2LogHelperP)})
    end)
  end


  def jm_getWaypointRunnableLogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointRunnableLogHelperP)})
    end)
  end


  def jm_shouldAddWaypointFromBuilding(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getCaptionAnimationHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isShowMoreCaptionStates(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :showMoreCaptionStates)})
    end)
  end


  def jm_init(this, p_geographicMapCellHistory, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :geographicMapCellPositionBasicArrayList, p_geographicMapCellPositionBasicArrayList)
        nil
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getTopLeftGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getMoveOutOfBuildAreaPath(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setClosestGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathsList, p_pathsList)
        nil
    end)
  end


  def jm_teleportTo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        nil
    end)
  end


  def jm_setLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resource, p_resource)
        nil
    end)
  end

  def jm_setLoad(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setLoad, [this, a1])


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_trackTo(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :reason, p_reason)
        nil
    end)
  end

  def jm_trackTo(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_trackTo, [this, a1])


  def jm_trackToDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        nil
    end)
  end

  def jm_trackToDXY(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_trackToDXY, [this, a1, a2])


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getTrackingEvent(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
        throw({:jreturn, false})
    end)
  end


  def jm_allStop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getMinStaticType() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, 1})
    end)
  end


  def jm_getMaxStaticType() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, 4})
    end)
  end


  def jm_isRTSLayer(p_layerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        if ((JR.call(JR.lget(f, :layerInterface), :jm_getType, []) >= RTSLayer.jm_getMinStaticType()) && (JR.call(JR.lget(f, :layerInterface), :jm_getType, []) <= RTSLayer.jm_getMaxStaticType())) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_implmentsTickableInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, true})
    end)
  end


  def jm_implmentsGameInputInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, true})
    end)
  end


  def jm_getRootName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rootName)})
    end)
  end


  def jm_getRotationAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :indexedButShouldBeRotationAnimationInterface)})
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :index, p_index)
        JR.call(JR.call(this, :jm_getRotationAnimationInterface, []), :jm_setFrame, [JR.lget(f, :index)])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setFrame, [this, a1])


  def jm_setRotationAnimationInterface(this, p_rotationAnimationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rotationAnimationInterface, p_rotationAnimationInterface)
        JR.put(this, :indexedButShouldBeRotationAnimationInterface, JR.lget(f, :rotationAnimationInterface))
    end)
  end
end


