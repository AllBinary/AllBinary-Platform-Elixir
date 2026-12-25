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
# package org.allbinary.logic.control.contraints.size

defmodule TwoDimensionalConstraint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TwoDimensionalConstraintInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setHeight), do: SizeConstraintInterface
  def jparam_type(:jm_setWidth), do: SizeConstraintInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :widthSizeConstraintInterface, nil)
    JR.put(this, :heightSizeConstraintInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :heightSizeConstraintInterface)
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :widthSizeConstraintInterface)
  end


  def jm_setHeight(this, p_heightSizeConstraintInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :heightSizeConstraintInterface, p_heightSizeConstraintInterface)
    end)
  end


  def jm_setWidth(this, p_widthSizeConstraintInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :widthSizeConstraintInterface, p_widthSizeConstraintInterface)
    end)
  end
end


