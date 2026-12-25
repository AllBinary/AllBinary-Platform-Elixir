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

defmodule BasicArrayListResetablePool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractArrayListPool
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_cacheableInterfaceFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cacheableInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_cacheableInterfaceFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbstractArrayListPool.jinit(this, p_cacheableInterfaceFactoryInterface)
        BasicArrayListResetablePool.jinitfields(this)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_remove(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :buffers), :jm_size, [])
        if (l_size > 0) do
            throw({:jreturn, JR.call(JR.get(this, :buffers), :jm_removeAt, [JR.int32(l_size - 1)])})
        else
            throw({:jreturn, JR.call(JR.get(this, :cacheableInterfaceFactoryInterface), :jm_getInstance, [p_key])})
        end
    end)
  end
end


