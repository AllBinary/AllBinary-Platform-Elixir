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

defmodule OrientationToGameKeyEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGyroSensor), do: AllBinaryOrientationSensor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allBinaryGyroSensor, nil)
    JR.put(this, :MIN, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :MIN, 15)
    nil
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
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(SensorFeatureFactory.jm_getInstance(), :NO_ORIENTATION)]) do
            JR.rput(this, :allBinaryGyroSensor, NoGyroSensor.jnew())
        else
            throw({:jexception, JR.exception("Exception", "Not Such Feature")})
        end
    end)
  end


  def jm_setAllBinaryGyroSensor(this, p_allBinaryGyroSensor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryGyroSensor, p_allBinaryGyroSensor)
    end)
  end


  def jm_getAllBinaryGyroSensor(this) do
    _ = this
    JR.get(this, :allBinaryGyroSensor)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_updateGameKeyEvents(this, p_orientation, p_yaw, p_pitch, p_roll) when is_integer(p_yaw) and is_integer(p_pitch) and is_integer(p_roll) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


