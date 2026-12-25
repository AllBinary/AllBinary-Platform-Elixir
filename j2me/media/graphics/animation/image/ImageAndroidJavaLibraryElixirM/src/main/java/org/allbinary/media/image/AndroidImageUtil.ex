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

defmodule AndroidImageUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AndroidImageUtil.jnew()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AndroidImageUtil.jstatic_instance()
  end


  def jm_paintBitmap(this, p_bitmap, p_originalBitmap, p_paint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_bitmap, :jm_eraseColor, [Color.jstatic_TRANSPARENT()])
        l_canvas = Canvas.jnew()
        JR.call(l_canvas, :jm_setBitmap, [p_bitmap])
        JR.call(l_canvas, :jm_drawBitmap, [p_originalBitmap, 0.0, 0.0, p_paint])
    end)
  end


  def jm_paint(this, p_image, p_originalImage, p_paint) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_androidImage = p_image
        JR.call(JR.call(l_androidImage, :jm_getBitmap, []), :jm_eraseColor, [Color.jstatic_TRANSPARENT()])
        l_canvas = JR.call(l_androidImage, :jm_getCanvas, [])
        l_originalAndroidImage = p_originalImage
        JR.call(l_canvas, :jm_drawBitmap, [JR.call(l_originalAndroidImage, :jm_getBitmap, []), 0.0, 0.0, p_paint])
    end)
  end


  def jm_rotate(this, p_image, p_originalImage, p_matrix, p_paint) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_androidImage = p_image
        JR.call(JR.call(l_androidImage, :jm_getBitmap, []), :jm_eraseColor, [Color.jstatic_TRANSPARENT()])
        l_canvas = JR.call(l_androidImage, :jm_getCanvas, [])
        JR.call(l_canvas, :jm_concat, [p_matrix])
        l_originalAndroidImage = p_originalImage
        JR.call(l_canvas, :jm_drawBitmap, [JR.call(l_originalAndroidImage, :jm_getBitmap, []), 0.0, 0.0, p_paint])
    end)
  end
end


