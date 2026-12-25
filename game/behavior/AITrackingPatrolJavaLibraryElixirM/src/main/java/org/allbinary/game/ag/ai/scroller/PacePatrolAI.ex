#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.ag.ai.scroller

defmodule PacePatrolAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasePatrolAI
  def jinterfaces(), do: [TrackingEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onMovement), do: TrackingEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :trackingList, nil)
    JR.put(this, :firingDistance, 0)
    JR.put(this, :isFollowLimitedByTerrain, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :isFollowLimitedByTerrain, false)
    nil
  end


  def jnew(p_hashtable, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasePatrolAI.jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
        PacePatrolAI.jinitfields(this)
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.rput(this, :trackingList, BasicArrayListD.jnew())
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_update, [])
        l_direction = __MODULE__.jm_setFiringDirectionForTargetIfInRange(this)
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (l_direction == JR.get(l_directionFactory, :LEFT)) do
            if ((JR.get(this, :lastKeyDirection) != JR.get(this, :keyDirection)) || !JR.get(this, :isFollowLimitedByTerrain)) do
                JR.scall(BasePatrolAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_LEFT()])
            end
            JR.rput(this, :keyDirection, MidpCanvas.jstatic_LEFT())
            JR.rput(this, :lastKeyDirection, JR.get(this, :keyDirection))
            JR.rput(this, :xTotalDistance, 0)
            JR.scall(BasePatrolAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
        else
            if (l_direction == JR.get(l_directionFactory, :RIGHT)) do
            if ((JR.get(this, :lastKeyDirection) != JR.get(this, :keyDirection)) || !JR.get(this, :isFollowLimitedByTerrain)) do
                JR.scall(BasePatrolAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_RIGHT()])
            end
            JR.rput(this, :keyDirection, MidpCanvas.jstatic_RIGHT())
            JR.rput(this, :lastKeyDirection, JR.get(this, :keyDirection))
            JR.rput(this, :xTotalDistance, 0)
            JR.scall(BasePatrolAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
        else
            JR.scall(BasePatrolAI, :jm_processKeyAI, [this, JR.get(this, :keyDirection)])
        end
        end
    end)
  end


  def jm_setFiringDirectionForTargetIfInRange(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_directionFactory = DirectionFactory.jm_getInstance()
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.lset(f, :direction, JR.get(l_directionFactory, :NOT_BORDERED_WITH))
        JR.lset(f, :lastTrackingEvent, nil)
        JR.lset(f, :lastTrackingLayerInterface, nil)
        JR.lset(f, :directionCompositeInterface, nil)
        l_size = JR.call(JR.get(this, :trackingList), :jm_size, [])
        (jloop_n73301 = fn jloop_n73301, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :lastTrackingEvent, JR.call(JR.get(this, :trackingList), :jm_get, [0]))
            JR.lset(f, :lastTrackingLayerInterface, JR.call(JR.lget(f, :lastTrackingEvent), :jm_getLayerInterface, []))
            l_x = JR.call(JR.lget(f, :lastTrackingLayerInterface), :jm_getXP, [])
            l_y = JR.call(JR.lget(f, :lastTrackingLayerInterface), :jm_getYP, [])
            l_yDistance = JR.int32(JR.int32(JR.call(l_ownerLayerInterface, :jm_getYP, []) - l_y) - JR.call(l_ownerLayerInterface, :jm_getHeight, []))
            l_xDistance = JR.int32(JR.int32(JR.call(l_ownerLayerInterface, :jm_getXP, []) - l_x) - JR.call(l_ownerLayerInterface, :jm_getWidth, []))
            l_absXDistance = JR.jabs(l_xDistance)
            l_absYDistance = JR.jabs(l_yDistance)
            if (l_absYDistance <= 100) do
                if (l_absXDistance < div(JR.implicit(this, __MODULE__, :jm_getFiringDistance, []), 2)) do
                    JR.lset(f, :directionCompositeInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
                    if ((l_xDistance < 0) && (JR.call(JR.lget(f, :directionCompositeInterface), :jm_getDirection, []) == JR.get(l_directionFactory, :RIGHT))) do
                        JR.lset(f, :direction, JR.get(l_directionFactory, :RIGHT))
                    else
                        if ((l_xDistance > 0) && (JR.call(JR.lget(f, :directionCompositeInterface), :jm_getDirection, []) == JR.get(l_directionFactory, :LEFT))) do
                        JR.lset(f, :direction, JR.get(l_directionFactory, :LEFT))
                    end
                    end
                end
            end
            jloop_n73301.(jloop_n73301, JR.int32(l_index + 1))
          end
        end
        jloop_n73301.(jloop_n73301, 0))
        throw({:jreturn, JR.lget(f, :direction)})
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :trackingList), :jm_clear, [])
        JR.call(JR.get(this, :trackingList), :jm_add, [p_trackingEvent])
    end)
  end


  def jm_getFiringDistance(this) do
    _ = this
    JR.get(this, :firingDistance)
  end


  def jm_setFiringDistance(this, p_firingDistance) when is_integer(p_firingDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :firingDistance, p_firingDistance)
    end)
  end

  def jm_setFiringDistance(this, a1), do: JR.scall(BasePatrolAI, :jm_setFiringDistance, [this, a1])
end


