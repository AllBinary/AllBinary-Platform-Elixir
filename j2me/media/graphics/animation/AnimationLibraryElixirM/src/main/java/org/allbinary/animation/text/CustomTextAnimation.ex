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
# package org.allbinary.animation.text

defmodule CustomTextAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TextAnimation
  def jinterfaces(), do: [TextInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :fontDebugFactory, nil)
    JR.put(this, :fontSize, 0)
    JR.put(this, :font, nil)
    JR.put(this, :lastText, nil)
    JR.put(this, :hasChanged, false)
    JR.put(this, :textWidth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :fontDebugFactory, FontDebugFactory.jm_getInstance())
        
        
        JR.rput(this, :lastText, JR.get(StringUtil.jm_getInstance(), :INIT_STRING))
        JR.put(this, :hasChanged, true)
        
    nil
  end


  def jnew(p_text, p_fontSize, p_animationBehavior) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_fontSize) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text, p_fontSize, p_animationBehavior)
    this
  end

  def jinit(this, p_text, p_fontSize, p_animationBehavior) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_fontSize) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TextAnimation.jinit(this, p_text, p_animationBehavior)
        CustomTextAnimation.jinitfields(this)
        JR.put(this, :fontSize, p_fontSize)
        JR.rput(this, :font, MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), p_fontSize))
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_existingFont = JR.call(p_graphics, :jm_getFont, [])
        JR.call(JR.get(this, :fontDebugFactory), :jm_setFont, [JR.get(this, :font), p_graphics])
        JR.scall(TextAnimation, :jm_paintXYNoUpdate, [this, p_graphics, p_x, p_y])
        JR.call(JR.get(this, :fontDebugFactory), :jm_setFont, [l_existingFont, p_graphics])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(TextAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_setScale(this, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_scaleX != p_scaleY) do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        JR.put(this, :hasChanged, true)
        JR.rput(this, :font, MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), JR.int32(JR.d2i(((JR.i2f(JR.get(this, :fontSize)) * p_scaleX))))))
    end)
  end

  def jm_setScale(this, a1, a2), do: JR.scall(TextAnimation, :jm_setScale, [this, a1, a2])


  def jm_setTextWithOnMeasure(this, p_text, p_textChangeListener) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(TextAnimation, :jm_setTextWithOnMeasure, [this, p_text, p_textChangeListener])
    end)
  end

  def jm_setTextWithOnMeasure(this, a1, a2), do: JR.scall(TextAnimation, :jm_setTextWithOnMeasure, [this, a1, a2])


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :lastText) != p_text) do
            JR.put(this, :hasChanged, true)
            JR.rput(this, :lastText, p_text)
            JR.scall(TextAnimation, :jm_setText, [this, p_text])
        end
    end)
  end

  def jm_setText(this, a1), do: JR.scall(TextAnimation, :jm_setText, [this, a1])


  def jm_getText(this) do
    _ = this
    JR.get(this, :lastText)
  end


  def jm_getWidth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :hasChanged) do
            JR.put(this, :textWidth, JR.call(JR.get(this, :font), :jm_stringWidth, [JR.aget(JR.get(this, :textArrayP), 0)]))
            JR.put(this, :hasChanged, false)
        end
        throw({:jreturn, JR.get(this, :textWidth)})
    end)
  end


  def jm_getFontHeight(this) do
    _ = this
    JR.call(JR.get(this, :font), :jm_getHeight, [])
  end
end


