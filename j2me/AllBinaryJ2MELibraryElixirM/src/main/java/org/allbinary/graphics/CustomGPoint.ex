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

defmodule CustomGPoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GPoint
  def jparam_type(_), do: nil

def jstatic_NULL_CUSTOM_POINT(), do: JR.static_get(__MODULE__, :NULL_CUSTOM_POINT, fn -> CustomGPoint.jnew(0, 0, 0) end)
  def jstatic_set_NULL_CUSTOM_POINT(value), do: JR.static_put(__MODULE__, :NULL_CUSTOM_POINT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :cx, 0)
    JR.put(this, :cy, 0)
    JR.put(this, :cz, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jm_getInstance(p_point) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :point, p_point)
        throw({:jreturn, CustomGPoint.jnew(JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.lget(f, :point), :jm_getZ, []))})
    end)
  end


  def jm_getInstance3(p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jreturn, CustomGPoint.jnew(JR.lget(f, :x), JR.lget(f, :y), 3)})
    end)
  end

  def jm_getInstance3(a1, a2), do: JR.scall(GPoint, :jm_getInstance3, [a1, a2])


  def jnew(p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_x, p_y, p_z)
    this
  end

  def jinit(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        GPoint.jinit(this, JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :z))
        CustomGPoint.jinitfields(this)
    end)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
        JR.put(this, :cx, JR.lget(f, :x))
    end)
  end

  def jm_setX(this, a1), do: JR.scall(GPoint, :jm_setX, [this, a1])


  def jm_getX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cx)})
    end)
  end


  def jm_setY(this, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :y, p_y)
        JR.put(this, :cy, JR.lget(f, :y))
    end)
  end

  def jm_setY(this, a1), do: JR.scall(GPoint, :jm_setY, [this, a1])


  def jm_getY(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cy)})
    end)
  end


  def jm_setZ(this, p_z) when is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :z, p_z)
        JR.put(this, :cz, JR.lget(f, :z))
    end)
  end

  def jm_setZ(this, a1), do: JR.scall(GPoint, :jm_setZ, [this, a1])


  def jm_getZ(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cz)})
    end)
  end
end


