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

defmodule SensorGameUpdateProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputSensor), do: AllBinarySensor
  def jparam_type(:jm_process), do: JObject
  def jparam_type(:jm_sendNotifications), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputSensor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_setInputSensor(this, p_inputSensor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputSensor, p_inputSensor)
    end)
  end


  def jm_getInputSensor(this) do
    _ = this
    JR.get(this, :inputSensor)
  end


  def jm_process(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_sendNotifications(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isAnySensor(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :inputSensor) == NoAllBinarySensor.jm_getInstance()) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_setNoSensors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GyroSensorFactory.jm_getInstance(), :jm_setCompleteMotionGestureInputEventListener, [NoCompleteMotionGestureInputEventListener.jm_getInstance()])
        JR.call(AccelerometerSensorFactory.jm_getInstance(), :jm_setCompleteMotionGestureInputEventListener, [NoCompleteMotionGestureInputEventListener.jm_getInstance()])
        JR.call(this, :jm_setInputSensor, [NoAllBinarySensor.jm_getInstance()])
    end)
  end
end


