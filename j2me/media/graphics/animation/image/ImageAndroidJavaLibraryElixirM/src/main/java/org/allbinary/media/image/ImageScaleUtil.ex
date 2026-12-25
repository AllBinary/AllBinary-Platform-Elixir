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
    JR.put(this, :anchor, 0)
    JR.put(this, :imageBasicArrayList, nil)
    JR.put(this, :scaledImageBasicArrayList, nil)
    JR.put(this, :scaleXBasicArrayList, nil)
    JR.put(this, :scaleYBasicArrayList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        JR.rput(this, :imageBasicArrayList, BasicArrayListD.jnew())
        JR.rput(this, :scaledImageBasicArrayList, BasicArrayListD.jnew())
        JR.rput(this, :scaleXBasicArrayList, BasicArrayListD.jnew())
        JR.rput(this, :scaleYBasicArrayList, BasicArrayListD.jnew())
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
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_originalAndroidImage = p_originalImage
        l_originalBitmap = JR.call(l_originalAndroidImage, :jm_getBitmap, [])
        l_width = JR.int32(JR.d2i(((JR.i2f(JR.call(l_originalBitmap, :jm_getWidth, [])) * p_scaleX))))
        l_height = JR.int32(JR.d2i(((JR.i2f(JR.call(l_originalBitmap, :jm_getHeight, [])) * p_scaleY))))
        l_index = JR.call(JR.get(this, :imageBasicArrayList), :jm_indexOf, [p_originalImage])
        JR.lset(f, :alreadyAvailable, false)
        if (l_index >= 0) do
            l_scaleX2Float = JR.call(JR.get(this, :scaleXBasicArrayList), :jm_get, [l_index])
            l_scaleX2 = JR.call(l_scaleX2Float, :jm_floatValue, [])
            l_scaleY2Float = JR.call(JR.get(this, :scaleYBasicArrayList), :jm_get, [l_index])
            l_scaleY2 = JR.call(l_scaleY2Float, :jm_floatValue, [])
            if ((l_scaleX2 == p_scaleX) && (l_scaleY2 == p_scaleY)) do
                JR.lset(f, :alreadyAvailable, true)
            end
        end
        if JR.lget(f, :alreadyAvailable) do
            throw({:jreturn, JR.call(JR.get(this, :scaledImageBasicArrayList), :jm_get, [l_index])})
        else
            l_scaledImage = __MODULE__.jm_getScaledImage(this, p_imageCache, p_originalImage, p_scaleX, p_scaleY, l_width, l_height, p_cached)
            JR.call(JR.get(this, :imageBasicArrayList), :jm_add, [p_originalImage])
            JR.call(JR.get(this, :scaledImageBasicArrayList), :jm_add, [l_scaledImage])
            JR.call(JR.get(this, :scaleXBasicArrayList), :jm_add, [p_scaleX])
            JR.call(JR.get(this, :scaleYBasicArrayList), :jm_add, [p_scaleY])
            throw({:jreturn, l_scaledImage})
        end
    end)
  end


  def jm_getScaledImage(this, p_imageCache, p_originalImage, p_scaleX, p_scaleY, p_width, p_height, p_cached) when is_number(p_scaleX) and is_number(p_scaleY) and is_integer(p_width) and is_integer(p_height) and is_boolean(p_cached) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :image, NullImage.jstatic_NULL_IMAGE())
        if p_cached do
            JR.lset(f, :image, JR.call(p_imageCache, :jm_get, [JR.class_name(this), p_width, p_height]))
        else
            JR.lset(f, :image, JR.call(p_imageCache, :jm_get, [JR.get(JR.get(this, :commonStrings), :CREATE_IMAGE), p_width, p_height]))
        end
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            l_matrix = Matrix.jnew()
            __MODULE__.jm_scale(this, JR.lget(f, :image), l_matrix, p_scaleX, p_scaleY)
            JR.call(JR.call(JR.lget(f, :image), :jm_getGraphics, []), :jm_drawImage, [p_originalImage, 0, 0, JR.get(this, :anchor)])
            throw({:jreturn, JR.lget(f, :image)})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end


  def jm_scale(this, p_image, p_matrix, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_matrix, :jm_setScale, [p_scaleX, p_scaleY])
        l_canvas = JR.call((p_image), :jm_getCanvas, [])
        JR.call(l_canvas, :jm_concat, [p_matrix])
    end)
  end
end


