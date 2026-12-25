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
# package org.allbinary.media.image.comparison.color

defmodule ColorDelta do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CacheableInterface]
  def jstatic_method?(:jm_getKey, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rgb1, 0)
    JR.put(this, :rgb2, 0)
    JR.put(this, :key, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_rgb1, p_rgb2) when is_integer(p_rgb1) and is_integer(p_rgb2) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rgb1, p_rgb2)
    this
  end

  def jinit(this, p_rgb1, p_rgb2) when is_integer(p_rgb1) and is_integer(p_rgb2) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRgb1, [p_rgb1])
        JR.call(this, :jm_setRgb2, [p_rgb2])
        JR.rput(this, :key, ColorDelta.jm_getKey(p_rgb1, p_rgb2))
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :key)
  end


  def jm_getKey(p_rgb1, p_rgb2) when is_integer(p_rgb1) and is_integer(p_rgb2) do
    JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.str(p_rgb1)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_append, [JR.str(p_rgb2)]), :jm_toString, [])
  end


  def jm_getRgb1(this) do
    _ = this
    JR.get(this, :rgb1)
  end


  def jm_setRgb1(this, p_rgb1) when is_integer(p_rgb1) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rgb1, p_rgb1)
    end)
  end


  def jm_getRgb2(this) do
    _ = this
    JR.get(this, :rgb2)
  end


  def jm_setRgb2(this, p_rgb2) when is_integer(p_rgb2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rgb2, p_rgb2)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["ColorDelta: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getKey, [])])]), :jm_append, [" RGB1: "]), :jm_appendint, [JR.call(this, :jm_getRgb1, [])]), :jm_append, [" RGB2: "]), :jm_appendint, [JR.call(this, :jm_getRgb2, [])]), :jm_toString, [])})
    end)
  end
end


