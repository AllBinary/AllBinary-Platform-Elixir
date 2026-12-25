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
# package org.allbinary.animation.image.sprite

defmodule ImageCaptionIndexedAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationFactoryImageScaleUtil, nil)
    JR.put(this, :animationFactorySpriteScaleUtil, nil)
    JR.put(this, :captionImage, nil)
    JR.put(this, :spriteMovieImage, nil)
    JR.put(this, :frameWidth, 0)
    JR.put(this, :frameHeight, 0)
    JR.put(this, :captionDx, 0)
    JR.put(this, :captionDy, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :time, 0)
    JR.put(this, :soundInterface, nil)
    JR.put(this, :scaleProperties, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationFactoryImageScaleUtil, AnimationFactoryImageScaleUtil.jm_getInstance())
        JR.rput(this, :animationFactorySpriteScaleUtil, AnimationFactorySpriteScaleUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :scaleProperties, ScaleProperties.jstatic_instance())
        
    nil
  end


  def jnew(p_captionImage, p_spriteMovieImage, p_soundInterface, p_frameWidth, p_frameHeight, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehaviorFactory) when is_integer(p_frameWidth) and is_integer(p_frameHeight) and is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_captionImage, p_spriteMovieImage, p_soundInterface, p_frameWidth, p_frameHeight, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_captionImage, p_spriteMovieImage, p_soundInterface, p_frameWidth, p_frameHeight, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehaviorFactory) when is_integer(p_frameWidth) and is_integer(p_frameHeight) and is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if (p_animationBehaviorFactory == AnimationBehaviorFactory.jm_getInstance()) do
            ForcedLogUtil.jm_log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
        JR.rput(this, :captionImage, p_captionImage)
        JR.rput(this, :spriteMovieImage, p_spriteMovieImage)
        JR.put(this, :frameWidth, p_frameWidth)
        JR.put(this, :frameHeight, p_frameHeight)
        JR.put(this, :captionDx, p_captionDx)
        JR.put(this, :captionDy, p_captionDy)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
        JR.put(this, :time, p_time)
        JR.rput(this, :soundInterface, p_soundInterface)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaledImage = JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [JR.get(this, :captionImage), JR.call(JR.get(this, :captionImage), :jm_getWidth, []), JR.call(JR.get(this, :captionImage), :jm_getHeight, []), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        l_animationInterface = ImageAnimation.jnew(l_scaledImage, JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
        l_sprite = JR.call(JR.get(this, :animationFactorySpriteScaleUtil), :jm_createImage, [JR.get(this, :spriteMovieImage), JR.get(this, :frameWidth), JR.get(this, :frameHeight), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        l_movieIndexedAnimationInterface = SpriteIndexedAnimation.jnew(l_sprite, JR.get(this, :spriteMovieImage), JR.get(BasicColorUtil.jm_getInstance(), :ZERO_ARRAY), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
        l_player = JR.call(JR.get(this, :soundInterface), :jm_getPlayerP, [])
        if (l_player == nil) do
            throw({:jexception, JR.exception("Exception", "Sound Was not Initialized")})
        end
        throw({:jreturn, CaptionIndexedAnimation.jnew(l_animationInterface, l_movieIndexedAnimationInterface, l_player, JR.get(this, :captionDx), JR.get(this, :captionDy), JR.get(this, :dx), JR.get(this, :dy), JR.get(this, :time), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scaleProperties, p_scaleProperties)
    end)
  end
end


