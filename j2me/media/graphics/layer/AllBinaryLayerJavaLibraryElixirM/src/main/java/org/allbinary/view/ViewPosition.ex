# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule ViewPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ViewPositionBase
  def jstatic_method?(:jm_getInstanceD, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllbinaryLayer), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allbinaryLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :allbinaryLayer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
    nil
  end


  def jm_getInstanceD() do
    ViewPosition.jnew(0, 0, 0)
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
        ViewPositionBase.jinit(this, p_x, p_y, p_z)
        ViewPosition.jinitfields(this)
    end)
  end


  def jm_getX(this) do
    _ = this
    JR.call(JR.get(this, :allbinaryLayer), :jm_getXP, [])
  end


  def jm_getY(this) do
    _ = this
    JR.call(JR.get(this, :allbinaryLayer), :jm_getYP, [])
  end


  def jm_getZ(this) do
    _ = this
    JR.call(JR.get(this, :allbinaryLayer), :jm_getZP, [])
  end


  def jm_getX2(this) do
    _ = this
    JR.int32(JR.call(this, :jm_getX, []) + JR.call(JR.get(this, :allbinaryLayer), :jm_getWidth, []))
  end


  def jm_getY2(this) do
    _ = this
    JR.int32(JR.call(this, :jm_getY, []) + JR.call(JR.get(this, :allbinaryLayer), :jm_getHeight, []))
  end


  def jm_getZ2(this) do
    _ = this
    JR.int32((JR.int64(JR.call(this, :jm_getZ, []) + JR.call(JR.get(this, :allbinaryLayer), :jm_getDepth, []))))
  end


  def jm_setAllbinaryLayer(this, p_allbinaryLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allbinaryLayer, p_allbinaryLayer)
    end)
  end
end


