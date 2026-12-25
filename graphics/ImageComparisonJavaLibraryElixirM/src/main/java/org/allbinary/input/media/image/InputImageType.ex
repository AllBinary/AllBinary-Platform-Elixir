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
# package org.allbinary.input.media.image

defmodule InputImageType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_getAllAsVector, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_hashMap(), do: JR.static_get(__MODULE__, :hashMap, fn -> nil end)
  def jstatic_set_hashMap(value), do: JR.static_put(__MODULE__, :hashMap, value)
def jstatic_TYPE_VECTOR(), do: JR.static_get(__MODULE__, :TYPE_VECTOR, fn -> nil end)
  def jstatic_set_TYPE_VECTOR(value), do: JR.static_put(__MODULE__, :TYPE_VECTOR, value)
def jstatic_CAPTURE(), do: JR.static_get(__MODULE__, :CAPTURE, fn -> nil end)
  def jstatic_set_CAPTURE(value), do: JR.static_put(__MODULE__, :CAPTURE, value)
def jstatic_COMPARISON(), do: JR.static_get(__MODULE__, :COMPARISON, fn -> nil end)
  def jstatic_set_COMPARISON(value), do: JR.static_put(__MODULE__, :COMPARISON, value)
def jstatic_MOTION(), do: JR.static_get(__MODULE__, :MOTION, fn -> nil end)
  def jstatic_set_MOTION(value), do: JR.static_put(__MODULE__, :MOTION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashMap, fn -> jstatic_set_hashMap(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TYPE_VECTOR, fn -> jstatic_set_TYPE_VECTOR(BasicArrayListD.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CAPTURE, fn -> jstatic_set_CAPTURE(InputImageType.jnew("Capture", 0)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :COMPARISON, fn -> jstatic_set_COMPARISON(InputImageType.jnew("Comparison", 1)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MOTION, fn -> jstatic_set_MOTION(InputImageType.jnew("Motion", 2)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_name, p_index) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_index)
    this
  end

  def jinit(this, p_name, p_index) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.put(this, :index, p_index)
        JR.call(InputImageType.jstatic_TYPE_VECTOR(), :jm_add, [this])
        JR.call(InputImageType.jstatic_hashMap(), :jm_put, [JR.call(this, :jm_getName, []), this])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "ImageType: " <> JR.str(JR.call(this, :jm_getName, []))})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getInstance(p_imageTypeString) when (is_binary(p_imageTypeString) or is_nil(p_imageTypeString)) do
    JR.class_init(__MODULE__)
    JR.call(InputImageType.jstatic_hashMap(), :jm_get, [p_imageTypeString])
  end


  def jm_getAllAsVector() do
    JR.class_init(__MODULE__)
    InputImageType.jstatic_TYPE_VECTOR()
  end


  def jm_getIndex(this) do
    _ = this
    JR.get(this, :index)
  end
end


