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
# package org.allbinary.logic.util.cache

defmodule CachePolicy do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :maxTime, 0)
    JR.put(this, :maxSize, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_name, p_maxTime, p_maxSize) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_maxTime) and is_integer(p_maxSize) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_maxTime, p_maxSize)
    this
  end

  def jinit(this, p_name, p_maxTime, p_maxSize) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_maxTime) and is_integer(p_maxSize) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.call(this, :jm_setMaxTime, [p_maxTime])
        JR.call(this, :jm_setMaxSize, [p_maxSize])
    end)
  end


  def jm_getMaxTime(this) do
    _ = this
    JR.get(this, :maxTime)
  end


  def jm_setMaxTime(this, p_maxTime) when is_integer(p_maxTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxTime, p_maxTime)
    end)
  end


  def jm_getMaxSize(this) do
    _ = this
    JR.get(this, :maxSize)
  end


  def jm_setMaxSize(this, p_maxSize) when is_integer(p_maxSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxSize, p_maxSize)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


