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

  def jrc(), do: 1
  def jsuper(), do: GPoint
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_getInstance3, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_CUSTOM_POINT(), do: JR.static_get(__MODULE__, :NULL_CUSTOM_POINT, fn -> nil end)
  def jstatic_set_NULL_CUSTOM_POINT(value), do: JR.static_put(__MODULE__, :NULL_CUSTOM_POINT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_CUSTOM_POINT, fn -> jstatic_set_NULL_CUSTOM_POINT(CustomGPoint.jnew(0, 0, 0)) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    CustomGPoint.jnew(JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, []), JR.call(p_point, :jm_getZ, []))
  end


  def jm_getInstance3(p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.class_init(__MODULE__)
    CustomGPoint.jnew(p_x, p_y, 3)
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
        GPoint.jinit(this, p_x, p_y, p_z)
        CustomGPoint.jinitfields(this)
    end)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :cx, p_x)
    end)
  end

  def jm_setX(this, a1), do: JR.scall(GPoint, :jm_setX, [this, a1])


  def jm_getX(this) do
    _ = this
    JR.get(this, :cx)
  end


  def jm_setY(this, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :cy, p_y)
    end)
  end

  def jm_setY(this, a1), do: JR.scall(GPoint, :jm_setY, [this, a1])


  def jm_getY(this) do
    _ = this
    JR.get(this, :cy)
  end


  def jm_setZ(this, p_z) when is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :cz, p_z)
    end)
  end

  def jm_setZ(this, a1), do: JR.scall(GPoint, :jm_setZ, [this, a1])


  def jm_getZ(this) do
    _ = this
    JR.get(this, :cz)
  end
end


