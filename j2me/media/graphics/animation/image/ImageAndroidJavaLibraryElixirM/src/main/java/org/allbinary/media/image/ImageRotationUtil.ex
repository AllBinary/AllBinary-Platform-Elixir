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
    JR.put(this, :matrix, nil)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :matrix, Matrix.jnew())
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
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
      _ = nil
        l_image = JR.call(ImageCreationUtil.jm_getInstance(), :jm_createImageWH, [JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, [])])
        if JR.call(l_image, :jm_isMutable, []) do
            l_bitmap = JR.call((l_image), :jm_getBitmap, [])
            l_width = JR.call(l_bitmap, :jm_getWidth, [])
            l_height = JR.call(l_bitmap, :jm_getHeight, [])
            JR.call(JR.get(this, :matrix), :jm_setRotate, [JR.i2f(p_rotationInDegrees), JR.i2f((Bitwise.bsr(l_width, 1))), JR.i2f((Bitwise.bsr(l_height, 1)))])
            l_canvas = JR.call((l_image), :jm_getCanvas, [])
            JR.call(l_canvas, :jm_concat, [JR.get(this, :matrix)])
            JR.call(JR.call(l_image, :jm_getGraphics, []), :jm_drawImage, [p_originalImage, 0, 0, JR.get(this, :anchor)])
            throw({:jreturn, l_image})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end
end


