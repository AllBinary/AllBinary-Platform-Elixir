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
# package org.allbinary.game.layer

defmodule AdvancedRTSGameLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSLayer
  def jinterfaces(), do: [DestroyedEventListenerInterface]
  def jstatic_method?(:jm_createSimulated, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateWaypointBehavior), do: BasicGeographicMap
  def jparam_type(:jm_initVisibility), do: RTSPlayerLayerInterface
  def jparam_type(:jm_construct), do: RTSPlayerLayerInterface
  def jparam_type(:jm_setParentLayer), do: PathFindingLayerInterface
  def jparam_type(:jm_setWaypointBehavior), do: WaypointBehaviorBase
  def jparam_type(:jm_onDestroyed), do: DestroyedEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :shakeListener, nil)
    JR.put(this, :vibration, nil)
    JR.put(this, :duration, 0)
    JR.put(this, :parentLayer, nil)
    JR.put(this, :waypointBehaviorBase, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :parentLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.put(this, :waypointBehaviorBase, NullTickable.jm_getInstance())
    nil
  end


  def jm_createSimulated() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :nullAnimationInterfaceFactoryInterface, NullAnimationFactory.jm_getFactoryInstance())
        JR.lset(f, :nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance())
        throw({:jreturn, AdvancedRTSGameLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), AdvancedRTSProperties.jm_createPropertiesSimulated(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullAnimationInterfaceFactoryInterface), JR.lget(f, :nullIndexedAnimationInterfaceFactoryInterface), NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew())})
    end)
  end


  def jnew(p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition)
    this
  end

  def jinit(this, p_remoteInfo, p_parentLayer, p_advancedRTSProperties, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :remoteInfo, p_remoteInfo)
      JR.lset(f, :parentLayer, p_parentLayer)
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
      JR.lset(f, :viewPosition, p_viewPosition)
        RTSLayer.jinit(this, JR.lget(f, :remoteInfo), JR.lget(f, :groupInterface), JR.lget(f, :rootName), JR.lget(f, :name), JR.lget(f, :healthInterface), JR.lget(f, :rtsFormInput), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :emptyAnimationInterfaceFactoryInterface), JR.lget(f, :baseAnimationInterfaceFactoryInterface), JR.lget(f, :buildAnimationInterfaceFactoryInterface), JR.lget(f, :verticleBuildAnimationInterfaceFactoryInterface), JR.lget(f, :proceduralAnimationInterfaceFactoryInterface), JR.lget(f, :rectangle), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :viewPosition))
        AdvancedRTSGameLayer.jinitfields(this)
        JR.call(this, :jm_setVisible, [false])
        JR.call(this, :jm_setWaypointBehavior, [WaypointBehaviorBase.jnew()])
        JR.put(this, :shakeListener, JR.get(JR.lget(f, :advancedRTSProperties), :shakeListener))
        JR.put(this, :vibration, JR.get(JR.lget(f, :advancedRTSProperties), :vibration))
        JR.put(this, :duration, JR.get(JR.lget(f, :advancedRTSProperties), :duration))
        JR.call(this, :jm_setParentLayer, [JR.lget(f, :parentLayer)])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.scall(RTSLayer, :jm_updateWaypointBehavior, [this, JR.lget(f, :geographicMapInterface)])
        JR.call(JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_setAllBinaryGameLayerManager, [JR.get(this, :allBinaryGameLayerManagerP)])
    end)
  end


  def jm_initVisibility(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.lset(f, :advancedRTSPlayerLayerInterface, JR.lget(f, :rtsPlayerLayerInterface))
        if (JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_isLocalPlayer, []) || (JR.call(JR.lget(f, :advancedRTSPlayerLayerInterface), :jm_getGameType, []) == JR.get(GameTypeFactory.jm_getInstance(), :BOT))) do
            JR.call(this, :jm_setVisible, [true])
        else
            JR.call(this, :jm_setVisible, [false])
        end
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.scall(RTSLayer, :jm_construct, [this, JR.lget(f, :rtsPlayerLayerInterface)])
        JR.call(this, :jm_initVisibility, [JR.lget(f, :rtsPlayerLayerInterface)])
        JR.call(BuildingEventHandler.jm_getInstance(), :jm_addListenerInterface, [JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, [])])
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.scall(RTSLayer, :jm_setDestroyed, [this, JR.lget(f, :destroyed)])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(BuildingEventHandler.jm_getInstance(), :jm_removeListener, [JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, [])])
            JR.call(BuildingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            JR.call(DestroyedEventHandler.jm_getInstance(), :jm_addListener, [this])
            JR.call(RTSLayerUtil.jm_getInstance(), :jm_destroyAndClear, [JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getOwnedWaypointList, [])])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(RTSLayer, :jm_setDestroyed, [this, a1])


  def jm_getParentLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :parentLayer)})
    end)
  end


  def jm_setParentLayer(this, p_parentLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :parentLayer, p_parentLayer)
        JR.put(this, :parentLayer, JR.lget(f, :parentLayer))
    end)
  end


  def jm_getWaypointBehavior(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointBehaviorBase)})
    end)
  end


  def jm_setWaypointBehavior(this, p_unitWaypointHelper) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unitWaypointHelper, p_unitWaypointHelper)
        JR.put(this, :waypointBehaviorBase, JR.lget(f, :unitWaypointHelper))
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
        if (JR.get(this, :parentLayer) != NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()) do
            JR.lset(f, :parentAdvancedRTSGameLayer, JR.get(this, :parentLayer))
            if (JR.call(JR.lget(f, :parentAdvancedRTSGameLayer), :jm_getType, []) != 1) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(this, :jm_getType, []) != 1) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getCurrentGeographicMapCellPosition, []))
        JR.lset(f, :buildingDirection, JR.call(GeographicMapDirectionUtil.jm_getInstance(), :jm_getDirectionFromCellPositionToAdjacentCellPosition, [JR.lget(f, :geographicMapCellPosition), JR.lget(f, :cellPosition)]))
        JR.lset(f, :angleInfo, JR.call(JR.call(this, :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, []))
        JR.lset(f, :angle, JR.call(FrameUtil.jm_getInstance(), :jm_adjustAngleToFrameAngle, [JR.add(JR.call(JR.lget(f, :angleInfo), :jm_getAngle, []), 90)]))
        JR.lset(f, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        if (JR.lget(f, :buildingDirection) == JR.get(DirectionFactory.jm_getInstance(), :UP)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingAbove, [this])
            if ((JR.lget(f, :angle) > 180) && (JR.lget(f, :angle) < 360)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseLeft, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_LEFT()])])
                if (JR.lget(f, :angle) <= 190) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseRight, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_RIGHT()])])
                if (JR.lget(f, :angle) >= 170) do
                    throw({:jreturn, true})
                end
            end
        else
            if (JR.lget(f, :buildingDirection) == JR.get(DirectionFactory.jm_getInstance(), :DOWN)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingDown, [this])
            if ((JR.lget(f, :angle) > 180) && (JR.lget(f, :angle) < 360)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseLeft, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_RIGHT()])])
                if (JR.lget(f, :angle) > 315) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseRight, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_LEFT()])])
                if (JR.lget(f, :angle) < 45) do
                    throw({:jreturn, true})
                end
            end
        else
            if (JR.lget(f, :buildingDirection) == JR.get(DirectionFactory.jm_getInstance(), :LEFT)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingLeft, [])
            if ((JR.lget(f, :angle) > 90) && (JR.lget(f, :angle) < 270)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseDown, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_LEFT()])])
                if (JR.lget(f, :angle) < 135) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseUp, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_RIGHT()])])
                if (JR.lget(f, :angle) > 45) do
                    throw({:jreturn, true})
                end
            end
        else
            if (JR.lget(f, :buildingDirection) == JR.get(DirectionFactory.jm_getInstance(), :RIGHT)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingRight, [])
            if ((JR.lget(f, :angle) > 90) && (JR.lget(f, :angle) < 270)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseDown, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_RIGHT()])])
                if (JR.lget(f, :angle) > 225) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseUp, [this, JR.lget(f, :angle)])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(JR.lget(f, :gameKeyEventFactory), :jm_getInstanceForKey, [this, Canvas.jstatic_LEFT()])])
                if ((JR.lget(f, :angle) < 315) && (JR.lget(f, :angle) > 180)) do
                    throw({:jreturn, true})
                end
            end
        else
            throw({:jreturn, true})
        end
        end
        end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_update, [JR.lget(f, :geographicMapInterface)])
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])})
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :selected, p_selected)
        JR.scall(RTSLayer, :jm_setSelected, [this, JR.lget(f, :selected)])
        if JR.get(this, :debug) do
            if JR.lget(f, :selected) do
                JR.put(this, :waypointLogHelperP, WaypointSelectedLogHelper.jm_getInstance())
                JR.put(this, :waypoint2LogHelperP, Waypoint2SelectedLogHelper.jm_getInstance())
                JR.put(this, :waypointRunnableLogHelperP, WaypointRunnableSelectedLogHelper.jm_getInstance())
            else
                JR.put(this, :waypointLogHelperP, WaypointLogHelper.jm_getInstance())
                JR.put(this, :waypoint2LogHelperP, Waypoint2LogHelper.jm_getInstance())
                JR.put(this, :waypointRunnableLogHelperP, WaypointRunnableLogHelper.jm_getInstance())
            end
        end
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(RTSLayer, :jm_setSelected, [this, a1])


  def jm_onDestroyed(this, p_destroyedEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyedEvent, p_destroyedEvent)
        try do
            JR.lset(f, :layerInterface, JR.call(JR.lget(f, :destroyedEvent), :jm_getLayerInterface, []))
            if (JR.lget(f, :layerInterface) == this) do
                JR.call(DestroyedEventHandler.jm_getInstance(), :jm_removeListener, [this])
                JR.lset(f, :waypoint, JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, []))
                JR.call(JR.lget(f, :waypoint), :jm_reset, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onDestroyed", JR.lget(f, :e)])
        end
    end)
  end
end


