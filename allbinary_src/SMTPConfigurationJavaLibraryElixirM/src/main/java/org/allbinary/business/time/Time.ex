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
# package org.allbinary.business.time

defmodule Time do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :timeLong, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_time) when is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_time)
    this
  end

  def jnew(p_time) when (is_binary(p_time) or is_nil(p_time)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_time)
    this
  end

  def jinit(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :timeLong, p_time)
    end)
  end

  def jinit(this, p_time) when (is_binary(p_time) or is_nil(p_time)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :timeLong, p_time)
    end)
  end
  def jctors_1(), do: [{:jctor_N65995, [String]}, {:jctor_N66080, [nil]}]


  def jctor_N65995(this, p_time) when (is_binary(p_time) or is_nil(p_time)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :timeLong, p_time)
    end)
  end

  def jctor_N66080(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :timeLong, p_time)
    end)
  end



  def jm_getLong(this) do
    _ = this
    JR.get(this, :timeLong)
  end


  def jm_getlong(this) do
    _ = this
    JR.call(JR.get(this, :timeLong), :jm_longValue, [])
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getLong, []), :jm_toString, [])
  end
end


