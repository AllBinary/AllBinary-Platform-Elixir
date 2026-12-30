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

defmodule TextAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_isFontTextureOffset, 0), do: true
  def jstatic_method?(:jm_setFontTextureOffset, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setText), do: String
  def jparam_type(_), do: nil

def jstatic_fontTextureOffset(), do: JR.static_get(__MODULE__, :fontTextureOffset, fn -> true end)
  def jstatic_set_fontTextureOffset(value), do: JR.static_put(__MODULE__, :fontTextureOffset, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :textArrayP, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :fontHeight, 0)
    JR.put(this, :offsetY, 0)
    JR.put(this, :textChangeListener, nil)
    JR.put(this, :hasTextAlpha, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.rput(this, :textArrayP, JR.get(StringUtil.jm_getInstance(), :ONE_EMPTY_STRING_ARRAY))
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        JR.put(this, :fontHeight, 0)
        JR.put(this, :offsetY, 0)
        JR.rput(this, :textChangeListener, GameTextChangeListener.jm_getInstance())
        
    nil
  end


  def jm_isFontTextureOffset() do
    TextAnimation.jstatic_fontTextureOffset()
  end


  def jm_setFontTextureOffset(p_fontTextureOffset) when is_boolean(p_fontTextureOffset) do
    JR.method(fn ->
      _ = nil
        TextAnimation.jstatic_set_fontTextureOffset(p_fontTextureOffset)
    end)
  end

  def jm_setFontTextureOffset(a1), do: JR.scall(IndexedAnimation, :jm_setFontTextureOffset, [a1])


  def jnew(p_text, p_animationBehavior) when (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text, p_animationBehavior)
    this
  end

  def jinit(this, p_text, p_animationBehavior) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        TextAnimation.jinitfields(this)
        JR.call(this, :jm_setText, [p_text])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        l_adjustedFontHeight = JR.int32(JR.d2i(-(((JR.get(this, :fontHeight) * 1.0) * 2.00))))
        JR.put(this, :offsetY, (if (TextAnimation.jstatic_fontTextureOffset() && JR.call(SWTJOGLProcessor.jm_getInstance(), :jm_isJOGL, [])), do: l_adjustedFontHeight, else: 0))
        JR.call(JR.get(this, :textChangeListener), :jm_onMeasure, [])
        JR.rput(this, :textChangeListener, GameTextChangeListener.jm_getInstance())
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(this, :jm_paintXYNoUpdate, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(IndexedAnimation, :jm_setAlpha, [this, p_alpha])
        JR.put(this, :hasTextAlpha, true)
    end)
  end

  def jm_setAlpha(this, a1), do: JR.scall(IndexedAnimation, :jm_setAlpha, [this, a1])


  def jm_paintXYNoUpdate(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :hasTextAlpha) || (JR.get(this, :alphaP) >= 255)) do
            JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
            __MODULE__.jm_drawLines(this, p_graphics, p_x, p_y)
        else
            if (JR.get(this, :alphaP) > 0) do
            l_previousColor = JR.call(p_graphics, :jm_getColor, [])
            try do
                l_color = JR.bit_or((JR.int32(Bitwise.bsl(JR.get(this, :alphaP), 24))), (Bitwise.band(JR.call(this, :jm_getColor, []), JR.int32(0x00ffffff))))
                JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), l_color])
                __MODULE__.jm_drawLines(this, p_graphics, p_x, p_y)
            after
                JR.call(p_graphics, :jm_setColor, [l_previousColor])
            end
        end
        end
    end)
  end

  def jm_paintXYNoUpdate(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXYNoUpdate, [this, a1, a2, a3])


  def jm_drawLines(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :textArrayP))
        (jloop_n78110 = fn jloop_n78110, l_index ->
          if (l_index < l_size) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :textArrayP), l_index), p_x, JR.int32(JR.int32(p_y + JR.get(this, :offsetY)) + (JR.int32(l_index * JR.get(this, :fontHeight)))), JR.get(this, :anchor)])
            jloop_n78110.(jloop_n78110, JR.int32(l_index + 1))
          end
        end
        jloop_n78110.(jloop_n78110, 0))
    end)
  end

  def jm_drawLines(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_drawLines, [this, a1, a2, a3])


  def jm_setTextWithOnMeasure(this, p_text, p_textChangeListener) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setText, [p_text])
        JR.rput(this, :textChangeListener, p_textChangeListener)
    end)
  end

  def jm_setTextWithOnMeasure(this, a1, a2), do: JR.scall(IndexedAnimation, :jm_setTextWithOnMeasure, [this, a1, a2])


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = BasicArrayListD.jnew()
        if (JR.string_length(p_text) > 0) do
            JR.lset(f, :index, 0)
            JR.lset(f, :startIndex, 0)
            JR.lset(f, :endIndex, 0)
            JR.jwhile(fn -> (JR.lget(f, :index) >= 0) end, fn ->
                JR.lset(f, :startIndex, JR.lget(f, :index))
                JR.lset(f, :index, JR.index_of(p_text, ?\n))
                JR.lset(f, :endIndex, JR.lget(f, :index))
                if (JR.lget(f, :index) < 0) do
                    JR.lset(f, :endIndex, JR.string_length(p_text))
                end
                JR.call(l_list, :jm_add, [JR.substring(p_text, JR.lget(f, :startIndex), JR.lget(f, :endIndex))])
                if (JR.lget(f, :index) < 0) do
                    throw(:jbreak)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
        end
        if (JR.call(l_list, :jm_size, []) > 0) do
            l_textArray = JR.anew(JR.call(l_list, :jm_size, []), nil)
            l_size = JR.call(l_list, :jm_size, [])
            (jloop_n79205 = fn jloop_n79205, l_index ->
              if (l_index < l_size) do
                JR.aset(l_textArray, l_index, JR.call(l_list, :jm_get, [l_index]))
                jloop_n79205.(jloop_n79205, JR.int32(l_index + 1))
              end
            end
            jloop_n79205.(jloop_n79205, 0))
            JR.rput(this, :textArrayP, l_textArray)
        else
            JR.rput(this, :textArrayP, JR.get(StringUtil.jm_getInstance(), :ONE_EMPTY_STRING_ARRAY))
        end
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end

  def jm_setText(this, a1), do: JR.scall(IndexedAnimation, :jm_setText, [this, a1])


  def jm_getTextArray(this) do
    _ = this
    JR.get(this, :textArrayP)
  end


  def jm_getFontHeight(this) do
    _ = this
    JR.get(this, :fontHeight)
  end
end


