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

defmodule CustomTextBoxIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jinterfaces(), do: [RawKeyEventListener, UpdateMyFontInterface, TextInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_setBackgroundBasicColorP), do: BasicColor
  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :customTextBox, nil)
    JR.put(this, :lastText, nil)
    JR.put(this, :hasChanged, false)
    JR.put(this, :textChangeListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :lastText, JR.get(StringUtil.jm_getInstance(), :INIT_STRING))
        JR.put(this, :hasChanged, true)
        JR.rput(this, :textChangeListener, GameTextChangeListener.jm_getInstance())
    nil
  end


  def jnew(p_customTextBox) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_customTextBox)
    this
  end

  def jinit(this, p_customTextBox) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, AnimationBehavior.jm_getInstance())
        CustomTextBoxIndexedAnimation.jinitfields(this)
        JR.rput(this, :customTextBox, p_customTextBox)
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :customTextBox), :jm_getTextFieldItem, []), :jm_setForegroundBasicColorP, [p_basicColor])
    end)
  end


  def jm_setBackgroundBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :customTextBox), :jm_getTextFieldItem, []), :jm_setBackgroundBasicColorP, [p_basicColor])
    end)
  end


  def jm_setTextWithOnMeasure(this, p_text, p_textChangeListener) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setText, [p_text])
        JR.rput(this, :textChangeListener, p_textChangeListener)
    end)
  end

  def jm_setTextWithOnMeasure(this, a1, a2), do: JR.scall(IndexedAnimation, :jm_setTextWithOnMeasure, [this, a1, a2])


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.call(JR.get(this, :textChangeListener), :jm_onMeasure, [])
        JR.rput(this, :textChangeListener, GameTextChangeListener.jm_getInstance())
    end)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :lastText) != p_text) || (((p_text != nil) && !(p_text == JR.call(this, :jm_getText, []))))) do
            JR.put(this, :hasChanged, true)
            JR.rput(this, :lastText, p_text)
            JR.call(JR.call(JR.get(this, :customTextBox), :jm_getTextFieldItem, []), :jm_setString, [p_text])
        end
    end)
  end

  def jm_setText(this, a1), do: JR.scall(IndexedAnimation, :jm_setText, [this, a1])


  def jm_getText(this) do
    _ = this
    JR.call(JR.call(JR.get(this, :customTextBox), :jm_getTextFieldItem, []), :jm_getString, [])
  end


  def jm_onEventRaw(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :customTextBox), :jm_onEventRaw, [p_keyCode, p_deviceId, p_repeated])
    end)
  end

  def jm_onEventRaw(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_onEventRaw, [this, a1, a2, a3])


  def jm_getFontHeight(this) do
    _ = this
    JR.call(JR.call(JR.get(this, :customTextBox), :jm_getTextFieldItem, []), :jm_getFontHeight, [])
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :customTextBox), :jm_paintXY, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(IndexedAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])


  def jm_getWidth(this) do
    _ = this
    JR.scall(IndexedAnimation, :jm_getWidth, [this])
  end
end


