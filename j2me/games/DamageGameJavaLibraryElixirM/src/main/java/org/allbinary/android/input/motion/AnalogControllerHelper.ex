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
# package org.allbinary.android.input.motion

defmodule AnalogControllerHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :reduceTimeFactor, 0)
    JR.put(this, :SCALE_VALUE, 0)
    JR.put(this, :rightTimeElapsedHelper, nil)
    JR.put(this, :leftTimeElapsedHelper, nil)
    JR.put(this, :downTimeElapsedHelper, nil)
    JR.put(this, :upTimeElapsedHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :SCALE_VALUE, JR.get(AnalogControllerConfigurationFactory.jm_getInstance(), :SCALE_VALUE))
        JR.rput(this, :rightTimeElapsedHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :leftTimeElapsedHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :downTimeElapsedHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :upTimeElapsedHelper, TimeDelayHelper.jnew(0))
    nil
  end


  def jnew(p_reduceTimeFactor) when is_integer(p_reduceTimeFactor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_reduceTimeFactor)
    this
  end

  def jinit(this, p_reduceTimeFactor) when is_integer(p_reduceTimeFactor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :reduceTimeFactor, p_reduceTimeFactor)
    end)
  end


  def jm_right(this, p_collidableDestroyableDamageableLayer, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :rightTimeElapsedHelper), :delay, (Bitwise.bsr((JR.int32(JR.get(this, :SCALE_VALUE) - p_xAnalogValue)), Bitwise.band(JR.get(this, :reduceTimeFactor), 31))))
        if JR.call(JR.get(this, :rightTimeElapsedHelper), :jm_isTimeTNT, []) do
            JR.call(p_collidableDestroyableDamageableLayer, :jm_right, [])
        end
    end)
  end


  def jm_left(this, p_collidableDestroyableDamageableLayer, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :leftTimeElapsedHelper), :delay, (Bitwise.bsr((JR.int32(JR.get(this, :SCALE_VALUE) + p_xAnalogValue)), Bitwise.band(JR.get(this, :reduceTimeFactor), 31))))
        if JR.call(JR.get(this, :leftTimeElapsedHelper), :jm_isTimeTNT, []) do
            JR.call(p_collidableDestroyableDamageableLayer, :jm_left, [])
        end
    end)
  end


  def jm_up(this, p_collidableDestroyableDamageableLayer, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :upTimeElapsedHelper), :delay, (Bitwise.bsr((JR.int32(JR.get(this, :SCALE_VALUE) - p_xAnalogValue)), Bitwise.band(JR.get(this, :reduceTimeFactor), 31))))
        if JR.call(JR.get(this, :upTimeElapsedHelper), :jm_isTimeTNT, []) do
            JR.call(p_collidableDestroyableDamageableLayer, :jm_up, [])
        end
    end)
  end


  def jm_down(this, p_collidableDestroyableDamageableLayer, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :downTimeElapsedHelper), :delay, (Bitwise.bsr((JR.int32(JR.get(this, :SCALE_VALUE) + p_xAnalogValue)), Bitwise.band(JR.get(this, :reduceTimeFactor), 31))))
        if JR.call(JR.get(this, :downTimeElapsedHelper), :jm_isTimeTNT, []) do
            JR.call(p_collidableDestroyableDamageableLayer, :jm_down, [])
        end
    end)
  end
end


