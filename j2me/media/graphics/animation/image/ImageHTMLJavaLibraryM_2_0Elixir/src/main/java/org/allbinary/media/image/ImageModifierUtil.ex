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
# package org.allbinary.media.image

defmodule ImageModifierUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :resourceCallbackStrings, nil)
    JR.put(this, :playnUtil, nil)
    JR.put(this, :alphaArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :resourceCallbackStrings, ResourceCallbackStrings.jm_getInstance())
        JR.rput(this, :playnUtil, HTMLPlaynUtil.jm_getInstance())
        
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


  def jm_getInstanceOrCreate() do
    ImageModifierUtil.jnew()
  end


  def jm_setColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_changeColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setAlpha(this, p_originalImage, p_image, p_imageIndex, p_alpha) when is_integer(p_imageIndex) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_alphaF = JR.i2f(p_alpha)
        l_alphaFloat = JR.f32((l_alphaF / 255.0))
        JR.call(this, :jm_setAlphaF, [p_originalImage, p_image, p_imageIndex, l_alphaFloat])
    end)
  end


  def jm_setAlphaF(this, p_originalImage, p_image, p_imageIndex, p_alpha) when is_integer(p_imageIndex) and is_number(p_alpha) do
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.aget(JR.get(this, :alphaArray), p_imageIndex) do
            JR.aset(JR.get(this, :alphaArray), p_imageIndex, false)
            JR.call(this, :jm_setAlpha2, [p_originalImage, p_image, p_imageIndex, p_alpha])
        end
    end)
  end


  def jm_setAlpha2(this, p_originalImage, p_image, p_imageIndex, p_alpha) when is_integer(p_imageIndex) and is_number(p_alpha) do
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        l_htmlImage = p_image
        l_canvasImage = JR.call(l_htmlImage, :jm_getImage, [])
        l_originalPlaynImage = JR.call((p_originalImage), :jm_getImage, [])
        l_canvas = JR.call(JR.get(this, :playnUtil), :jm_getCanvas, [l_canvasImage])
        JR.call(l_canvas, :jm_clear, [])
        JR.call(l_canvas, :jm_setAlpha, [p_alpha])
        JR.call(l_canvas, :jm_draw, [l_originalPlaynImage, 0, 0])
    end)
  end


  def jm_setAlpha3(this, p_image, p_alpha) when is_number(p_alpha) do
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        l_alphaF = p_alpha
        l_alphaFloat = JR.f32((l_alphaF / 255.0))
        l_htmlImage = p_image
        l_canvasImage = JR.call(l_htmlImage, :jm_getImage, [])
        l_canvas = JR.call(JR.get(this, :playnUtil), :jm_getCanvas, [l_canvasImage])
        JR.call(l_canvas, :jm_setAlpha, [l_alphaFloat])
    end)
  end


  def jm_getImageArray(this, p_originalImageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(p_originalImageArray)
        JR.rput(this, :alphaArray, JR.anew(l_size, false, "Z"))
        l_imageArray = JR.anew(l_size, nil)
        (jloop_n75220 = fn jloop_n75220, l_index ->
          if (l_index < l_size) do
            JR.aset(l_imageArray, l_index, JR.aget(p_originalImageArray, l_index))
            JR.call(this, :jm_handleImage, [l_imageArray, l_index, JR.aget(p_originalImageArray, l_index)])
            jloop_n75220.(jloop_n75220, JR.int32(l_index + 1))
          end
        end
        jloop_n75220.(jloop_n75220, 0))
        throw({:jreturn, l_imageArray})
    end)
  end


  def jm_handleImage(this, p_imageArray, p_index, p_image) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image3 = JR.call((p_image), :jm_getImage, [])
        if (l_image3 != nil) do
            if ((JR.call(l_image3, :jm_isReady, []) || (JR.add(JR.call(l_image3, :jm_width, []), JR.call(l_image3, :jm_height, [])) <= 0)) || (JR.call(p_image, :jm_getName, []) == JR.get(JR.get(this, :resourceCallbackStrings), :FROM_DATA))) do
                JR.call(this, :jm_copy, [p_imageArray, p_index, p_image, l_image3])
            else
                l_callback = ImageCopyCallback.jnew(this, this, p_imageArray, p_index, p_image, l_image3)
                JR.call(l_image3, :jm_addCallback, [l_callback])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :resourceCallbackStrings), :NULL)) <> JR.str(JR.call(p_image, :jm_isMutable, [])), this, JR.get(JR.get(this, :resourceCallbackStrings), :HANDLE_IMAGE)])
        end
    end)
  end


  def jm_copy(this, p_imageArray, p_index, p_image, p_image3) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_image2 = MidpImage.jm_createImageWH(JR.int32(JR.call(p_image3, :jm_width, [])), JR.int32(JR.call(p_image3, :jm_height, [])))
            l_graphics = JR.call(l_image2, :jm_getGraphics, [])
            JR.call(l_graphics, :jm_drawImage, [p_image, 0, 0, Anchor.jstatic_TOP_LEFT()])
            JR.aset(p_imageArray, p_index, l_image2)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.get(JR.get(this, :resourceCallbackStrings), :DONE)), this, JR.get(JR.get(this, :resourceCallbackStrings), :HANDLE_IMAGE)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :alphaArray))
        (jloop_n76634 = fn jloop_n76634, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :alphaArray), l_index, true)
            jloop_n76634.(jloop_n76634, JR.int32(l_index + 1))
          end
        end
        jloop_n76634.(jloop_n76634, 0))
    end)
  end
end


