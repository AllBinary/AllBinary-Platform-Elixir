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
# package org.allbinary.physics.movement

defmodule XYOscillateVelocityMovement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicConstantVelocityMovement
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :oscillateMin, 0)
    JR.put(this, :oscillateMax, 0)
    JR.put(this, :oscillate, 0)
    JR.put(this, :oscillatePositive, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_speedBasicDecimal, p_oscillateMin, p_oscillateMax) when is_integer(p_oscillateMin) and is_integer(p_oscillateMax) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_speedBasicDecimal, p_oscillateMin, p_oscillateMax)
    this
  end

  def jinit(this, p_speedBasicDecimal, p_oscillateMin, p_oscillateMax) when is_integer(p_oscillateMin) and is_integer(p_oscillateMax) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicConstantVelocityMovement.jinit(this, p_speedBasicDecimal, VelocityProperties.jnew(JR.int32(JR.call(p_speedBasicDecimal, :jm_getUnscaled, [])), JR.int32(JR.call(p_speedBasicDecimal, :jm_getUnscaled, []))))
        XYOscillateVelocityMovement.jinitfields(this)
        JR.put(this, :oscillateMin, p_oscillateMin)
        JR.put(this, :oscillateMax, p_oscillateMax)
    end)
  end


  def jm_process(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicConstantVelocityMovement, :jm_process, [this, p_layer])
        if (JR.get(this, :oscillate) < JR.get(this, :oscillateMin)) do
            JR.put(this, :oscillatePositive, true)
            JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_addint, [3000])
        else
            if (JR.get(this, :oscillate) > JR.get(this, :oscillateMax)) do
            JR.put(this, :oscillatePositive, false)
            JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_subtractint, [3000])
        end
        end
        if JR.get(this, :oscillatePositive) do
            JR.postinc(this, :oscillate, 1, :int32)
            JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addint, [5000])
        else
            JR.postinc(this, :oscillate, -1, :int32)
            JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_subtractint, [5000])
        end
    end)
  end
end


