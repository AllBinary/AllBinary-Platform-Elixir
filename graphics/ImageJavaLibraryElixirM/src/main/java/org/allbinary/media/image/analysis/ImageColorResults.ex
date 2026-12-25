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

defmodule ImageColorResults do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setColorRange), do: ColorRange
  def jparam_type(:jm_setColorAverage), do: ColorAverage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :colorRange, nil)
    JR.put(this, :colorAverage, nil)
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
        JR.call(this, :jm_setColorRange, [ColorRange.jnew()])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMaxRed, [-1])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMaxGreen, [-1])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMaxBlue, [-1])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMinRed, [256])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMinGreen, [256])
        JR.call(JR.call(this, :jm_getColorRange, []), :jm_setMinBlue, [256])
        JR.call(this, :jm_setColorAverage, [ColorAverage.jnew()])
    end)
  end


  def jm_getColorRange(this) do
    _ = this
    JR.get(this, :colorRange)
  end


  def jm_setColorRange(this, p_colorRange) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorRange, p_colorRange)
    end)
  end


  def jm_getColorAverage(this) do
    _ = this
    JR.get(this, :colorAverage)
  end


  def jm_setColorAverage(this, p_colorAverage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAverage, p_colorAverage)
    end)
  end
end


