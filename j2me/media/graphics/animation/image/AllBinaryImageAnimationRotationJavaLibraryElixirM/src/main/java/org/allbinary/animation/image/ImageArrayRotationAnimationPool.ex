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
# package org.allbinary.animation.image

defmodule ImageArrayRotationAnimationPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicArrayListResetablePool
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: JObject
  def jparam_type(_), do: nil

def jstatic_IMAGE_ROTATION_ANIMATION_POOL(), do: JR.static_get(__MODULE__, :IMAGE_ROTATION_ANIMATION_POOL, fn -> nil end)
  def jstatic_set_IMAGE_ROTATION_ANIMATION_POOL(value), do: JR.static_put(__MODULE__, :IMAGE_ROTATION_ANIMATION_POOL, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :IMAGE_ROTATION_ANIMATION_POOL, fn -> jstatic_set_IMAGE_ROTATION_ANIMATION_POOL(ImageArrayRotationAnimationPool.jnew(ImageArrayRotationAnimationCacheableInterfaceFactory.jnew())) end)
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


  def jnew(p_cacheableInterfaceFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cacheableInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_cacheableInterfaceFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicArrayListResetablePool.jinit(this, p_cacheableInterfaceFactoryInterface)
        ImageArrayRotationAnimationPool.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL()
  end


  def jm_remove(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cacheableInterface = JR.scall(BasicArrayListResetablePool, :jm_remove, [this, p_key])
        l_allBinaryImageRotationAnimationInfo = p_key
        l_imageArrayRotationAnimationCacheable = (l_cacheableInterface)
        JR.call(l_imageArrayRotationAnimationCacheable, :jm_setImageArray, [JR.call(l_allBinaryImageRotationAnimationInfo, :jm_getImageArray, [])])
        throw({:jreturn, l_cacheableInterface})
    end)
  end
end


