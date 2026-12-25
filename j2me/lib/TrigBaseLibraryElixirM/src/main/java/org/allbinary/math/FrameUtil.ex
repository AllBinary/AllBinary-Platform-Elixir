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

defmodule FrameUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FrameUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FrameUtil.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getFrameForAngle(this, p_angle, p_angleIncrement) when is_integer(p_angle) and is_integer(p_angleIncrement) do
    _ = this
    JR.idiv(JR.call(this, :jm_adjustAngleToFrameAngle, [JR.int32(p_angle)]), p_angleIncrement)
  end


  def jm_getFrameAngle(this, p_frame, p_angleIncrement) when is_integer(p_frame) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frameAngle = JR.int32(JR.int32(p_angleIncrement * p_frame) - 90)
        throw({:jreturn, JR.call(this, :jm_adjustAngleToFrameAngle, [l_frameAngle])})
    end)
  end


  def jm_adjustAngleToFrameAngle(this, p_currentAngle) when is_integer(p_currentAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentAngle, p_currentAngle)
        l_angleFactory = AngleFactory.jm_getInstance()
        if (JR.lget(f, :currentAngle) > 359) do
            JR.lset(f, :currentAngle, (JR.int32(JR.lget(f, :currentAngle) - JR.int32(JR.get(l_angleFactory, :TOTAL_ANGLE)))))
            JR.jwhile(fn -> (JR.lget(f, :currentAngle) > 359) end, fn ->
                JR.lset(f, :currentAngle, (JR.int32(JR.lget(f, :currentAngle) - JR.int32(JR.get(l_angleFactory, :TOTAL_ANGLE)))))
            end)
        end
        if (JR.lget(f, :currentAngle) < 0) do
            JR.lset(f, :currentAngle, (JR.int32(JR.lget(f, :currentAngle) + JR.int32(JR.get(l_angleFactory, :TOTAL_ANGLE)))))
            JR.jwhile(fn -> (JR.lget(f, :currentAngle) < 0) end, fn ->
                JR.lset(f, :currentAngle, (JR.int32(JR.lget(f, :currentAngle) + JR.int32(JR.get(l_angleFactory, :TOTAL_ANGLE)))))
            end)
        end
        throw({:jreturn, JR.lget(f, :currentAngle)})
    end)
  end
end


