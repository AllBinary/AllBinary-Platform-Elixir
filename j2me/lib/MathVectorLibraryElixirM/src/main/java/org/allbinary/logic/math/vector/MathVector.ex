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
# package org.allbinary.logic.math.vector

defmodule MathVector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MathVectorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :magnitudeBasicDecimal, nil)
    JR.put(this, :direction, 0)
    JR.put(this, :resultBasicDecimal, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_magnitudeBasicDecimal, p_direction) when is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_magnitudeBasicDecimal, p_direction)
    this
  end

  def jinit(this, p_magnitudeBasicDecimal, p_direction) when is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :magnitudeBasicDecimal, p_magnitudeBasicDecimal)
        JR.put(this, :direction, p_direction)
    end)
  end


  def jm_getMagnitude(this) do
    _ = this
    JR.get(this, :magnitudeBasicDecimal)
  end


  def jm_getDirection(this) do
    _ = this
    JR.get(this, :direction)
  end


  def jm_getResult(this) do
    _ = this
    JR.get(this, :resultBasicDecimal)
  end
end


