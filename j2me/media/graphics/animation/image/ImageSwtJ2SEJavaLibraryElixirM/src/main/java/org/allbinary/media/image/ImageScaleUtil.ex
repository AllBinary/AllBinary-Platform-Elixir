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
# package org.allbinary.media.image

defmodule ImageScaleUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageScaleUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageCopyUtil, nil)
    JR.put(this, :gameFeatureFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :NO_COPY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.rput(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :NO_COPY, "SWT should not copy images after initial loading as the alpha is not honored")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageScaleUtil.jstatic_instance()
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
        nil
    end)
  end


  def jm_createImage2(this, p_imageCache, p_originalImage, p_scaleNominatorX, p_scaleDenominatorX, p_scaleNominatorY, p_scaleDenominatorY, p_cached) when is_number(p_scaleNominatorX) and is_number(p_scaleDenominatorX) and is_number(p_scaleNominatorY) and is_number(p_scaleDenominatorY) and is_boolean(p_cached) do
    p_scaleNominatorX = JR.f32(p_scaleNominatorX)
    p_scaleDenominatorX = JR.f32(p_scaleDenominatorX)
    p_scaleNominatorY = JR.f32(p_scaleNominatorY)
    p_scaleDenominatorY = JR.f32(p_scaleDenominatorY)
    _ = this
    JR.call(this, :jm_createImage3, [p_imageCache, p_originalImage, p_scaleNominatorX, p_scaleDenominatorX, p_scaleNominatorY, p_scaleDenominatorY, p_cached, true])
  end


  def jm_createImage3(this, p_imageCache, p_originalImage, p_scaleNominatorX, p_scaleDenominatorX, p_scaleNominatorY, p_scaleDenominatorY, p_cached, p_mutable) when is_number(p_scaleNominatorX) and is_number(p_scaleDenominatorX) and is_number(p_scaleNominatorY) and is_number(p_scaleDenominatorY) and is_boolean(p_cached) and is_boolean(p_mutable) do
    p_scaleNominatorX = JR.f32(p_scaleNominatorX)
    p_scaleDenominatorX = JR.f32(p_scaleDenominatorX)
    p_scaleNominatorY = JR.f32(p_scaleNominatorY)
    p_scaleDenominatorY = JR.f32(p_scaleDenominatorY)
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_originalImage})
        end
        l_width = JR.call(p_originalImage, :jm_getWidth, [])
        l_height = JR.call(p_originalImage, :jm_getHeight, [])
        l_scaleX = JR.f32(JR.fdiv(p_scaleNominatorX, p_scaleDenominatorX))
        l_scaleY = JR.f32(JR.fdiv(p_scaleNominatorY, p_scaleDenominatorY))
        l_scaledImage = JR.call(JR.get(this, :imageCopyUtil), :jm_createImageWH, [p_originalImage, JR.int32(JR.d2i(((l_scaleX * JR.i2f(l_width))))), JR.int32(JR.d2i(((l_scaleY * JR.i2f(l_height))))), p_mutable])
        throw({:jreturn, l_scaledImage})
    end)
  end


  def jm_scale2(this, p_originalImage, p_originalImageArray, p_ximageToShowArray, p_unused, p_scaleX, p_scaleY, p_maxScaleX, p_maxScaleY) when is_integer(p_unused) and is_number(p_scaleX) and is_number(p_scaleY) and is_number(p_maxScaleX) and is_number(p_maxScaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    p_maxScaleX = JR.f32(p_maxScaleX)
    p_maxScaleY = JR.f32(p_maxScaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_scale, [p_originalImage, p_originalImageArray, p_ximageToShowArray, p_unused, p_scaleX, p_scaleY, p_maxScaleX, p_maxScaleY, true])
    end)
  end


  def jm_scale(this, p_originalImage, p_originalImageArray, p_ximageToShowArray, p_unused, p_scaleX, p_scaleY, p_maxScaleX, p_maxScaleY, p_mutable) when is_integer(p_unused) and is_number(p_scaleX) and is_number(p_scaleY) and is_number(p_maxScaleX) and is_number(p_maxScaleY) and is_boolean(p_mutable) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    p_maxScaleX = JR.f32(p_maxScaleX)
    p_maxScaleY = JR.f32(p_maxScaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = JR.call(p_originalImage, :jm_getWidth, [])
        l_height = JR.call(p_originalImage, :jm_getHeight, [])
        l_scaledImage = JR.call(JR.get(this, :imageCopyUtil), :jm_createImageWH, [p_originalImage, JR.int32(JR.d2i(((p_scaleX * JR.i2f(l_width))))), JR.int32(JR.d2i(((p_scaleY * JR.i2f(l_height))))), p_mutable])
        JR.aset(p_originalImageArray, 0, l_scaledImage)
    end)
  end
end


