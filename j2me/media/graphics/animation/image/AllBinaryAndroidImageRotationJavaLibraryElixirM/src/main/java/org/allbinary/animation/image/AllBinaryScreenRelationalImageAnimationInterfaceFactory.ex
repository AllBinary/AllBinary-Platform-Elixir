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

defmodule AllBinaryScreenRelationalImageAnimationInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lastImage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lastImage, NullImage.jstatic_NULL_IMAGE())
    nil
  end


  def jnew(p_image, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_animationBehaviorFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, PrimitiveIntUtil.jm_getArrayInstance(), 0, 0, 0, 0, p_animationBehaviorFactory)
        AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinitfields(this)
        if (JR.get(this, :lastImage) != NullImage.jstatic_NULL_IMAGE()) do
            l_androidImageInterface = JR.get(this, :lastImage)
            JR.call(JR.call(l_androidImageInterface, :jm_getBitmap, []), :jm_recycle, [])
        end
        l_scale = JR.call(ScreenRelationalUtil.jm_getInstance(), :jm_getScaleImage, [p_image])
        JR.rput(this, :lastImage, JR.call(ImageScaleUtil.jm_getInstance(), :jm_createImage, [GameFeatureImageCacheFactory.jm_getInstance(), JR.call(this, :jm_getImage, []), l_scale, l_scale, false]))
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    ImageAnimation.jnew(JR.get(this, :lastImage), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])
end


