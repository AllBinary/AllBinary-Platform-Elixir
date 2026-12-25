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

defmodule ImageColorRangeResults do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setColorRangeInterface), do: ColorRangeInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :colorRangeInterface, nil)
    JR.put(this, :matchingPixelsChecked, 0)
    JR.put(this, :totalPixelsChecked, 0)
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
        JR.call(this, :jm_setColorRangeInterface, [ColorRange.jnew()])
    end)
  end


  def jm_getColorRangeInterface(this) do
    _ = this
    JR.get(this, :colorRangeInterface)
  end


  def jm_setColorRangeInterface(this, p_colorRangeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorRangeInterface, p_colorRangeInterface)
    end)
  end


  def jm_getMatchingPixelsChecked(this) do
    _ = this
    JR.get(this, :matchingPixelsChecked)
  end


  def jm_setMatchingPixelsChecked(this, p_matchingPixelsChecked) when is_integer(p_matchingPixelsChecked) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :matchingPixelsChecked, p_matchingPixelsChecked)
    end)
  end


  def jm_addMatchingPixelsChecked(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :matchingPixelsChecked, 1, :int64)
    end)
  end


  def jm_getTotalPixelsChecked(this) do
    _ = this
    JR.get(this, :totalPixelsChecked)
  end


  def jm_addTotalPixelsChecked(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :totalPixelsChecked, 1, :int64)
    end)
  end


  def jm_setTotalPixelsChecked(this, p_totalPixelsChecked) when is_integer(p_totalPixelsChecked) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalPixelsChecked, p_totalPixelsChecked)
    end)
  end


  def jm_getPercent(this) do
    _ = this
    JR.f32((JR.fdiv(JR.f32(JR.call(this, :jm_getMatchingPixelsChecked, [])), JR.f32(JR.call(this, :jm_getTotalPixelsChecked, [])))))
  end
end


