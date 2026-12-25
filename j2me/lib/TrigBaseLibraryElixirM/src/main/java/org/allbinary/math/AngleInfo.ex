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

defmodule AngleInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ANGLE(), do: "Angle: "
  def jstatic_set_ANGLE(value), do: JR.static_put(__MODULE__, :ANGLE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :angleIncrementInfo, nil)
    JR.put(this, :angle, 0)
    JR.put(this, :frameUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :angle, 0)
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
    nil
  end


  def jm_getInstance(p_angleIncrement) when is_integer(p_angleIncrement) do
    AngleInfo.jnew(JR.call(AngleIncrementInfoFactory.jm_getInstance(), :jm_getAt, [p_angleIncrement]))
  end


  def jnew(p_angleIncrementInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_angleIncrementInfo)
    this
  end

  def jinit(this, p_angleIncrementInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :angleIncrementInfo, p_angleIncrementInfo)
    end)
  end


  def jm_adjustAngle(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newAngle = JR.int32(JR.int32(JR.int32(JR.call(JR.get(this, :angleIncrementInfo), :jm_getAngleIncrement, [])) * p_frame) - 90)
        JR.call(this, :jm_setAngle, [JR.int16(JR.call(JR.get(this, :frameUtil), :jm_adjustAngleToFrameAngle, [l_newAngle]))])
    end)
  end


  def jm_getAngle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_setAngle(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angle, p_angle)
    end)
  end


  def jm_getAngleIncrementInfo(this) do
    _ = this
    JR.get(this, :angleIncrementInfo)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [AngleInfo.jstatic_ANGLE()])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :angle)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getAngleIncrementInfo, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


