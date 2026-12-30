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

defmodule BaseCircularPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: AllBinaryObjectFactoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :OBJECT_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL())
        JR.rput(this, :OBJECT_ARRAY, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT_ARRAY))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getNextInstance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_anyType = JR.aget(JR.get(this, :OBJECT_ARRAY), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
            JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
            throw({:jreturn, l_anyType})
        end)
    end)
  end


  def jm_init(this, p_allBinaryObjectFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [0])
        l_size = JR.call(JR.get(this, :circularIndexUtil), :jm_getSize, [])
        (jloop_n66818 = fn jloop_n66818, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :OBJECT_ARRAY), l_index, JR.call(p_allBinaryObjectFactoryInterface, :jm_getInstance, []))
            jloop_n66818.(jloop_n66818, JR.int32(l_index + 1))
          end
        end
        jloop_n66818.(jloop_n66818, 0))
    end)
  end


  def jm_getInstance(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(this, :OBJECT_ARRAY), p_index)
  end
end


