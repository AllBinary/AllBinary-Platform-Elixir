# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule AnimationFactoryImageScaleUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAdjust), do: BaseImageAnimationFactory
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AnimationFactoryImageScaleUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageScaleUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageScaleUtil, ImageJ2MEScaleUtil.jm_getInstance())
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
    AnimationFactoryImageScaleUtil.jstatic_instance()
  end


  def jm_createImage(this, p_image, p_width, p_height, p_scaleWidth, p_scaleHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_scaleWidth) and is_integer(p_scaleHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :scaledImage, nil)
        if ((p_scaleWidth != 0) && (p_scaleHeight != 0)) do
            l_scaleX = JR.f32(JR.fdiv((JR.i2f(p_scaleWidth)), (JR.i2f(p_width))))
            l_scaleY = JR.f32(JR.fdiv((JR.i2f(p_scaleHeight)), (JR.i2f(p_height))))
            if ((((l_scaleX == 1.0) && (l_scaleY == 1.0))) || (((l_scaleX == 0.0) || (l_scaleY == 0.0)))) do
                JR.lset(f, :scaledImage, p_image)
            else
                l_scaledWidth = JR.int32(JR.d2i(((l_scaleX * JR.i2f(p_width)))))
                l_scaledHeight = JR.int32(JR.d2i(((l_scaleY * JR.i2f(p_height)))))
                JR.lset(f, :scaledImage, JR.call(JR.get(this, :imageScaleUtil), :jm_scale, [p_image, l_scaledWidth, l_scaledHeight]))
            end
        else
            JR.lset(f, :scaledImage, p_image)
        end
        throw({:jreturn, JR.lget(f, :scaledImage)})
    end)
  end


  def jm_processAdjust(this, p_baseImageAnimationFactory) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaleProperties = JR.call(p_baseImageAnimationFactory, :jm_getScalePropertiesP, [])
        if ((JR.get(l_scaleProperties, :scaleWidth) != 0) && (JR.get(l_scaleProperties, :scaleHeight) != 0)) do
            l_animationFactoryInitializationVisitor = JR.call(p_baseImageAnimationFactory, :jm_getAnimationFactoryInitializationVisitorP, [])
            l_scaleX = JR.f32(JR.fdiv((JR.i2f(JR.get(l_scaleProperties, :scaleWidth))), (JR.i2f(JR.get(l_animationFactoryInitializationVisitor, :width)))))
            l_scaleY = JR.f32(JR.fdiv((JR.i2f(JR.get(l_scaleProperties, :scaleHeight))), (JR.i2f(JR.get(l_animationFactoryInitializationVisitor, :height)))))
            if ((((l_scaleX == 1.0) && (l_scaleY == 1.0))) || (((l_scaleX == 0.0) || (l_scaleY == 0.0)))) do
                nil
            else
                JR.put(l_animationFactoryInitializationVisitor, :dx, JR.int32(JR.d2i(((JR.i2f(JR.get(l_animationFactoryInitializationVisitor, :originalDx)) * l_scaleX)))))
                JR.put(l_animationFactoryInitializationVisitor, :dy, JR.int32(JR.d2i(((JR.i2f(JR.get(l_animationFactoryInitializationVisitor, :originalDy)) * l_scaleY)))))
            end
        else
            nil
        end
    end)
  end
end


