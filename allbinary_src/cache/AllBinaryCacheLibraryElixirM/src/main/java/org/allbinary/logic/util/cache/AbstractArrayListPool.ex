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

defmodule AbstractArrayListPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PoolInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: JObject
  def jparam_type(:jm_add), do: CacheableInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :buffers, nil)
    JR.put(this, :cacheableInterfaceFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :buffers, BasicArrayListD.jnew())
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :cacheableInterfaceFactoryInterface, p_cacheableInterfaceFactoryInterface)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_remove(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_add(this, p_cacheableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :buffers), :jm_add, [p_cacheableInterface])
    end)
  end


  def jm_addArray(this, p_cacheableInterfaces) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n67387 = fn jloop_n67387, l_index ->
          if (l_index < JR.alength(p_cacheableInterfaces)) do
            JR.call(JR.get(this, :buffers), :jm_add, [JR.aget(p_cacheableInterfaces, l_index)])
            jloop_n67387.(jloop_n67387, JR.int32(l_index + 1))
          end
        end
        jloop_n67387.(jloop_n67387, 0))
    end)
  end
end


