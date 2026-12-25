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

defmodule TopToBottomImageAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_image, p_sequenceArray, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_sequenceArray, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_sequenceArray, p_animationBehaviorFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, p_sequenceArray, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), 0, 0, p_animationBehaviorFactory)
        TopToBottomImageAnimationFactory.jinitfields(this)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaledImage = JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [JR.call(this, :jm_getImage, []), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        throw({:jreturn, TopToBottomImageAnimation.jnew(l_scaledImage, JR.call(this, :jm_getSequenceArray, []), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])
end


