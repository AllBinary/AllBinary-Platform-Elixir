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

defmodule GyroSensorFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_allBinaryGyroSensor(), do: JR.static_get(__MODULE__, :allBinaryGyroSensor, fn -> nil end)
  def jstatic_set_allBinaryGyroSensor(value), do: JR.static_put(__MODULE__, :allBinaryGyroSensor, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :allBinaryGyroSensor, fn -> jstatic_set_allBinaryGyroSensor(AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GyroSensorFactory.jstatic_set_allBinaryGyroSensor(NoGyroSensor.jnew())
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GyroSensorFactory.jstatic_allBinaryGyroSensor()
  end
end


