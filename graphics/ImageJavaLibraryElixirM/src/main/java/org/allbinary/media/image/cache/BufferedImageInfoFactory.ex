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
# package org.allbinary.media.image.cache

defmodule BufferedImageInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_hashMap(), do: JR.static_get(__MODULE__, :hashMap, fn -> nil end)
  def jstatic_set_hashMap(value), do: JR.static_put(__MODULE__, :hashMap, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashMap, fn -> jstatic_set_hashMap(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    nil
  end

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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(p_width, p_height, p_type) when is_integer(p_width) and is_integer(p_height) and is_integer(p_type) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_stringbuffer = StringMaker.jnew()
        JR.call(l_stringbuffer, :jm_appendint, [p_width])
        JR.call(l_stringbuffer, :jm_appendint, [p_height])
        JR.call(l_stringbuffer, :jm_appendint, [p_type])
        l_key = JR.call(l_stringbuffer, :jm_toString, [])
        JR.lset(f, :bufferedImageInfo, JR.call(BufferedImageInfoFactory.jstatic_hashMap(), :jm_get, [l_key]))
        if (JR.lget(f, :bufferedImageInfo) == nil) do
            JR.lset(f, :bufferedImageInfo, BufferedImageInfo.jnew(p_width, p_height, p_type))
            JR.call(BufferedImageInfoFactory.jstatic_hashMap(), :jm_put, [l_key, JR.lget(f, :bufferedImageInfo)])
        end
        throw({:jreturn, JR.lget(f, :bufferedImageInfo)})
    end)
  end
end


