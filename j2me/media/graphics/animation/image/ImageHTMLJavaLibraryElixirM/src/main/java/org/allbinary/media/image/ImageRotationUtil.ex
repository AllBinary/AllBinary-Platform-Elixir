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
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_createRotatedImage(this, p_originalImage, p_rotationInDegrees) when is_integer(p_rotationInDegrees) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_image = JR.call(ImageCreationUtil.jm_getInstance(), :jm_getInstance, [JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, [])])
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
            l_canvasSurface = JR.call(l_htmlImage, :jm_getCanvasSurface, [l_canvasImage])
            JR.call(l_canvasSurface, :jm_translate, [JR.divide(JR.call(JR.lget(f, :originalPlayNImage), :jm_width, []), 2), JR.divide(JR.call(JR.lget(f, :originalPlayNImage), :jm_height, []), 2)])
            JR.call(l_canvasSurface, :jm_rotate, [JR.f32(:math.toRadians(p_rotationInDegrees))])
            JR.call(l_canvasSurface, :jm_drawImage, [JR.lget(f, :originalPlayNImage), JR.divide(-JR.call(JR.lget(f, :originalPlayNImage), :jm_width, []), 2), JR.divide(-JR.call(JR.lget(f, :originalPlayNImage), :jm_height, []), 2)])
            throw({:jreturn, l_image})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end
end


