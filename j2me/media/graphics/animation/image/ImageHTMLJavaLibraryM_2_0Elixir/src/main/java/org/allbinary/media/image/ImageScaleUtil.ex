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
    JR.put(this, :playnUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :playnUtil, HTMLPlaynUtil.jm_getInstance())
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
        l_scaleX = JR.f32(JR.fdiv(p_scaleNominatorX, p_scaleDenominatorX))
        l_scaleY = JR.f32(JR.fdiv(p_scaleNominatorY, p_scaleDenominatorY))
        throw({:jreturn, JR.call(this, :jm_createImage, [p_imageCache, p_originalImage, l_scaleX, l_scaleY, p_cached])})
    end)
  end


  def jm_createImage(this, p_imageCache, p_originalImage, p_scaleX, p_scaleY, p_cached) when is_number(p_scaleX) and is_number(p_scaleY) and is_boolean(p_cached) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    _ = this
    JR.call(this, :jm_createImageInternal, [p_originalImage, p_scaleX, p_scaleY])
  end


  def jm_createImageInternal(this, p_originalImage, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_image = JR.call(ImageCreationUtil.jm_getInstance(), :jm_createImageWH, [JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getWidth, [])) * p_scaleX)))), JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getHeight, [])) * p_scaleY))))])
        if JR.call(l_image, :jm_isMutable, []) do
            JR.lset(f, :originalPlayNImage, nil)
            if JR.call(p_originalImage, :jm_isMutable, []) do
                JR.lset(f, :originalHTMLImage, p_originalImage)
                JR.lset(f, :originalPlayNImage, JR.call(JR.lget(f, :originalHTMLImage), :jm_getImage, []))
            else
                JR.lset(f, :originalHTMLImage, p_originalImage)
                JR.lset(f, :originalPlayNImage, JR.call(JR.lget(f, :originalHTMLImage), :jm_getImage, []))
            end
            l_htmlImage = l_image
            l_canvasImage = JR.call(l_htmlImage, :jm_getImage, [])
            l_canvas = JR.call(JR.get(this, :playnUtil), :jm_getCanvas, [l_canvasImage])
            JR.call(l_canvas, :jm_drawScale, [JR.lget(f, :originalPlayNImage), 0, 0, JR.call(l_image, :jm_getWidth, []), JR.call(l_image, :jm_getHeight, []), 0, 0, JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, [])])
            throw({:jreturn, l_image})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end
end


