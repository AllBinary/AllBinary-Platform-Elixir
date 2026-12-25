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
# package org.allbinary.game.configuration.feature

defmodule SensorFeatureFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SensorFeatureFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NO_ORIENTATION, nil)
    JR.put(this, :ORIENTATION_SENSORS, nil)
    JR.put(this, :SIMULATED_ORIENTATION_SENSORS, nil)
    JR.put(this, :YAW, nil)
    JR.put(this, :YAW_MINUS_RIGHT_PLUS_LEFT, nil)
    JR.put(this, :YAW_MINUS_LEFT_PLUS_RIGHT, nil)
    JR.put(this, :PITCH, nil)
    JR.put(this, :ROLL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NO_ORIENTATION, SensorFeature.jnew("No Orientation"))
        JR.rput(this, :ORIENTATION_SENSORS, SensorFeature.jnew("Orientation Sensors"))
        JR.rput(this, :SIMULATED_ORIENTATION_SENSORS, SensorFeature.jnew("Simulated Orientation Sensors"))
        JR.rput(this, :YAW, SensorFeature.jnew("Yaw"))
        JR.rput(this, :YAW_MINUS_RIGHT_PLUS_LEFT, SensorFeature.jnew("Yaw -Right +Left"))
        JR.rput(this, :YAW_MINUS_LEFT_PLUS_RIGHT, SensorFeature.jnew("Yaw -Left +Right "))
        JR.rput(this, :PITCH, SensorFeature.jnew("Pitch"))
        JR.rput(this, :ROLL, SensorFeature.jnew("Roll"))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SensorFeatureFactory.jstatic_instance()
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
end


