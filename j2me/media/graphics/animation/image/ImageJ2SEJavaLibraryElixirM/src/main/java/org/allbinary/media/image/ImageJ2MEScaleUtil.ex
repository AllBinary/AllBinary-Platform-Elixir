#
# AllBinary Open License Version 1
# Copyright (c) 2023 AllBinary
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

defmodule ImageJ2MEScaleUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageJ2MEScaleUtil.jnew()) end)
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
    ImageJ2MEScaleUtil.jstatic_instance()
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


  def jm_scaleArray(this, p_images, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_scaledImages = JR.anew(JR.alength(p_images), nil)
        JR.lset(f, :index, JR.alength(p_images))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.aset(l_scaledImages, JR.lget(f, :index), JR.call(this, :jm_scale, [JR.aget(p_images, JR.lget(f, :index)), p_width, p_height]))
        end)
        throw({:jreturn, l_scaledImages})
    end)
  end


  def jm_scale(this, p_image, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sourceWidth = JR.call(p_image, :jm_getWidth, [])
        l_sourceHeight = JR.call(p_image, :jm_getHeight, [])
        l_originalData = JR.anew(JR.int32(JR.call(p_image, :jm_getWidth, []) * JR.call(p_image, :jm_getHeight, [])), 0, "I")
        JR.call(p_image, :jm_getRGB, [l_originalData, 0, JR.call(p_image, :jm_getWidth, []), 0, 0, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, [])])
        l_scaledData = JR.anew(JR.int32(p_width * p_height), 0, "I")
        l_heightRatioFactor = JR.idiv((JR.int32(8 * l_sourceHeight)), p_height)
        l_widthRatioFactor = JR.idiv((JR.int32(8 * l_sourceWidth)), p_width)
        JR.lset(f, :scaledIndex, JR.int32(JR.alength(l_scaledData) - 1))
        JR.lset(f, :dx, 0)
        JR.lset(f, :dy, 0)
        JR.lset(f, :index, p_height)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :dy, Bitwise.bsr((JR.int32(JR.lget(f, :index) * l_heightRatioFactor)), 3))
            JR.lset(f, :index2, p_width)
            JR.jfor(fn -> (JR.lpreinc(f, :index2, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :dx, Bitwise.bsr((JR.int32(JR.lget(f, :index2) * l_widthRatioFactor)), 3))
                JR.aset(l_scaledData, JR.lpostinc(f, :scaledIndex, -1, :int32), JR.aget(l_originalData, JR.int32((JR.int32(l_sourceWidth * JR.lget(f, :dy))) + JR.lget(f, :dx))))
            end)
        end)
        l_scaledImage = MidpImage.jm_createRGBImage(l_scaledData, p_width, p_height, true)
        throw({:jreturn, l_scaledImage})
    end)
  end
end


