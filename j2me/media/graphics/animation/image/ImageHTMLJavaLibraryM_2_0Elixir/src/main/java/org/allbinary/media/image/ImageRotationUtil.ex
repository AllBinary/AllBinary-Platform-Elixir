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

defmodule ImageRotationUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageRotationUtil.jnew()) end)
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
    ImageRotationUtil.jstatic_instance()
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


  def jm_rotateImage(this, p_originalImage, p_image, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_image, :jm_isMutable, []) do
            l_htmlImage = p_image
            l_canvasImage = JR.call(l_htmlImage, :jm_getImage, [])
            l_canvas = JR.call(JR.get(this, :playnUtil), :jm_getCanvas, [l_canvasImage])
            JR.call(l_canvas, :jm_save, [])
            JR.call(l_canvas, :jm_clear, [])
            JR.call(l_canvas, :jm_translate, [div(JR.call(p_originalImage, :jm_getWidth, []), 2), div(JR.call(p_originalImage, :jm_getHeight, []), 2)])
            l_image2 = JR.call(this, :jm_rotateImageCanvasSurface, [p_originalImage, p_image, l_canvas, p_totalAngle])
            JR.call(this, :jm_drawImage, [p_originalImage, p_image, l_canvas])
            JR.call(l_canvas, :jm_restore, [])
            throw({:jreturn, l_image2})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_rotateImageCanvasSurfaceClear(this, p_originalImage, p_image, p_canvasSurface, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_image, :jm_isMutable, []) do
            JR.call(p_canvasSurface, :jm_translate, [div(JR.int32(-JR.call(p_originalImage, :jm_getWidth, [])), 2), div(JR.int32(-JR.call(p_originalImage, :jm_getHeight, [])), 2)])
            JR.call(p_canvasSurface, :jm_clear, [])
            JR.call(p_canvasSurface, :jm_translate, [div(JR.call(p_originalImage, :jm_getWidth, []), 2), div(JR.call(p_originalImage, :jm_getHeight, []), 2)])
            throw({:jreturn, JR.call(this, :jm_rotateImageCanvasSurface, [p_originalImage, p_image, p_canvasSurface, p_totalAngle])})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_rotateImageCanvasSurface(this, p_originalImage, p_image, p_canvasSurface, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_image, :jm_isMutable, []) do
            JR.call(p_canvasSurface, :jm_rotate, [JR.f32(:math.toRadians(p_totalAngle))])
            throw({:jreturn, p_image})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_drawImage(this, p_originalImage, p_image, p_canvasSurface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :originalPlayNImage, nil)
        if JR.call(p_originalImage, :jm_isMutable, []) do
            JR.lset(f, :originalHTMLImage, p_originalImage)
            JR.lset(f, :originalPlayNImage, JR.call(JR.lget(f, :originalHTMLImage), :jm_getImage, []))
        else
            JR.lset(f, :originalHTMLImage, p_originalImage)
            JR.lset(f, :originalPlayNImage, JR.call(JR.lget(f, :originalHTMLImage), :jm_getImage, []))
        end
        JR.call(p_canvasSurface, :jm_draw, [JR.lget(f, :originalPlayNImage), div(JR.int32(-JR.call(p_originalImage, :jm_getWidth, [])), 2), div(JR.int32(-JR.call(p_originalImage, :jm_getHeight, [])), 2)])
    end)
  end


  def jm_createRotatedImage(this, p_originalImage, p_rotationInDegrees) when is_integer(p_rotationInDegrees) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(ImageCreationUtil.jm_getInstance(), :jm_createImageWH, [JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, [])])
        l_rotatedImage = JR.call(this, :jm_rotateImage, [p_originalImage, l_image, p_rotationInDegrees])
        if (l_rotatedImage == nil) do
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
        throw({:jreturn, l_rotatedImage})
    end)
  end
end


