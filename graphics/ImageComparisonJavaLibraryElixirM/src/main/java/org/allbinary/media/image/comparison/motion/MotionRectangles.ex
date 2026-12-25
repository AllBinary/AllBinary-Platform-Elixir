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
# package org.allbinary.media.image.comparison.motion

defmodule MotionRectangles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setVector), do: BasicArrayList
  def jparam_type(:jm_setImageComparisonResult), do: ImageComparisonResult
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :rectangleVector, nil)
    JR.put(this, :imageComparisonResult, nil)
    JR.put(this, :MAX_PIXEL_DISTANCE_THRESHOLD, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :MAX_PIXEL_DISTANCE_THRESHOLD, 2)
    nil
  end


  def jnew(p_name, p_imageComparisonResult) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_imageComparisonResult)
    this
  end

  def jinit(this, p_name, p_imageComparisonResult) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.call(this, :jm_setImageComparisonResult, [p_imageComparisonResult])
        JR.call(this, :jm_setVector, [BasicArrayListD.jnew()])
    end)
  end


  def jm_getVector(this) do
    _ = this
    JR.get(this, :rectangleVector)
  end


  def jm_setVector(this, p_rectangleVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangleVector, p_rectangleVector)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getImageComparisonResult(this) do
    _ = this
    JR.get(this, :imageComparisonResult)
  end


  def jm_setImageComparisonResult(this, p_imageComparisonResult) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageComparisonResult, p_imageComparisonResult)
    end)
  end
end


