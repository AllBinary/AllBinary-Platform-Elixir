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
      _ = nil
        (jloop_n68537 = fn jloop_n68537, l_index ->
          if (l_index < JR.alength(p_images)) do
            l_image = JR.aget(p_images, l_index)
            JR.aset(p_images, l_index, JR.call(ImageScaleUtil.jm_getInstance(), :jm_createImage2, [GameFeatureImageCacheFactory.jm_getInstance(), l_image, (JR.i2f(p_width) / 2.0), JR.i2f(JR.call(l_image, :jm_getWidth, [])), JR.i2f(p_height), JR.i2f(JR.call(l_image, :jm_getHeight, [])), false]))
            jloop_n68537.(jloop_n68537, JR.int32(l_index + 1))
          end
        end
        jloop_n68537.(jloop_n68537, 0))
        throw({:jreturn, p_images})
    end)
  end


  def jm_scale(this, p_image, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    _ = this
    JR.call(ImageScaleUtil.jm_getInstance(), :jm_createImage2, [GameFeatureImageCacheFactory.jm_getInstance(), p_image, JR.i2f(p_width), JR.i2f(JR.call(p_image, :jm_getWidth, [])), JR.i2f(p_height), JR.i2f(JR.call(p_image, :jm_getHeight, [])), false])
  end
end


