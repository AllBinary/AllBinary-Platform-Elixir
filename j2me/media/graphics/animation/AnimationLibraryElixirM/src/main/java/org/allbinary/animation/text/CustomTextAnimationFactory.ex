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
# package org.allbinary.animation.text

defmodule CustomTextAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createDXY, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :text, nil)
    JR.put(this, :initScaleHeight, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :font, nil)
    JR.put(this, :scaleProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
        
        JR.put(this, :dx, 0)
        JR.put(this, :dy, 0)
        
        
    nil
  end


  def jm_createDXY(p_text, p_fontSize, p_dx, p_dy, p_animationBehaviorFactory) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_fontSize) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_customTextAnimationFactory = CustomTextAnimationFactory.jnew(p_text, p_fontSize, p_animationBehaviorFactory)
        JR.rput(l_customTextAnimationFactory, :dx, p_dx)
        JR.rput(l_customTextAnimationFactory, :dy, p_dy)
        throw({:jreturn, l_customTextAnimationFactory})
    end)
  end


  def jnew(p_text, p_fontSize, p_animationBehaviorFactory) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_fontSize) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text, p_fontSize, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_text, p_fontSize, p_animationBehaviorFactory) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_fontSize) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :scaleProperties, ScaleProperties.jnew())
        JR.rput(this, :text, p_text)
        JR.put(JR.get(this, :scaleProperties), :scaleHeight, JR.int32(p_fontSize - (div(p_fontSize, 4))))
        JR.put(this, :initScaleHeight, JR.get(JR.get(this, :scaleProperties), :scaleHeight))
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        JR.rput(this, :font, MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), JR.get(this, :initScaleHeight)))
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :customTextAnimation, nil)
        if ((JR.get(this, :dx) != 0) || (JR.get(this, :dy) != 0)) do
            JR.lset(f, :customTextAnimation, AdjustCustomTextAnimation.jnew(JR.get(this, :text), JR.get(JR.get(this, :scaleProperties), :scaleHeight), JR.get(this, :dx), JR.get(this, :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, [])))
        else
            JR.lset(f, :customTextAnimation, CustomTextAnimation.jnew(JR.get(this, :text), JR.get(JR.get(this, :scaleProperties), :scaleHeight), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, [])))
        end
        JR.call(JR.lget(f, :customTextAnimation), :jm_setBasicColorP, [JR.get(this, :basicColor)])
        throw({:jreturn, JR.lget(f, :customTextAnimation)})
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getWidth(this) do
    _ = this
    JR.call(JR.get(this, :font), :jm_stringWidth, [JR.get(this, :text)])
  end


  def jm_getHeight(this) do
    _ = this
    JR.call(JR.get(this, :font), :jm_getHeight, [])
  end
end


