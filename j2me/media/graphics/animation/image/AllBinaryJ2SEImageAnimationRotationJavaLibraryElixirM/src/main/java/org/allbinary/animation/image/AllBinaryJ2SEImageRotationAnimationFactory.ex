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

defmodule AllBinaryJ2SEImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(:jm_createDXY, 8), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :angleIncrementP, 0)
    JR.put(this, :resizeCanvasForRotation, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_createDXY(p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    JR.method(fn ->
      _ = nil
        l_imageRotationAnimationFactory = AllBinaryJ2SEImageRotationAnimationFactory.jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
        JR.put(JR.get(l_imageRotationAnimationFactory, :animationFactoryInitializationVisitor), :dx, p_dx)
        JR.put(JR.get(l_imageRotationAnimationFactory, :animationFactoryInitializationVisitor), :dy, p_dy)
        JR.put(JR.get(l_imageRotationAnimationFactory, :animationFactoryInitializationVisitor), :originalDx, p_dx)
        JR.put(JR.get(l_imageRotationAnimationFactory, :animationFactoryInitializationVisitor), :originalDy, p_dy)
        throw({:jreturn, l_imageRotationAnimationFactory})
    end)
  end

  def jm_createDXY(a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(BaseImageAnimationFactory, :jm_createDXY, [a1, a2, a3, a4, a5, a6, a7, a8])


  def jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, 0, 0, p_animationBehaviorFactory)
        AllBinaryJ2SEImageRotationAnimationFactory.jinitfields(this)
        JR.put(this, :angleIncrementP, p_angleIncrement)
        JR.put(this, :resizeCanvasForRotation, p_resizeCanvasForRotation)
    end)
  end


  def jm_getCanvasImage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if (JR.get(this, :resizeCanvasForRotation) && !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImageScale, [JR.call(this, :jm_getImage, []), JR.f32(1.44), false])})
        else
            throw({:jreturn, JR.call(this, :jm_getImage, [])})
        end
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_imageCopyUtil = ImageCopyUtil.jm_getInstance()
        l_canvasImage = __MODULE__.jm_getCanvasImage(this)
        JR.lset(f, :scaledImage, JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [l_canvasImage, JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)]))
        l_openGLUtil = OpenGLUtil.jm_getInstance()
        JR.lset(f, :scaledImage, JR.call(l_openGLUtil, :jm_addImage, [JR.lget(f, :scaledImage)]))
        l_copyOfScaledImage = JR.call(l_imageCopyUtil, :jm_createImageForRotation, [JR.lget(f, :scaledImage)])
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_processAdjust, [this])
            throw({:jreturn, AllBinaryAdjustedJ2SEImageRotationAnimation.jnew(JR.lget(f, :scaledImage), l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.get(this, :angleIncrementP)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, AllBinaryJ2SEImageRotationAnimation.jnew(JR.lget(f, :scaledImage), l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.get(this, :angleIncrementP)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])


  def jm_getAngleIncrement(this) do
    _ = this
    JR.get(this, :angleIncrementP)
  end
end


