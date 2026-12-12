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

defmodule GPoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_toStringStatic, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_POINT_LABEL(), do: JR.static_get(__MODULE__, :POINT_LABEL, fn -> "Point: " end)
  def jstatic_set_POINT_LABEL(value), do: JR.static_put(__MODULE__, :POINT_LABEL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :z, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jm_getInstance(p_point) do
    GPoint.jnew(JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, []), JR.call(p_point, :jm_getZ, []))
  end


  def jnew(p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_x, p_y, p_z)
    this
  end

  def jinit(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :x, p_x)
        JR.put(this, :y, p_y)
        JR.put(this, :z, p_z)
    end)
  end


  def jm_getX(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_getY(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_getZ(this) do
    _ = this
    JR.get(this, :z)
  end


  def jm_getRawX(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_getRawY(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_getRawZ(this) do
    _ = this
    JR.get(this, :z)
  end


  def jm_toString(this) do
    _ = this
    GPoint.jm_toStringStatic(JR.call(this, :jm_getX, []), JR.call(this, :jm_getY, []), JR.call(this, :jm_getZ, []))
  end


  def jm_toStringStatic(p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_positionStrings = PositionStrings.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [GPoint.jstatic_POINT_LABEL()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :X_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_x])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Y_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_y])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Z_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_z])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


