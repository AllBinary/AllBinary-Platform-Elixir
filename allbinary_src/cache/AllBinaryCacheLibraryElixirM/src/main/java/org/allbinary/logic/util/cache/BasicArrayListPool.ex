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

defmodule BasicArrayListPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractArrayListPool
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: JObject
  def jparam_type(:jm_addAll), do: BasicArrayList
  def jparam_type(:jm_releaseUsedBackToPool), do: BasicArrayList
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
        BasicArrayListPool.jinitfields(this)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :buffers), :jm_clear, [])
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


  def jm_addAll(this, p_usedList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(p_usedList, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_anyType = JR.aget(JR.get(p_usedList, :objectArray), JR.lget(f, :index))
            JR.call(this, :jm_add, [l_anyType])
        end)
        JR.call(p_usedList, :jm_clear, [])
    end)
  end


  def jm_releaseUsedBackToPool(this, p_usedList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(p_usedList, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_list = JR.aget(JR.get(p_usedList, :objectArray), JR.lget(f, :index))
            if (JR.call(l_list, :jm_size, []) == 0) do
                JR.call(p_usedList, :jm_removeAt, [JR.lget(f, :index)])
                JR.call(this, :jm_add, [l_list])
            end
        end)
    end)
  end
end


