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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> SensorFeatureFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :NO_ORIENTATION, SensorFeature.jnew("No Orientation"))
        JR.put(this, :ORIENTATION_SENSORS, SensorFeature.jnew("Orientation Sensors"))
        JR.put(this, :SIMULATED_ORIENTATION_SENSORS, SensorFeature.jnew("Simulated Orientation Sensors"))
        JR.put(this, :YAW, SensorFeature.jnew("Yaw"))
        JR.put(this, :YAW_MINUS_RIGHT_PLUS_LEFT, SensorFeature.jnew("Yaw -Right +Left"))
        JR.put(this, :YAW_MINUS_LEFT_PLUS_RIGHT, SensorFeature.jnew("Yaw -Left +Right "))
        JR.put(this, :PITCH, SensorFeature.jnew("Pitch"))
        JR.put(this, :ROLL, SensorFeature.jnew("Roll"))
    nil
  end


  def jm_getInstance() do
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


