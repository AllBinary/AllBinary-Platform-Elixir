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
# package org.allbinary.game.ag.ai

defmodule InputProbability do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INPUT_PROBABILITY(), do: JR.static_get(__MODULE__, :INPUT_PROBABILITY, fn -> nil end)
  def jstatic_set_INPUT_PROBABILITY(value), do: JR.static_put(__MODULE__, :INPUT_PROBABILITY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INPUT_PROBABILITY, fn -> jstatic_set_INPUT_PROBABILITY(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :likelyhoodIntegerArray, nil)
    JR.put(this, :repeatLikelyhoodIntegerArray, nil)
    JR.put(this, :max, 0)
    JR.put(this, :timeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_likelyhoodIntegerArray, p_repeatLikelyhoodIntegerArray, p_max, p_timeDelayHelper) when is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_likelyhoodIntegerArray, p_repeatLikelyhoodIntegerArray, p_max, p_timeDelayHelper)
    this
  end

  def jinit(this, p_likelyhoodIntegerArray, p_repeatLikelyhoodIntegerArray, p_max, p_timeDelayHelper) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :likelyhoodIntegerArray, p_likelyhoodIntegerArray)
        JR.rput(this, :repeatLikelyhoodIntegerArray, p_repeatLikelyhoodIntegerArray)
        JR.put(this, :max, p_max)
        JR.rput(this, :timeDelayHelper, p_timeDelayHelper)
    end)
  end


  def jm_getLikelyhoodIntegerArray(this) do
    _ = this
    JR.get(this, :likelyhoodIntegerArray)
  end


  def jm_getRepeatLikelyhoodIntegerArray(this) do
    _ = this
    JR.get(this, :repeatLikelyhoodIntegerArray)
  end


  def jm_getMax(this) do
    _ = this
    JR.get(this, :max)
  end


  def jm_getTimeDelayHelper(this) do
    _ = this
    JR.get(this, :timeDelayHelper)
  end


  def jm_toHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        JR.call(l_hashtable, :jm_put, [InputProbability.jstatic_INPUT_PROBABILITY(), this])
        throw({:jreturn, l_hashtable})
    end)
  end
end


