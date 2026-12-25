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
# package org.allbinary.game.ag.layer.hud.basic.time

defmodule HudTimer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :startTime, 0)
    JR.put(this, :hundredthTime, 0)
    JR.put(this, :maxTime, 0)
    JR.put(this, :modifier, 0)
    JR.put(this, :hundrethsString, nil)
    JR.put(this, :totalDigits, 0)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :MAX, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :startTime, -1)
        
        
        
        JR.rput(this, :hundrethsString, JR.get(PrimitiveLongSingleton.jm_getInstance(), :ZERO))
        JR.put(this, :totalDigits, 1)
        
        JR.rput(this, :MAX, JR.afrom([?L, ?O, ?L]))
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
    nil
  end


  def jnew(p_maxTime) when is_integer(p_maxTime) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxTime)
    this
  end

  def jinit(this, p_maxTime) when is_integer(p_maxTime) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(p_maxTime))
        JR.put(this, :maxTime, p_maxTime)
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hundredthTime, 0)
        JR.put(this, :startTime, JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime))
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :hundredthTime)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_lastLowerTime = JR.get(this, :hundredthTime)
        JR.lset(f, :currentTime, (((JR.add(JR.get(this, :modifier), JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime))) - JR.get(this, :startTime))))
        if (JR.lget(f, :currentTime) < 0) do
            JR.lset(f, :currentTime, 0)
        end
        JR.put(this, :hundredthTime, div(JR.lget(f, :currentTime), 100))
        if (JR.get(this, :hundredthTime) >= JR.get(this, :maxTime)) do
            if (JR.get(this, :startTime) > 0) do
                JR.rput(this, :hundrethsString, JR.get(this, :MAX))
            end
        else
            if (l_lastLowerTime != JR.get(this, :hundredthTime)) do
            JR.rput(this, :hundrethsString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.int32(JR.get(this, :hundredthTime))]))
            JR.put(this, :totalDigits, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
        end
        end
    end)
  end


  def jm_reduce(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :modifier, JR.int64(JR.get(this, :modifier) - p_value))
    end)
  end


  def jm_add(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :modifier, JR.int64(JR.get(this, :modifier) + p_value))
    end)
  end


  def jm_getTimeChars(this) do
    _ = this
    JR.get(this, :hundrethsString)
  end


  def jm_getCurrentTotalDigits(this) do
    _ = this
    JR.get(this, :totalDigits)
  end
end


