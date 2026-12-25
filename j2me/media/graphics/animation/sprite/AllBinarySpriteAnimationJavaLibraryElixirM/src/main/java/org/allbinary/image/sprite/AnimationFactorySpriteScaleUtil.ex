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
# package org.allbinary.image.sprite

defmodule AnimationFactorySpriteScaleUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AnimationFactorySpriteScaleUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageCache, nil)
    JR.put(this, :imageScaleUtil, nil)
    JR.put(this, :openGLUtil, nil)
    JR.put(this, :j2seMath, nil)
    JR.put(this, :openGLESImageExclusionUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :imageScaleUtil, ImageScaleUtil.jm_getInstance())
        JR.rput(this, :openGLUtil, OpenGLUtil.jm_getInstance())
        JR.rput(this, :j2seMath, J2SEMath.jm_getInstance())
        JR.rput(this, :openGLESImageExclusionUtil, OpenGLESImageExclusionUtil.jm_getInstance())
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
    AnimationFactorySpriteScaleUtil.jstatic_instance()
  end


  def jm_createImage(this, p_image, p_width, p_height, p_scaleWidth, p_scaleHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_scaleWidth) and is_integer(p_scaleHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_spriteFactory = SpriteFactory.jm_getInstance()
        JR.lset(f, :sprite, nil)
        JR.lset(f, :scaledImage, nil)
        if ((p_scaleWidth != 0) && (p_scaleHeight != 0)) do
            JR.lset(f, :scaleX, JR.f32(JR.fdiv((JR.i2f(p_scaleWidth)), (JR.i2f(p_width)))))
            JR.lset(f, :scaleY, JR.f32(JR.fdiv((JR.i2f(p_scaleHeight)), (JR.i2f(p_height)))))
            if ((((JR.lget(f, :scaleX) == 1.0) && (JR.lget(f, :scaleY) == 1.0))) || (((JR.lget(f, :scaleX) == 0.0) || (JR.lget(f, :scaleY) == 0.0)))) do
                JR.lset(f, :scaledImage, JR.call(JR.get(this, :openGLUtil), :jm_addImage, [p_image]))
                JR.lset(f, :sprite, JR.call(l_spriteFactory, :jm_createSprite, [JR.lget(f, :scaledImage), p_width, p_height]))
            else
                if JR.call(JR.get(this, :openGLESImageExclusionUtil), :jm_isCustomScaling, [p_image]) do
                    l_width2 = JR.call(JR.get(this, :j2seMath), :jm_round, [(JR.i2f((p_scaleWidth)) - 0.5)])
                    l_height2 = JR.call(JR.get(this, :j2seMath), :jm_round, [(JR.i2f((p_scaleHeight)) - 0.5)])
                    l_multiplesOf16Width = div(l_width2, 16)
                    l_by16Width = JR.int32(l_multiplesOf16Width * 16)
                    JR.lset(f, :scaleX, JR.f32(JR.fdiv((JR.i2f(l_by16Width)), JR.i2f(p_width))))
                    l_multiplesOf16Height = div(l_height2, 16)
                    l_by16Height = JR.int32(l_multiplesOf16Height * 16)
                    JR.lset(f, :scaleY, JR.f32(JR.fdiv((JR.i2f(l_by16Height)), JR.i2f(p_height))))
                    if (p_scaleWidth < p_width) do
                        JR.lset(f, :scaleX, JR.f32((JR.lget(f, :scaleX) * JR.f32(2.35))))
                    end
                    if (p_scaleHeight < p_height) do
                        JR.lset(f, :scaleY, JR.f32((JR.lget(f, :scaleY) * JR.f32(2.35))))
                    end
                end
                JR.lset(f, :scaledImage, JR.call(JR.get(this, :imageScaleUtil), :jm_createImage2, [JR.get(this, :imageCache), p_image, JR.lget(f, :scaleX), 1.0, JR.lget(f, :scaleY), 1.0, true]))
                JR.lset(f, :sprite, JR.call(l_spriteFactory, :jm_createSprite, [JR.lget(f, :scaledImage), JR.int32(JR.d2i(((JR.i2f(p_width) * JR.lget(f, :scaleX))))), JR.int32(JR.d2i(((JR.i2f(p_height) * JR.lget(f, :scaleY)))))]))
            end
        else
            JR.lset(f, :scaledImage, JR.call(JR.get(this, :openGLUtil), :jm_addImage, [p_image]))
            JR.lset(f, :sprite, JR.call(l_spriteFactory, :jm_createSprite, [JR.lget(f, :scaledImage), p_width, p_height]))
        end
        throw({:jreturn, JR.lget(f, :sprite)})
    end)
  end
end


