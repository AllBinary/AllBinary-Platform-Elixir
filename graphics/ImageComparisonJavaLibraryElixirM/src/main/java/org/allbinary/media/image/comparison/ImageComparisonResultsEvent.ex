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
# package org.allbinary.media.image.comparison

defmodule ImageComparisonResultsEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageComparisonResult), do: ImageComparisonResult
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageComparisonResult, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_anyType, p_imageComparisonInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_imageComparisonInfo)
    this
  end

  def jinit(this, p_anyType, p_imageComparisonInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        ImageComparisonResultsEvent.jinitfields(this)
        JR.call(this, :jm_setImageComparisonResult, [p_imageComparisonInfo])
    end)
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


