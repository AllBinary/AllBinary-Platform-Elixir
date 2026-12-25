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
# package org.allbinary.layer.event

defmodule ScrollMapEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType)
    this
  end

  def jinit(this, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        ScrollMapEvent.jinitfields(this)
    end)
  end


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
    end)
  end

  def jm_setDx(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setDx, [this, a1])


  def jm_getDx(this) do
    _ = this
    JR.get(this, :dx)
  end


  def jm_setDy(this, p_dy) when is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dy, p_dy)
    end)
  end

  def jm_setDy(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setDy, [this, a1])


  def jm_getDy(this) do
    _ = this
    JR.get(this, :dy)
  end


  def jm_setDxDy(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end

  def jm_setDxDy(this, a1, a2), do: JR.scall(AllBinaryEventObject, :jm_setDxDy, [this, a1, a2])
end


