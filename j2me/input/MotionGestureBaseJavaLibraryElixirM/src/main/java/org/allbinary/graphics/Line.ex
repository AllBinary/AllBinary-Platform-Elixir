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

defmodule Line do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setP1), do: GPoint
  def jparam_type(:jm_setP2), do: GPoint
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :p1, nil)
    JR.put(this, :p2, nil)
    JR.put(this, :deltaX, 0.0)
    JR.put(this, :deltaY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_p1, p_p2) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_p1, p_p2)
    this
  end

  def jinit(this, p_p1, p_p2) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :p1, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.rput(this, :p2, JR.get(this, :p1))
        JR.call(this, :jm_setP1, [p_p1])
        JR.call(this, :jm_setP2, [p_p2])
    end)
  end


  def jm_getGradient(this) do
    _ = this
    JR.fdiv(JR.call(this, :jm_getDeltaY, []), JR.call(this, :jm_getDeltaX, []))
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :deltaX, ((JR.call(JR.call(this, :jm_getP1, []), :jm_getX, []) * 1.0) - (JR.call(JR.call(this, :jm_getP2, []), :jm_getX, []) * 1.0)))
        JR.put(this, :deltaY, ((JR.call(JR.call(this, :jm_getP1, []), :jm_getY, []) * 1.0) - (JR.call(JR.call(this, :jm_getP2, []), :jm_getY, []) * 1.0)))
    end)
  end


  def jm_getDeltaX(this) do
    _ = this
    JR.get(this, :deltaX)
  end


  def jm_getDeltaY(this) do
    _ = this
    JR.get(this, :deltaY)
  end


  def jm_getP1(this) do
    _ = this
    JR.get(this, :p1)
  end


  def jm_getP2(this) do
    _ = this
    JR.get(this, :p2)
  end


  def jm_setP1(this, p_p1) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :p1, p_p1)
        __MODULE__.jm_update(this)
    end)
  end


  def jm_setP2(this, p_p2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :p2, p_p2)
        __MODULE__.jm_update(this)
    end)
  end
end


