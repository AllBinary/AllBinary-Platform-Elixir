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
# package org.allbinary.image

defmodule AnimationFrameToImageUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AnimationFrameToImageUtil.jnew()) end)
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
    AnimationFrameToImageUtil.jstatic_instance()
  end


  def jm_getInstanceTranslate(this, p_width, p_height, p_animationInterface) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_get, [JR.class_name(AnimationFrameToImageUtil.jstatic_instance()), (Bitwise.bsr((JR.int32(p_width * 3)), 1)), (Bitwise.bsr((JR.int32(p_height * 3)), 1))])
        l_graphics = JR.call(l_image, :jm_getGraphics, [])
        l_tranlateX = (Bitwise.bsr(p_width, 2))
        l_tranlateY = (Bitwise.bsr(p_height, 2))
        JR.call(l_graphics, :jm_translate, [l_tranlateX, l_tranlateY])
        JR.call(p_animationInterface, :jm_paintXY, [l_graphics, 0, 0])
        JR.call(l_graphics, :jm_translate, [JR.int32(-l_tranlateX), JR.int32(-l_tranlateY)])
        throw({:jreturn, l_image})
    end)
  end


  def jm_getInstanceWH(this, p_width, p_height, p_animationInterface) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_get, [JR.class_name(AnimationFrameToImageUtil.jstatic_instance()), p_width, p_height])
        l_graphics = JR.call(l_image, :jm_getGraphics, [])
        JR.call(p_animationInterface, :jm_paintXY, [l_graphics, 0, 0])
        throw({:jreturn, l_image})
    end)
  end
end


