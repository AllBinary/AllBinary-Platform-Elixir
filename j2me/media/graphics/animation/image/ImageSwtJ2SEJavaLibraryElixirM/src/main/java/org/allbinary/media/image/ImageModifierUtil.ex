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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageModifierUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :imageCopyUtil, nil)
    JR.put(this, :features, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.put(this, :features, Features.jm_getInstance())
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageModifierUtil.jstatic_instance()})
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicColor, p_basicColor)
        nil
    end)
  end


  def jm_setColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unusedOriginalImage, p_unusedOriginalImage)
      JR.lset(f, :image, p_image)
      JR.lset(f, :imageIndex, p_imageIndex)
      JR.lset(f, :basicColor, p_basicColor)
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        JR.lset(f, :r, JR.get(JR.lget(f, :basicColor), :red))
        JR.lset(f, :g, JR.get(JR.lget(f, :basicColor), :green))
        JR.lset(f, :b, JR.get(JR.lget(f, :basicColor), :blue))
        JR.lset(f, :width, JR.call(JR.lget(f, :image), :jm_getWidth, []))
        JR.lset(f, :height, JR.call(JR.lget(f, :image), :jm_getHeight, []))
        JR.lset(f, :imageData, JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, []))
        if (JR.get(JR.lget(f, :imageData), :depth) == 24) do
            JR.lset(f, :rx, 0)
            JR.lset(f, :gx, 0)
            JR.lset(f, :bx, 0)
            JR.lset(f, :index3, 0)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :width)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :index2, 0)
                JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                    JR.lset(f, :index3, JR.add(((JR.lget(f, :index2) * JR.get(JR.lget(f, :imageData), :bytesPerLine))), (JR.int32(JR.lget(f, :index) * 4))))
                    JR.lset(f, :rx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.lget(f, :index3)), JR.int32(0xFF))), 16)))
                    JR.lset(f, :gx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index3) + 1)), JR.int32(0xFF))), 8)))
                    JR.lset(f, :bx, (JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index3) + 2)), JR.int32(0xFF))))
                    if (((JR.lget(f, :rx) != 0) || (JR.lget(f, :gx) != 0)) || (JR.lget(f, :bx) != 0)) do
                        JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.lget(f, :index3), JR.int8(JR.lget(f, :r)))
                        JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index3) + 1), JR.int8(JR.lget(f, :g)))
                        JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index3) + 2), JR.int8(JR.lget(f, :b)))
                    end
                end)
            end)
        end
    end)
  end


  def jm_changeColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unusedOriginalImage, p_unusedOriginalImage)
      JR.lset(f, :image, p_image)
      JR.lset(f, :imageIndex, p_imageIndex)
      JR.lset(f, :basicColor, p_basicColor)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(JR.lget(f, :image), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :image)))
                JR.put(JR.lget(f, :openGLESImage), :imageProcessor, ModifierOpenGLESImageProcessor.jm_getInstance())
                JR.put(JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties), :redf, JR.call(JR.lget(f, :basicColor), :jm_getRedComponent, []))
                JR.put(JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties), :greenf, JR.call(JR.lget(f, :basicColor), :jm_getGreenComponent, []))
                JR.put(JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties), :bluef, JR.call(JR.lget(f, :basicColor), :jm_getBlueComponent, []))
                throw({:jreturn, nil})
            end
        end
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        JR.lset(f, :MAX, 255.0)
        JR.lset(f, :r, (((JR.get(JR.lget(f, :basicColor), :red) * 1.0)) / JR.lget(f, :MAX)))
        JR.lset(f, :g, (((JR.get(JR.lget(f, :basicColor), :green) * 1.0)) / JR.lget(f, :MAX)))
        JR.lset(f, :b, (((JR.get(JR.lget(f, :basicColor), :blue) * 1.0)) / JR.lget(f, :MAX)))
        JR.lset(f, :rx, 0)
        JR.lset(f, :gx, 0)
        JR.lset(f, :bx, 0)
        JR.lset(f, :imageData, JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, []))
        if (JR.get(JR.lget(f, :imageData), :depth) == 24) do
            JR.lset(f, :size, JR.alength(JR.get(JR.lget(f, :imageData), :data)))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lset(f, :index, JR.int32(JR.lget(f, :index) + 4)) end, fn ->
                JR.lset(f, :rx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.lget(f, :index)), JR.int32(0xFF))), 16)))
                JR.lset(f, :gx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index) + 1)), JR.int32(0xFF))), 8)))
                JR.lset(f, :bx, (JR.bit_and(JR.aget(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index) + 2)), JR.int32(0xFF))))
                JR.lset(f, :rx, JR.int32(JR.d2i((JR.lget(f, :rx) * JR.lget(f, :r)))))
                JR.lset(f, :gx, JR.int32(JR.d2i((JR.lget(f, :gx) * JR.lget(f, :g)))))
                JR.lset(f, :bx, JR.int32(JR.d2i((JR.lget(f, :bx) * JR.lget(f, :b)))))
                JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.lget(f, :index), JR.int8(JR.lget(f, :rx)))
                JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index) + 1), JR.int8(JR.lget(f, :gx)))
                JR.aset(JR.get(JR.lget(f, :imageData), :data), JR.int32(JR.lget(f, :index) + 2), JR.int8(JR.lget(f, :bx)))
            end)
        end
    end)
  end


  def jm_setAlpha(this, p_unusedOriginalImage, p_image, p_imageIndex, p_alphaInt) when is_integer(p_imageIndex) and is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unusedOriginalImage, p_unusedOriginalImage)
      JR.lset(f, :image, p_image)
      JR.lset(f, :imageIndex, p_imageIndex)
      JR.lset(f, :alphaInt, p_alphaInt)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(JR.lget(f, :image), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :image)))
                JR.put(JR.lget(f, :openGLESImage), :imageProcessor, ModifierOpenGLESImageProcessor.jm_getInstance())
                JR.put(JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties), :alphaf, (((JR.lget(f, :alphaInt) * 1.0)) / 255.0))
                throw({:jreturn, nil})
            end
        end
        JR.call(this, :jm_setAlphaSWT, [JR.lget(f, :image), JR.lget(f, :alphaInt)])
    end)
  end


  def jm_setAlphaSWT(this, p_image, p_alphaInt) when is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
      JR.lset(f, :alphaInt, p_alphaInt)
        JR.lset(f, :alpha, JR.int8(JR.lget(f, :alphaInt)))
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        JR.put(JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, []), :alpha, JR.lget(f, :alpha))
    end)
  end


  def jm_getImageArray(this, p_originalImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImageArray, p_originalImageArray)
        try do
            JR.lset(f, :newImageArray, JR.anew(JR.alength(JR.lget(f, :originalImageArray)), nil))
            JR.lset(f, :size, JR.alength(JR.lget(f, :newImageArray)))
            JR.lset(f, :originalImage, nil)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :originalImage, JR.aget(JR.lget(f, :originalImageArray), JR.lget(f, :index)))
                JR.lset(f, :image, JR.call(JR.get(this, :imageCopyUtil), :jm_createImage, [JR.lget(f, :originalImage)]))
                JR.aset(JR.lget(f, :newImageArray), JR.lget(f, :index), JR.lget(f, :image))
            end)
            throw({:jreturn, JR.lget(f, :newImageArray)})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            PreLogUtil.jm_putOE(JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "getImageArray", JR.lget(f, :e))
            throw({:jreturn, JR.lget(f, :originalImageArray)})
        end
    end)
  end


  def jm_handleImage(this, p_imageArray, p_index, p_image) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :imageArray, p_imageArray)
      JR.lset(f, :index, p_index)
      JR.lset(f, :image, p_image)
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end
end


