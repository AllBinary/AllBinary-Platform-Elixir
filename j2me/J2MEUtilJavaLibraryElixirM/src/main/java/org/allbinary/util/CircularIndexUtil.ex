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
# package org.allbinary.util

defmodule CircularIndexUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createInstance, 1), do: true
  def jstatic_method?(:jm_createInstanceAt, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_CIRCULAR_INDEX_UTIL(), do: JR.static_get(__MODULE__, :NULL_CIRCULAR_INDEX_UTIL, fn -> nil end)
  def jstatic_set_NULL_CIRCULAR_INDEX_UTIL(value), do: JR.static_put(__MODULE__, :NULL_CIRCULAR_INDEX_UTIL, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_CIRCULAR_INDEX_UTIL, fn -> jstatic_set_NULL_CIRCULAR_INDEX_UTIL(CircularIndexUtil.jnew(0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :index, 0)
    JR.put(this, :lastIndex, 0)
    JR.put(this, :size, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :index, 0)
        JR.put(this, :lastIndex, 0)
        JR.put(this, :size, 0)
    nil
  end


  def jnew(p_index, p_size) when is_integer(p_index) and is_integer(p_size) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_index, p_size)
    this
  end

  def jinit(this, p_index, p_size) when is_integer(p_index) and is_integer(p_size) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setSize, [p_size])
        JR.call(this, :jm_setIndex, [p_index])
    end)
  end


  def jm_next(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :index) >= JR.get(this, :lastIndex)) do
            JR.put(this, :index, 0)
        else
            JR.postinc(this, :index, 1, :int32)
        end
        throw({:jreturn, JR.get(this, :index)})
    end)
  end


  def jm_previous(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :index) < 1) do
            JR.put(this, :index, JR.get(this, :lastIndex))
        else
            JR.postinc(this, :index, -1, :int32)
        end
        throw({:jreturn, JR.get(this, :index)})
    end)
  end


  def jm_setIndex(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index > JR.get(this, :lastIndex)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :index, p_index)
    end)
  end


  def jm_getIndex(this) do
    _ = this
    JR.get(this, :index)
  end


  def jm_createInstance(p_max) when is_integer(p_max) do
    JR.class_init(__MODULE__)
    CircularIndexUtil.jnew(0, p_max)
  end


  def jm_createInstanceAt(p_index, p_max) when is_integer(p_index) and is_integer(p_max) do
    JR.class_init(__MODULE__)
    CircularIndexUtil.jnew(p_index, p_max)
  end


  def jm_setSize(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :size, p_size)
        JR.put(this, :lastIndex, JR.int32(p_size - 1))
        JR.put(this, :index, 0)
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.get(this, :size)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)]), :jm_appendint, [JR.get(this, :index)]), :jm_append, ["lastIndex: "]), :jm_appendint, [JR.get(this, :lastIndex)]), :jm_append, ["size: "]), :jm_appendint, [JR.get(this, :size)]), :jm_toString, [])})
    end)
  end
end


