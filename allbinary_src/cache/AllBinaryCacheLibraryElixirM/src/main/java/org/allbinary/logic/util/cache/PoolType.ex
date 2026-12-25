# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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

defmodule PoolType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :cacheType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_cacheType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cacheType)
    this
  end

  def jinit(this, p_cacheType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :cacheType, p_cacheType)
    end)
  end


  def jm_getCacheType(this) do
    _ = this
    JR.get(this, :cacheType)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_POOL_TYPE = "PoolType: "
        throw({:jreturn, JR.str(l_POOL_TYPE) <> JR.str(JR.call(JR.call(this, :jm_getCacheType, []), :jm_toString, []))})
    end)
  end
end


