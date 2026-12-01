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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageScaleUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.put(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.put(this, :features, Features.jm_getInstance())
        JR.put(this, :NO_COPY, "SWT should not copy images after initial loading as the alpha is not honored")
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageScaleUtil.jstatic_instance()})
    end)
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
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :imageCache, p_imageCache)
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :scaleNominatorX, p_scaleNominatorX)
      JR.lset(f, :scaleDenominatorX, p_scaleDenominatorX)
      JR.lset(f, :scaleNominatorY, p_scaleNominatorY)
      JR.lset(f, :scaleDenominatorY, p_scaleDenominatorY)
      JR.lset(f, :cached, p_cached)
        throw({:jreturn, JR.call(this, :jm_createImage3, [JR.lget(f, :imageCache), JR.lget(f, :originalImage), JR.lget(f, :scaleNominatorX), JR.lget(f, :scaleDenominatorX), JR.lget(f, :scaleNominatorY), JR.lget(f, :scaleDenominatorY), JR.lget(f, :cached), true])})
    end)
  end


  def jm_createImage3(this, p_imageCache, p_originalImage, p_scaleNominatorX, p_scaleDenominatorX, p_scaleNominatorY, p_scaleDenominatorY, p_cached, p_mutable) when is_number(p_scaleNominatorX) and is_number(p_scaleDenominatorX) and is_number(p_scaleNominatorY) and is_number(p_scaleDenominatorY) and is_boolean(p_cached) and is_boolean(p_mutable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :imageCache, p_imageCache)
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :scaleNominatorX, p_scaleNominatorX)
      JR.lset(f, :scaleDenominatorX, p_scaleDenominatorX)
      JR.lset(f, :scaleNominatorY, p_scaleNominatorY)
      JR.lset(f, :scaleDenominatorY, p_scaleDenominatorY)
      JR.lset(f, :cached, p_cached)
      JR.lset(f, :mutable, p_mutable)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :originalImage)})
        end
        JR.lset(f, :width, JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))
        JR.lset(f, :height, JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))
        JR.lset(f, :scaleX, (JR.lget(f, :scaleNominatorX) / JR.lget(f, :scaleDenominatorX)))
        JR.lset(f, :scaleY, (JR.lget(f, :scaleNominatorY) / JR.lget(f, :scaleDenominatorY)))
        JR.lset(f, :scaledImage, JR.call(JR.get(this, :imageCopyUtil), :jm_createImageWH, [JR.lget(f, :originalImage), JR.int32(JR.d2i(((JR.lget(f, :scaleX) * (JR.lget(f, :width) * 1.0))))), JR.int32(JR.d2i(((JR.lget(f, :scaleY) * (JR.lget(f, :height) * 1.0))))), JR.lget(f, :mutable)]))
        throw({:jreturn, JR.lget(f, :scaledImage)})
    end)
  end


  def jm_scale2(this, p_originalImage, p_originalImageArray, p_ximageToShowArray, p_unused, p_scaleX, p_scaleY, p_maxScaleX, p_maxScaleY) when is_integer(p_unused) and is_number(p_scaleX) and is_number(p_scaleY) and is_number(p_maxScaleX) and is_number(p_maxScaleY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :originalImageArray, p_originalImageArray)
      JR.lset(f, :ximageToShowArray, p_ximageToShowArray)
      JR.lset(f, :unused, p_unused)
      JR.lset(f, :scaleX, p_scaleX)
      JR.lset(f, :scaleY, p_scaleY)
      JR.lset(f, :maxScaleX, p_maxScaleX)
      JR.lset(f, :maxScaleY, p_maxScaleY)
        JR.call(this, :jm_scale, [JR.lget(f, :originalImage), JR.lget(f, :originalImageArray), JR.lget(f, :ximageToShowArray), JR.lget(f, :unused), JR.lget(f, :scaleX), JR.lget(f, :scaleY), JR.lget(f, :maxScaleX), JR.lget(f, :maxScaleY), true])
    end)
  end


  def jm_scale(this, p_originalImage, p_originalImageArray, p_ximageToShowArray, p_unused, p_scaleX, p_scaleY, p_maxScaleX, p_maxScaleY, p_mutable) when is_integer(p_unused) and is_number(p_scaleX) and is_number(p_scaleY) and is_number(p_maxScaleX) and is_number(p_maxScaleY) and is_boolean(p_mutable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :originalImageArray, p_originalImageArray)
      JR.lset(f, :ximageToShowArray, p_ximageToShowArray)
      JR.lset(f, :unused, p_unused)
      JR.lset(f, :scaleX, p_scaleX)
      JR.lset(f, :scaleY, p_scaleY)
      JR.lset(f, :maxScaleX, p_maxScaleX)
      JR.lset(f, :maxScaleY, p_maxScaleY)
      JR.lset(f, :mutable, p_mutable)
        JR.lset(f, :width, JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))
        JR.lset(f, :height, JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))
        JR.lset(f, :scaledImage, JR.call(JR.get(this, :imageCopyUtil), :jm_createImageWH, [JR.lget(f, :originalImage), JR.int32(JR.d2i(((JR.lget(f, :scaleX) * (JR.lget(f, :width) * 1.0))))), JR.int32(JR.d2i(((JR.lget(f, :scaleY) * (JR.lget(f, :height) * 1.0))))), JR.lget(f, :mutable)]))
        JR.aset(JR.lget(f, :originalImageArray), 0, JR.lget(f, :scaledImage))
    end)
  end
end


