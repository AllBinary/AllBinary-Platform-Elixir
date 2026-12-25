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

defmodule AllBinarySpriteRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jinterfaces(), do: [ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createWHDY, 4), do: true
  def jstatic_method?(:jm_createWH, 2), do: true
  def jstatic_method?(:jm_createDXY, 4), do: true
  def jstatic_method?(:jm_createDXYQ, 4), do: true
  def jstatic_method?(:jm_createQ, 2), do: true
  def jstatic_method?(:jm_createWHF, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationFactorySpriteScaleUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationFactorySpriteScaleUtil, AnimationFactorySpriteScaleUtil.jm_getInstance())
    nil
  end


  def jm_createWHDY(p_image, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_spriteRotationAnimationFactory = AllBinarySpriteRotationAnimationFactory.jnew(p_image, PrimitiveIntUtil.jm_getArrayInstance(), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), 0, 0, p_animationBehaviorFactory)
        JR.call(l_spriteRotationAnimationFactory, :jm_initWH, [p_dx, p_dy])
        throw({:jreturn, l_spriteRotationAnimationFactory})
    end)
  end

  def jm_createWHDY(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createWHDY, [a1, a2, a3, a4])


  def jm_createWH(p_image, p_animationBehaviorFactory) do
    AllBinarySpriteRotationAnimationFactory.jm_createWHDY(p_image, 0, 0, p_animationBehaviorFactory)
  end


  def jm_createDXY(p_image, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_spriteRotationAnimationFactory = AllBinarySpriteRotationAnimationFactory.jnew(p_image, PrimitiveIntUtil.jm_getArrayInstance(), JR.call(p_image, :jm_getHeight, []), JR.call(p_image, :jm_getHeight, []), 0, 0, p_animationBehaviorFactory)
        JR.call(l_spriteRotationAnimationFactory, :jm_init, [p_dx, p_dy])
        throw({:jreturn, l_spriteRotationAnimationFactory})
    end)
  end

  def jm_createDXY(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createDXY, [a1, a2, a3, a4])


  def jm_createDXYQ(p_image, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_spriteRotationAnimationFactory = AllBinarySpriteRotationAnimationFactory.jnew(p_image, PrimitiveIntUtil.jm_getArrayInstance(), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), 0, 0, p_animationBehaviorFactory)
        JR.call(l_spriteRotationAnimationFactory, :jm_init, [p_dx, p_dy])
        throw({:jreturn, l_spriteRotationAnimationFactory})
    end)
  end

  def jm_createDXYQ(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createDXYQ, [a1, a2, a3, a4])


  def jm_createQ(p_image, p_animationBehaviorFactory) do
    AllBinarySpriteRotationAnimationFactory.jnew(p_image, PrimitiveIntUtil.jm_getArrayInstance(), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)), 0, 0, p_animationBehaviorFactory)
  end


  def jm_createWHF(p_image, p_animationBehaviorFactory) do
    AllBinarySpriteRotationAnimationFactory.jnew(p_image, PrimitiveIntUtil.jm_getArrayInstance(), JR.call(p_image, :jm_getHeight, []), JR.call(p_image, :jm_getHeight, []), 0, 0, p_animationBehaviorFactory)
  end


  def jnew(p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
        AllBinarySpriteRotationAnimationFactory.jinitfields(this)
        if (p_animationBehaviorFactory == AnimationBehaviorFactory.jm_getInstance()) do
            ForcedLogUtil.jm_log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
    end)
  end


  def jm_init(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, p_dy)
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseImageAnimationFactory, :jm_init, [this, a1, a2])


  def jm_initWH(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_init, [p_dx, p_dy])
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, JR.int32(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) + div(JR.int32(-JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width)), 5)))
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, JR.int32(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) + div(JR.int32(-JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height)), 5)))
    end)
  end

  def jm_initWH(this, a1, a2), do: JR.scall(BaseImageAnimationFactory, :jm_initWH, [this, a1, a2])


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sprite = JR.call(JR.get(this, :animationFactorySpriteScaleUtil), :jm_createImage, [JR.call(this, :jm_getImage, []), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            throw({:jreturn, AllBinaryAdjustedSpriteRotationAnimation.jnew(l_sprite, JR.call(this, :jm_getImage, []), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, AllBinarySpriteRotationAnimation.jnew(l_sprite, JR.call(this, :jm_getImage, []), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])


  def jm_getInstanceAnimation(this, p_animationInterface) do
    _ = this
    JR.call(this, :jm_getInstance, [0])
  end
end


