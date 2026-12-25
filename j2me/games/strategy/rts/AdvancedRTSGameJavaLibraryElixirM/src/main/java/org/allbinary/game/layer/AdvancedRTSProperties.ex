# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

defmodule AdvancedRTSProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createPropertiesSimulated, 0), do: true
  def jstatic_method?(:jm_createProperties, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :shakeListener, nil)
    JR.put(this, :vibration, nil)
    JR.put(this, :duration, 0)
    JR.put(this, :waypointBehaviorBase, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jm_createPropertiesSimulated() do
    AdvancedRTSProperties.jnew(NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER(), AllBinaryNoVibration.jstatic_NO_VIBRATION(), 0, WaypointBehaviorBase.jnew())
  end


  def jm_createProperties() do
    AdvancedRTSProperties.jnew(ShakeAnimationListenerFactory.jm_getInstance(), AllBinaryVibration.jm_getInstance(), (JR.call(JR.call(JR.get(GameConfigurationCentral.jm_getInstance(), :VIBRATION), :jm_getValue, []), :jm_intValue, []) * 100), WaypointBehaviorBase.jnew())
  end


  def jnew(p_shakeListener, p_vibration, p_duration, p_waypointBehaviorBase) when is_integer(p_duration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_shakeListener, p_vibration, p_duration, p_waypointBehaviorBase)
    this
  end

  def jinit(this, p_shakeListener, p_vibration, p_duration, p_waypointBehaviorBase) when is_integer(p_duration) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :shakeListener, p_shakeListener)
        JR.rput(this, :vibration, p_vibration)
        JR.put(this, :duration, p_duration)
        JR.rput(this, :waypointBehaviorBase, p_waypointBehaviorBase)
    end)
  end
end


