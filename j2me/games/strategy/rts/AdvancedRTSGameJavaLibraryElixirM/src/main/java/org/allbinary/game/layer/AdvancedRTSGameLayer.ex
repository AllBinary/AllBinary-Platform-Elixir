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

  def jrc(), do: 1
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
        
        
        
        JR.rput(this, :parentLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.rput(this, :waypointBehaviorBase, NullTickable.jm_getInstance())
    nil
  end


  def jm_createSimulated() do
    JR.method(fn ->
      _ = nil
        l_nullAnimationInterfaceFactoryInterface = NullAnimationFactory.jm_getFactoryInstance()
        l_nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.jm_getFactoryInstance()
        throw({:jreturn, AdvancedRTSGameLayer.jnew(RemoteInfo.jstatic_REMOTE_INFO(), NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), AdvancedRTSProperties.jm_createPropertiesSimulated(), JR.get(GroupFactory.jm_getInstance(), :NULL_GROUP_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew())})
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
        RTSLayer.jinit(this, p_remoteInfo, p_groupInterface, p_rootName, p_name, p_healthInterface, p_rtsFormInput, p_animationInterfaceFactoryInterface, p_emptyAnimationInterfaceFactoryInterface, p_baseAnimationInterfaceFactoryInterface, p_buildAnimationInterfaceFactoryInterface, p_verticleBuildAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, p_viewPosition)
        AdvancedRTSGameLayer.jinitfields(this)
        JR.call(this, :jm_setVisible, [false])
        JR.call(this, :jm_setWaypointBehavior, [WaypointBehaviorBase.jnew()])
        JR.rput(this, :shakeListener, JR.get(p_advancedRTSProperties, :shakeListener))
        JR.rput(this, :vibration, JR.get(p_advancedRTSProperties, :vibration))
        JR.put(this, :duration, JR.get(p_advancedRTSProperties, :duration))
        JR.call(this, :jm_setParentLayer, [p_parentLayer])
    end)
  end


  def jm_updateWaypointBehavior(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSLayer, :jm_updateWaypointBehavior, [this, p_geographicMapInterface])
        JR.call(JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_setAllBinaryGameLayerManager, [JR.get(this, :allBinaryGameLayerManagerP)])
    end)
  end


  def jm_initVisibility(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advancedRTSPlayerLayerInterface = p_rtsPlayerLayerInterface
        if (JR.call(l_advancedRTSPlayerLayerInterface, :jm_isLocalPlayer, []) || (JR.call(l_advancedRTSPlayerLayerInterface, :jm_getGameType, []) == JR.get(GameTypeFactory.jm_getInstance(), :BOT))) do
            JR.call(this, :jm_setVisible, [true])
        else
            JR.call(this, :jm_setVisible, [false])
        end
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSLayer, :jm_construct, [this, p_rtsPlayerLayerInterface])
        JR.call(this, :jm_initVisibility, [p_rtsPlayerLayerInterface])
        JR.call(BuildingEventHandler.jm_getInstance(), :jm_addListenerInterface, [JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, [])])
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSLayer, :jm_setDestroyed, [this, p_destroyed])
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
    _ = this
    JR.get(this, :parentLayer)
  end


  def jm_setParentLayer(this, p_parentLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :parentLayer, p_parentLayer)
    end)
  end


  def jm_getWaypointBehavior(this) do
    _ = this
    JR.get(this, :waypointBehaviorBase)
  end


  def jm_setWaypointBehavior(this, p_unitWaypointHelper) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :waypointBehaviorBase, p_unitWaypointHelper)
    end)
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
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :parentLayer) != NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()) do
            l_parentAdvancedRTSGameLayer = JR.get(this, :parentLayer)
            if (JR.call(l_parentAdvancedRTSGameLayer, :jm_getType, []) != 1) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getType, []) != 1) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = JR.call(this, :jm_getCurrentGeographicMapCellPosition, [])
        l_buildingDirection = JR.call(GeographicMapDirectionUtil.jm_getInstance(), :jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_geographicMapCellPosition, p_cellPosition])
        l_angleInfo = JR.call(JR.call(this, :jm_getRotationAnimationInterface, []), :jm_getAngleInfoP, [])
        l_angle = JR.call(FrameUtil.jm_getInstance(), :jm_adjustAngleToFrameAngle, [JR.int32(JR.int32(JR.call(l_angleInfo, :jm_getAngle, [])) + 90)])
        l_gameKeyEventFactory = GameKeyEventFactory.jm_getInstance()
        if (l_buildingDirection == JR.get(DirectionFactory.jm_getInstance(), :UP)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingAbove, [this])
            if ((l_angle > 180) && (l_angle < 360)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseLeft, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_LEFT()])])
                if (l_angle <= 190) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseRight, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_RIGHT()])])
                if (l_angle >= 170) do
                    throw({:jreturn, true})
                end
            end
        else
            if (l_buildingDirection == JR.get(DirectionFactory.jm_getInstance(), :DOWN)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingDown, [this])
            if ((l_angle > 180) && (l_angle < 360)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseLeft, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_RIGHT()])])
                if (l_angle > 315) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseRight, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_LEFT()])])
                if (l_angle < 45) do
                    throw({:jreturn, true})
                end
            end
        else
            if (l_buildingDirection == JR.get(DirectionFactory.jm_getInstance(), :LEFT)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingLeft, [])
            if ((l_angle > 90) && (l_angle < 270)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseDown, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_LEFT()])])
                if (l_angle < 135) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseUp, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_RIGHT()])])
                if (l_angle > 45) do
                    throw({:jreturn, true})
                end
            end
        else
            if (l_buildingDirection == JR.get(DirectionFactory.jm_getInstance(), :RIGHT)) do
            JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingRight, [])
            if ((l_angle > 90) && (l_angle < 270)) do
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseDown, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_RIGHT()])])
                if (l_angle > 225) do
                    throw({:jreturn, true})
                end
            else
                JR.call(JR.get(this, :rtsLayer2LogHelper), :jm_buildingChaseUp, [this, l_angle])
                JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_add, [JR.call(l_gameKeyEventFactory, :jm_getInstanceForKey, [this, MidpCanvas.jstatic_LEFT()])])
                if ((l_angle < 315) && (l_angle > 180)) do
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
      _ = nil
        l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_update, [l_geographicMapInterface])
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionAreaBase), :jm_getSurroundingGeographicMapCellPositionList, [])})
    end)
  end


  def jm_setSelected(this, p_selected) when is_boolean(p_selected) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RTSLayer, :jm_setSelected, [this, p_selected])
        if JR.get(this, :debug) do
            if p_selected do
                JR.rput(this, :waypointLogHelperP, WaypointSelectedLogHelper.jm_getInstance())
                JR.rput(this, :waypoint2LogHelperP, Waypoint2SelectedLogHelper.jm_getInstance())
                JR.rput(this, :waypointRunnableLogHelperP, WaypointRunnableSelectedLogHelper.jm_getInstance())
            else
                JR.rput(this, :waypointLogHelperP, WaypointLogHelper.jm_getInstance())
                JR.rput(this, :waypoint2LogHelperP, Waypoint2LogHelper.jm_getInstance())
                JR.rput(this, :waypointRunnableLogHelperP, WaypointRunnableLogHelper.jm_getInstance())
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
        try do
            l_layerInterface = JR.call(p_destroyedEvent, :jm_getLayerInterface, [])
            if (l_layerInterface == this) do
                JR.call(DestroyedEventHandler.jm_getInstance(), :jm_removeListener, [this])
                l_waypoint = JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_getWaypoint, [])
                JR.call(l_waypoint, :jm_reset, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onDestroyed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


