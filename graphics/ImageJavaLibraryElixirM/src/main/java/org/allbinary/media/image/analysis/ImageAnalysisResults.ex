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
# package org.allbinary.media.image.analysis

defmodule ImageAnalysisResults do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageColorRangeResults), do: ImageColorRangeResults
  def jparam_type(:jm_setImageColorResults), do: ImageColorResults
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageColorRangeResults, nil)
    JR.put(this, :imageColorResults, nil)
    JR.put(this, :averageAmbientLevel, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageColorRangeResults, ImageColorRangeResults.jnew())
        JR.rput(this, :imageColorResults, ImageColorResults.jnew())
    end)
  end


  def jm_getImageColorRangeResults(this) do
    _ = this
    JR.get(this, :imageColorRangeResults)
  end


  def jm_setImageColorRangeResults(this, p_imageColorRangeResults) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageColorRangeResults, p_imageColorRangeResults)
    end)
  end


  def jm_getAverageAmbientLevel(this) do
    _ = this
    JR.get(this, :averageAmbientLevel)
  end


  def jm_setAverageAmbientLevel(this, p_averageAmbientLevel) when is_number(p_averageAmbientLevel) do
    p_averageAmbientLevel = JR.f32(p_averageAmbientLevel)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :averageAmbientLevel, p_averageAmbientLevel)
    end)
  end


  def jm_getImageColorResults(this) do
    _ = this
    JR.get(this, :imageColorResults)
  end


  def jm_setImageColorResults(this, p_imageColorResults) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageColorResults, p_imageColorResults)
    end)
  end
end


