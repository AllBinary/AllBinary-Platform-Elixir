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
# package org.allbinary.vector

defmodule VectorInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :points, nil)
    JR.put(this, :totalFrames, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_width, p_height, p_points, p_totalFrames) when is_integer(p_width) and is_integer(p_height) and is_integer(p_totalFrames) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_points, p_totalFrames)
    this
  end

  def jinit(this, p_width, p_height, p_points, p_totalFrames) when is_integer(p_width) and is_integer(p_height) and is_integer(p_totalFrames) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.rput(this, :points, p_points)
        JR.put(this, :totalFrames, p_totalFrames)
    end)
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


  def jm_getPoints(this) do
    _ = this
    JR.get(this, :points)
  end


  def jm_setPoints(this, p_points) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :points, p_points)
    end)
  end


  def jm_getTotalFrames(this) do
    _ = this
    JR.get(this, :totalFrames)
  end


  def jm_setTotalFrames(this, p_totalFrames) when is_integer(p_totalFrames) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalFrames, p_totalFrames)
    end)
  end
end


