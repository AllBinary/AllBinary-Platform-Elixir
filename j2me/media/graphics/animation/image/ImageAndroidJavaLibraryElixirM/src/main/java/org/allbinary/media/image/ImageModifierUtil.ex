# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

defmodule ImageModifierUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paint, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :paint, Paint.jnew(Paint.jstatic_ANTI_ALIAS_FLAG()))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstanceOrCreate() do
    ImageModifierUtil.jnew()
  end


  def jm_setColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paint), :jm_setColorFilter, [PorterDuffColorFilter.jnew(JR.call(p_basicColor, :jm_intValue, []), JR.get(PorterDuff.jstatic_Mode(), :SRC_IN))])
    end)
  end


  def jm_changeColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paint), :jm_setColorFilter, [PorterDuffColorFilter.jnew(JR.call(p_basicColor, :jm_intValue, []), JR.get(PorterDuff.jstatic_Mode(), :SRC_IN))])
    end)
  end


  def jm_setAlpha(this, p_originalImage, p_image, p_imageIndex, p_alphaInt) when is_integer(p_imageIndex) and is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_alphaInt != JR.call(JR.get(this, :paint), :jm_getAlpha, [])) do
            JR.call(JR.get(this, :paint), :jm_setAlpha, [p_alphaInt])
        end
    end)
  end


  def jm_getImageArray(this, p_originalImageArray) do
    _ = this
    p_originalImageArray
  end


  def jm_handleImage(this, p_imageArray, p_index, p_image) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


