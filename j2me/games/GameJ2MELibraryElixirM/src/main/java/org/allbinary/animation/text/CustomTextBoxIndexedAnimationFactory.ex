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

defmodule CustomTextBoxIndexedAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :scaleProperties, nil)
    JR.put(this, :maxLength, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_fontSize, p_maxLength) when is_integer(p_fontSize) and is_integer(p_maxLength) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fontSize, p_maxLength)
    this
  end

  def jinit(this, p_fontSize, p_maxLength) when is_integer(p_fontSize) and is_integer(p_maxLength) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :scaleProperties, ScaleProperties.jnew())
        JR.put(JR.get(this, :scaleProperties), :scaleHeight, p_fontSize)
        JR.put(this, :maxLength, p_maxLength)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        l_abCanvas = JR.get(l_abToGBUtil, :abCanvas)
        l_font = MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), JR.get(JR.get(this, :scaleProperties), :scaleHeight))
        l_customTextBox = CustomTextBox2.jnew(JR.call(l_abCanvas, :jm_getCustomCommandListener, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :maxLength), TextField.jstatic_ANY(), l_font, JR.call(JR.call(l_abCanvas, :jm_getLayerManager, []), :jm_getBackgroundBasicColor, []), JR.call(JR.call(l_abCanvas, :jm_getLayerManager, []), :jm_getForegroundBasicColor, []))
        throw({:jreturn, CustomTextBoxIndexedAnimation.jnew(l_customTextBox)})
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fontSize = JR.get(JR.get(this, :scaleProperties), :scaleHeight)
        JR.rput(this, :scaleProperties, p_scaleProperties)
        if (JR.get(JR.get(this, :scaleProperties), :scaleHeight) < 6) do
            JR.put(JR.get(this, :scaleProperties), :scaleHeight, l_fontSize)
        end
    end)
  end
end


