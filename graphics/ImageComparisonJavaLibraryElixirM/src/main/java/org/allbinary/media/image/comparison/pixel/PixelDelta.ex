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
# package org.allbinary.media.image.comparison.pixel

defmodule PixelDelta do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CacheableInterface]
  def jstatic_method?(:jm_getKey, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPoint), do: GPoint
  def jparam_type(:jm_setColorDelta), do: ColorDelta
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :point, nil)
    JR.put(this, :colorDelta, nil)
    JR.put(this, :key, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_point, p_colorDelta) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_point, p_colorDelta)
    this
  end

  def jinit(this, p_point, p_colorDelta) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setPoint, [p_point])
        JR.call(this, :jm_setColorDelta, [p_colorDelta])
        JR.rput(this, :key, PixelDelta.jm_getKey(JR.call(this, :jm_getPoint, []), JR.call(this, :jm_getColorDelta, [])))
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :key)
  end


  def jm_getKey(p_point, p_colorDelta) do
    JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_point])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_append, [JR.call(JR.call(p_colorDelta, :jm_getKey, []), :jm_toString, [])]), :jm_toString, [])
  end


  def jm_getPoint(this) do
    _ = this
    JR.get(this, :point)
  end


  def jm_setPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :point, p_point)
    end)
  end


  def jm_getColorDelta(this) do
    _ = this
    JR.get(this, :colorDelta)
  end


  def jm_setColorDelta(this, p_colorDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorDelta, p_colorDelta)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["PixelDelta: Point: "]), :jm_append, [JR.call(JR.get(this, :point), :jm_toString, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.call(JR.get(this, :colorDelta), :jm_toString, [])]), :jm_toString, [])})
    end)
  end
end


