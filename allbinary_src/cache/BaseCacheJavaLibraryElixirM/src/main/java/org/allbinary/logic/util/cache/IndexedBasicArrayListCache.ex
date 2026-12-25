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

defmodule IndexedBasicArrayListCache do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseBasicArrayListCache
  def jinterfaces(), do: [CacheInterface]
  def jstatic_method?(:jm_createCache, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addObject), do: JObject
  def jparam_type(:jm_add), do: CacheableInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :size, 0)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :size, 0)
        JR.put(this, :index, 0)
    nil
  end


  def jm_createCache(p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = nil
        l_indexedBasicArrayListCache = IndexedBasicArrayListCache.jnew()
        JR.call(l_indexedBasicArrayListCache, :jm_init, [p_size])
        throw({:jreturn, l_indexedBasicArrayListCache})
    end)
  end

  def jm_createCache(a1), do: JR.scall(BaseBasicArrayListCache, :jm_createCache, [a1])


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseBasicArrayListCache.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :size) < p_size) do
            JR.call(JR.get(this, :list), :jm_ensureCapacity, [p_size])
            (jloop_n67259 = fn jloop_n67259, l_index ->
              if (l_index >= JR.get(this, :size)) do
                JR.call(this, :jm_addDefault, [])
                jloop_n67259.(jloop_n67259, JR.int32(l_index - 1))
              end
            end
            jloop_n67259.(jloop_n67259, JR.int32(p_size - 1)))
            JR.put(this, :size, p_size)
        end
    end)
  end

  def jm_init(this, a1), do: JR.scall(BaseBasicArrayListCache, :jm_init, [this, a1])


  def jm_getAt(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(JR.get(this, :list), :objectArray), p_index)
  end

  def jm_getAt(this, a1), do: JR.scall(BaseBasicArrayListCache, :jm_getAt, [this, a1])


  def jm_addDefault(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_anyType])
    end)
  end


  def jm_add(this, p_cacheableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_cacheableInterface])
    end)
  end


  def jm_addArray(this, p_cacheableInterfaces) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "No Imple")})
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :index, 0)
    end)
  end
end


