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

defmodule BasePatrolAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAX_DISTANCE(), do: JR.static_get(__MODULE__, :MAX_DISTANCE, fn -> nil end)
  def jstatic_set_MAX_DISTANCE(value), do: JR.static_put(__MODULE__, :MAX_DISTANCE, value)
def jstatic_DIRECTION_ARRAY(), do: JR.static_get(__MODULE__, :DIRECTION_ARRAY, fn -> nil end)
  def jstatic_set_DIRECTION_ARRAY(value), do: JR.static_put(__MODULE__, :DIRECTION_ARRAY, value)
def jstatic_FIRING_DISTANCE(), do: JR.static_get(__MODULE__, :FIRING_DISTANCE, fn -> nil end)
  def jstatic_set_FIRING_DISTANCE(value), do: JR.static_put(__MODULE__, :FIRING_DISTANCE, value)
def jstatic_SPEED(), do: JR.static_get(__MODULE__, :SPEED, fn -> nil end)
  def jstatic_set_SPEED(value), do: JR.static_put(__MODULE__, :SPEED, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MAX_DISTANCE, fn -> jstatic_set_MAX_DISTANCE(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DIRECTION_ARRAY, fn -> jstatic_set_DIRECTION_ARRAY(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [3])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FIRING_DISTANCE, fn -> jstatic_set_FIRING_DISTANCE(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [4])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SPEED, fn -> jstatic_set_SPEED(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [5])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :maxDistance, nil)
    JR.put(this, :currentDistance, 0)
    JR.put(this, :xTotalDistance, 0)
    JR.put(this, :lastKeyDirection, 0)
    JR.put(this, :keyDirection, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :lastKeyDirection, MidpCanvas.jstatic_RIGHT())
        JR.put(this, :keyDirection, MidpCanvas.jstatic_RIGHT())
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
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        BasePatrolAI.jinitfields(this)
        JR.rput(this, :maxDistance, JR.call(p_hashtable, :jm_get, [BasePatrolAI.jstatic_MAX_DISTANCE()]))
        JR.put(this, :currentDistance, JR.call(JR.get(this, :maxDistance), :jm_intValue, []))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateTotalDistance(this)
        __MODULE__.jm_changeDirectionIfReachedPacingAreaMax(this)
    end)
  end


  def jm_updateTotalDistance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_velocityProperties = JR.call(l_velocityInterfaceCompositeInterface, :jm_getVelocityProperties, [])
        JR.put(this, :xTotalDistance, JR.int32(JR.get(this, :xTotalDistance) + JR.call(JR.call(l_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_getScaled, [])))
    end)
  end


  def jm_changeDirectionIfReachedPacingAreaMax(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mathUtil = MathUtil.jm_getInstance()
        l_totalDistance = JR.call(l_mathUtil, :jm_abs, [JR.get(this, :xTotalDistance)])
        if (l_totalDistance > JR.get(this, :currentDistance)) do
            JR.call(this, :jm_nextDirection, [])
        end
    end)
  end


  def jm_nextDirection(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :lastKeyDirection) == MidpCanvas.jstatic_LEFT()) do
            JR.put(this, :keyDirection, MidpCanvas.jstatic_RIGHT())
            JR.put(this, :lastKeyDirection, JR.get(this, :keyDirection))
            JR.put(this, :xTotalDistance, 0)
        else
            if (JR.get(this, :lastKeyDirection) == MidpCanvas.jstatic_RIGHT()) do
            JR.put(this, :keyDirection, MidpCanvas.jstatic_LEFT())
            JR.put(this, :lastKeyDirection, JR.get(this, :keyDirection))
            JR.put(this, :xTotalDistance, 0)
        end
        end
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


