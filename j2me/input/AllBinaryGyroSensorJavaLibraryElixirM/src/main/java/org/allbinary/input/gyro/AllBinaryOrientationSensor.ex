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
# package org.allbinary.input.gyro

defmodule AllBinaryOrientationSensor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinarySensor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCompleteMotionGestureInputEventListener), do: CompleteMotionGestureInputEventListenerInterface
  def jparam_type(_), do: nil

def jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR(), do: JR.static_get(__MODULE__, :NULL_ALLBINARY_ORIENTATION_SENSOR, fn -> nil end)
  def jstatic_set_NULL_ALLBINARY_ORIENTATION_SENSOR(value), do: JR.static_put(__MODULE__, :NULL_ALLBINARY_ORIENTATION_SENSOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ALLBINARY_ORIENTATION_SENSOR, fn -> jstatic_set_NULL_ALLBINARY_ORIENTATION_SENSOR(AllBinaryOrientationSensor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :sensorDataFloatArray, nil)
    JR.put(this, :listener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :sensorDataFloatArray, PrimitiveFloatUtil.jm_getArrayInstance())
        JR.rput(this, :listener, NoCompleteMotionGestureInputEventListener.jm_getInstance())
    nil
  end


  def jm_setCompleteMotionGestureInputEventListener(this, p_completeMotionGestureInputEventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :listener, p_completeMotionGestureInputEventListenerInterface)
    end)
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
      AllBinarySensor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getOrientation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end
end


