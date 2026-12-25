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
# package org.allbinary.math

defmodule AngleIncrementInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INCREMENT(), do: "Inc: "
  def jstatic_set_INCREMENT(value), do: JR.static_put(__MODULE__, :INCREMENT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :DOWN_FRAME, nil)
    JR.put(this, :UP_FRAME, nil)
    JR.put(this, :LEFT_FRAME, nil)
    JR.put(this, :RIGHT_FRAME, nil)
    JR.put(this, :frameUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
    nil
  end


  def jnew(p_angleIncrement) when is_integer(p_angleIncrement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_angleIncrement)
    this
  end

  def jinit(this, p_angleIncrement) when is_integer(p_angleIncrement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :angleIncrement, p_angleIncrement)
        l_angleFactory = AngleFactory.jm_getInstance()
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        JR.rput(this, :DOWN_FRAME, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.idiv(JR.call(JR.get(l_angleFactory, :DOWN), :jm_getValue, []), JR.get(this, :angleIncrement))]))
        JR.rput(this, :UP_FRAME, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.int32(JR.call(JR.get(l_angleFactory, :UP), :jm_getValue, []))]))
        JR.rput(this, :LEFT_FRAME, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.idiv(JR.call(JR.get(l_angleFactory, :LEFT), :jm_getValue, []), JR.get(this, :angleIncrement))]))
        JR.rput(this, :RIGHT_FRAME, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.idiv(JR.call(JR.get(l_angleFactory, :RIGHT), :jm_getValue, []), JR.get(this, :angleIncrement))]))
    end)
  end


  def jm_getFrameAngle(this, p_frame) when is_integer(p_frame) do
    _ = this
    JR.call(JR.get(this, :frameUtil), :jm_getFrameAngle, [p_frame, JR.int32(JR.get(this, :angleIncrement))])
  end


  def jm_getAngleIncrement(this) do
    _ = this
    JR.get(this, :angleIncrement)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [AngleIncrementInfo.jstatic_INCREMENT()]), :jm_appendshort, [JR.get(this, :angleIncrement)]), :jm_toString, [])
  end


  def jm_getClosestGeneralDirection(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :closestDirection, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [360]))
        if (JR.int32(JR.call(JR.get(this, :UP_FRAME), :jm_intValue, []) - JR.int32(p_angle)) < JR.int32(JR.call(JR.lget(f, :closestDirection), :jm_intValue, []) - JR.int32(p_angle))) do
            JR.lset(f, :closestDirection, JR.get(this, :UP_FRAME))
        end
        if (JR.int32(JR.call(JR.get(this, :DOWN_FRAME), :jm_intValue, []) - JR.int32(p_angle)) < JR.int32(JR.call(JR.lget(f, :closestDirection), :jm_intValue, []) - JR.int32(p_angle))) do
            JR.lset(f, :closestDirection, JR.get(this, :DOWN_FRAME))
        end
        if (JR.int32(JR.call(JR.get(this, :LEFT_FRAME), :jm_intValue, []) - JR.int32(p_angle)) < JR.int32(JR.call(JR.lget(f, :closestDirection), :jm_intValue, []) - JR.int32(p_angle))) do
            JR.lset(f, :closestDirection, JR.get(this, :LEFT_FRAME))
        end
        if (JR.int32(JR.call(JR.get(this, :RIGHT_FRAME), :jm_intValue, []) - JR.int32(p_angle)) < JR.int32(JR.call(JR.lget(f, :closestDirection), :jm_intValue, []) - JR.int32(p_angle))) do
            JR.lset(f, :closestDirection, JR.get(this, :RIGHT_FRAME))
        end
        throw({:jreturn, JR.call(JR.lget(f, :closestDirection), :jm_intValue, [])})
    end)
  end
end


