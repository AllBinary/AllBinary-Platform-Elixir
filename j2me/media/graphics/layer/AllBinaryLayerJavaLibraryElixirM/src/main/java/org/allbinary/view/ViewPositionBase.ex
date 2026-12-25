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
# package org.allbinary.view

defmodule ViewPositionBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GPoint
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllbinaryLayer), do: JObject
  def jparam_type(_), do: nil

def jstatic_NULL_VIEW_POSITION(), do: JR.static_get(__MODULE__, :NULL_VIEW_POSITION, fn -> nil end)
  def jstatic_set_NULL_VIEW_POSITION(value), do: JR.static_put(__MODULE__, :NULL_VIEW_POSITION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_VIEW_POSITION, fn -> jstatic_set_NULL_VIEW_POSITION(ViewPositionBase.jnew(0, 0, 0)) end)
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
        ViewPositionBase.jinitfields(this)
    end)
  end


  def jm_getX2(this) do
    _ = this
    JR.call(this, :jm_getX, [])
  end


  def jm_getY2(this) do
    _ = this
    JR.call(this, :jm_getY, [])
  end


  def jm_getZ2(this) do
    _ = this
    JR.call(this, :jm_getZ, [])
  end


  def jm_setAllbinaryLayer(this, p_allbinaryLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


