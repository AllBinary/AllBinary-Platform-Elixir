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
    JR.put(this, :imageUtil, nil)
    JR.put(this, :imageJ2SEUtil, nil)
    JR.put(this, :imageCreationUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
        JR.rput(this, :imageJ2SEUtil, ImageJ2SEUtil.jm_getInstance())
        JR.rput(this, :imageCreationUtil, ImageCreationUtil.jm_getInstance())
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
      f = JR.frame()
      _ = f
        l_width = JR.call(p_originalImage, :jm_getWidth, [])
        l_height = JR.call(p_originalImage, :jm_getHeight, [])
        l_scaleX = JR.f32(JR.fdiv(p_scaleNominatorX, p_scaleDenominatorX))
        l_scaleY = JR.f32(JR.fdiv(p_scaleNominatorY, p_scaleDenominatorY))
        JR.lset(f, :image, nil)
        if p_cached do
            JR.lset(f, :image, JR.call(p_imageCache, :jm_get, [JR.class_name(this), JR.int32(JR.d2i(((JR.i2f(l_width) * l_scaleX)))), JR.int32(JR.d2i(((JR.i2f(l_height) * l_scaleY))))]))
        else
            JR.lset(f, :image, JR.call(p_imageCache, :jm_get, ["createImage", JR.int32(JR.d2i(((JR.i2f(l_width) * l_scaleX)))), JR.int32(JR.d2i(((JR.i2f(l_height) * l_scaleY))))]))
        end
        JR.call(this, :jm_scale, [p_originalImage, JR.lget(f, :image), l_scaleX, l_scaleY, true])
        throw({:jreturn, JR.lget(f, :image)})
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
        if (((p_maxScaleX * JR.i2f(JR.call(p_originalImage, :jm_getWidth, []))) > JR.i2f(JR.call(JR.aget(p_originalImageArray, 0), :jm_getWidth, []))) || ((p_maxScaleY * JR.i2f(JR.call(p_originalImage, :jm_getHeight, []))) > JR.i2f(JR.call(JR.aget(p_originalImageArray, 0), :jm_getHeight, [])))) do
            JR.aset(p_originalImageArray, 0, JR.call(JR.get(this, :imageCreationUtil), :jm_createImage, [JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, []), p_maxScaleX, p_maxScaleY]))
        end
        JR.call(this, :jm_scale, [p_originalImage, JR.aget(p_originalImageArray, 0), p_scaleX, p_scaleY, false])
    end)
  end


  def jm_scale(this, p_originalImage, p_newMaxSizeImage, p_scaleX, p_scaleY, p_clear) when is_number(p_scaleX) and is_number(p_scaleY) and is_boolean(p_clear) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        l_bufferedImage = JR.call(JR.get(this, :imageUtil), :jm_getBufferedImage, [p_originalImage])
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_getBufferedImage, [p_newMaxSizeImage])
        l_at = AffineTransform.jm_getScaleInstance(p_scaleX, p_scaleY)
        l_g = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        if p_clear do
            JR.call(l_g, :jm_setBackground, [JR.get(JR.get(this, :imageJ2SEUtil), :TRANSPARENT_COLOR)])
            JR.call(l_g, :jm_clearRect, [0, 0, JR.call(l_newBufferedImage, :jm_getWidth, []), JR.call(l_newBufferedImage, :jm_getHeight, [])])
        end
        JR.call(l_g, :jm_drawRenderedImage, [l_bufferedImage, l_at])
        JR.call(l_g, :jm_dispose, [])
    end)
  end
end


