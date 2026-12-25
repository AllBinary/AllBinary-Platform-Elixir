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

defmodule SpriteIndexedAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jinterfaces(), do: [ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createCWHDXY, 7), do: true
  def jstatic_method?(:jm_createCWH, 5), do: true
  def jstatic_method?(:jm_createWH, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationFactorySpriteScaleUtil, nil)
    JR.put(this, :basicColorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationFactorySpriteScaleUtil, AnimationFactorySpriteScaleUtil.jm_getInstance())
        JR.rput(this, :basicColorArray, JR.get(BasicColorUtil.jm_getInstance(), :ZERO_ARRAY))
    nil
  end


  def jm_createCWHDXY(p_image, p_basicColorArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    SpriteIndexedAnimationFactory.jnew(p_image, p_basicColorArray, PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
  end

  def jm_createCWHDXY(a1, a2, a3, a4, a5, a6, a7), do: JR.scall(BaseImageAnimationFactory, :jm_createCWHDXY, [a1, a2, a3, a4, a5, a6, a7])


  def jm_createCWH(p_image, p_basicColorArray, p_width, p_height, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = nil
        l_spriteIndexedAnimationFactory = SpriteIndexedAnimationFactory.jnew(p_image, p_basicColorArray, PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, 0, 0, p_animationBehaviorFactory)
        JR.call(l_spriteIndexedAnimationFactory, :jm_initHWH, [])
        throw({:jreturn, l_spriteIndexedAnimationFactory})
    end)
  end

  def jm_createCWH(a1, a2, a3, a4, a5), do: JR.scall(BaseImageAnimationFactory, :jm_createCWH, [a1, a2, a3, a4, a5])


  def jm_createWH(p_image, p_width, p_height, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) do
    SpriteIndexedAnimationFactory.jnew(p_image, JR.get(BasicColorUtil.jm_getInstance(), :ZERO_ARRAY), PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, 0, 0, p_animationBehaviorFactory)
  end

  def jm_createWH(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createWH, [a1, a2, a3, a4])


  def jnew(p_image, p_basicColorArray, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_basicColorArray, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_basicColorArray, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
        SpriteIndexedAnimationFactory.jinitfields(this)
        JR.rput(this, :basicColorArray, p_basicColorArray)
    end)
  end


  def jm_initHWH(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, JR.int32(-(Bitwise.bsr(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), 2))))
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, JR.int32(-(Bitwise.bsr(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), 2))))
        if AndroidUtil.jm_isAndroid() do
            JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, JR.int32(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) + 3))
        end
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sprite = JR.call(JR.get(this, :animationFactorySpriteScaleUtil), :jm_createImage, [JR.call(this, :jm_getImage, []), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            throw({:jreturn, AdjustedSpriteIndexedAnimation.jnew(l_sprite, JR.call(this, :jm_getImage, []), JR.get(this, :basicColorArray), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, SpriteIndexedAnimation.jnew(l_sprite, JR.call(this, :jm_getImage, []), JR.get(this, :basicColorArray), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])


  def jm_getInstanceAnimation(this, p_animationInterface) do
    _ = this
    JR.call(this, :jm_getInstance, [0])
  end
end


