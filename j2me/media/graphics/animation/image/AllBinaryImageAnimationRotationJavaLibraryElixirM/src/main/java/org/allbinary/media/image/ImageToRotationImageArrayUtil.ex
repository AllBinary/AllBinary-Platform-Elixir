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

defmodule ImageToRotationImageArrayUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageToRotationImageArrayUtil.jnew()) end)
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
    ImageToRotationImageArrayUtil.jstatic_instance()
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


  def jm_generate(this, p_image, p_angleIncrement, p_totalAngle) when is_integer(p_angleIncrement) and is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_imageRotationUtil = ImageRotationUtil.jm_getInstance()
        l_totalFrames = JR.idiv(p_totalAngle, p_angleIncrement)
        l_imageArray = JR.anew(l_totalFrames, nil)
        JR.aset(l_imageArray, 0, p_image)
        (jloop_n67487 = fn jloop_n67487, l_index ->
          if (l_index < l_totalFrames) do
            JR.aset(l_imageArray, l_index, JR.call(l_imageRotationUtil, :jm_createRotatedImage, [p_image, JR.int32(l_index * p_angleIncrement)]))
            jloop_n67487.(jloop_n67487, JR.int32(l_index + 1))
          end
        end
        jloop_n67487.(jloop_n67487, 1))
        throw({:jreturn, l_imageArray})
    end)
  end
end


