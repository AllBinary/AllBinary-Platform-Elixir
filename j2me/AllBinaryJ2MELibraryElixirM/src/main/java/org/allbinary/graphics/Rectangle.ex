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
# package org.allbinary.graphics

defmodule GameRectangle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPoint), do: GPoint
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :point, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_point, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_point, p_width, p_height)
    this
  end

  def jinit(this, p_point, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :point, p_point)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
    end)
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


  def jm_getMaxX(this) do
    _ = this
    JR.int32(JR.call(JR.get(this, :point), :jm_getX, []) + JR.get(this, :width))
  end


  def jm_getMaxY(this) do
    _ = this
    JR.int32(JR.call(JR.get(this, :point), :jm_getY, []) + JR.get(this, :height))
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_setWidth(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :width, p_width)
    end)
  end


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :height, p_height)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getPoint, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :WIDTH_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getWidth, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :HEIGHT_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getHeight, [])])
        JR.call(l_stringBuffer, :jm_append, [" MaxX: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMaxX, [])])
        JR.call(l_stringBuffer, :jm_append, [" MaxY: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMaxY, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


