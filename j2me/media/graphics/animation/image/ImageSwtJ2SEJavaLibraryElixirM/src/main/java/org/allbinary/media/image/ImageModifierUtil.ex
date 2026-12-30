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

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageModifierUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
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
    JR.class_init(__MODULE__)
    ImageModifierUtil.jstatic_instance()
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(p_image, :jm_isMutable, []) do
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        l_r = JR.get(p_basicColor, :red)
        l_g = JR.get(p_basicColor, :green)
        l_b = JR.get(p_basicColor, :blue)
        l_imageData = JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, [])
        if (JR.get(l_imageData, :depth) == 24) do
            l_width = JR.get(l_imageData, :width)
            l_height = JR.get(l_imageData, :height)
            l_bytesPerPixel = JR.divide(JR.get(l_imageData, :depth), J.Byte.jstatic_SIZE())
            JR.lset(f, :rx, 0)
            JR.lset(f, :gx, 0)
            JR.lset(f, :bx, 0)
            JR.lset(f, :index3, 0)
            (jloop_n75505 = fn jloop_n75505, l_index ->
              if (l_index < l_width) do
                (jloop_n75513 = fn jloop_n75513, l_index2 ->
                  if (l_index2 < l_height) do
                    JR.lset(f, :index3, JR.int32((JR.int32(l_index2 * JR.get(l_imageData, :bytesPerLine))) + (JR.int32(l_index * l_bytesPerPixel))))
                    JR.lset(f, :rx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.lget(f, :index3)), JR.int32(0xFF))), 16)))
                    JR.lset(f, :gx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index3) + 1)), JR.int32(0xFF))), 8)))
                    JR.lset(f, :bx, (JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index3) + 2)), JR.int32(0xFF))))
                    if (((JR.lget(f, :rx) != 0) || (JR.lget(f, :gx) != 0)) || (JR.lget(f, :bx) != 0)) do
                        JR.aset(JR.get(l_imageData, :data), JR.lget(f, :index3), JR.int8(l_r))
                        JR.aset(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index3) + 1), JR.int8(l_g))
                        JR.aset(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index3) + 2), JR.int8(l_b))
                    end
                    jloop_n75513.(jloop_n75513, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n75513.(jloop_n75513, 0))
                jloop_n75505.(jloop_n75505, JR.int32(l_index + 1))
              end
            end
            jloop_n75505.(jloop_n75505, 0))
        end
    end)
  end


  def jm_changeColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(p_image, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                l_openGLESImage = SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_image)
                JR.rput(l_openGLESImage, :imageProcessor, ModifierOpenGLESImageProcessor.jm_getInstance())
                JR.put(JR.get(l_openGLESImage, :openGLESImageProperties), :redf, JR.call(p_basicColor, :jm_getRedComponent, []))
                JR.put(JR.get(l_openGLESImage, :openGLESImageProperties), :greenf, JR.call(p_basicColor, :jm_getGreenComponent, []))
                JR.put(JR.get(l_openGLESImage, :openGLESImageProperties), :bluef, JR.call(p_basicColor, :jm_getBlueComponent, []))
                throw({:jreturn, nil})
            end
        end
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(p_image, :jm_isMutable, []) do
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        l_MAX = 255.0
        l_r = JR.f32(JR.fdiv(((JR.get(p_basicColor, :red) * 1.0)), l_MAX))
        l_g = JR.f32(JR.fdiv(((JR.get(p_basicColor, :green) * 1.0)), l_MAX))
        l_b = JR.f32(JR.fdiv(((JR.get(p_basicColor, :blue) * 1.0)), l_MAX))
        JR.lset(f, :rx, 0)
        JR.lset(f, :gx, 0)
        JR.lset(f, :bx, 0)
        l_imageData = JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, [])
        if (JR.get(l_imageData, :depth) == 24) do
            l_size = JR.alength(JR.get(l_imageData, :data))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lset(f, :index, JR.int32(JR.lget(f, :index) + 4)) end, fn ->
                JR.lset(f, :rx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.lget(f, :index)), JR.int32(0xFF))), 16)))
                JR.lset(f, :gx, JR.int32(Bitwise.bsl((JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index) + 1)), JR.int32(0xFF))), 8)))
                JR.lset(f, :bx, (JR.bit_and(JR.aget(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index) + 2)), JR.int32(0xFF))))
                JR.lset(f, :rx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :rx)) * l_r))))
                JR.lset(f, :gx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :gx)) * l_g))))
                JR.lset(f, :bx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :bx)) * l_b))))
                JR.aset(JR.get(l_imageData, :data), JR.lget(f, :index), JR.int8(JR.lget(f, :rx)))
                JR.aset(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index) + 1), JR.int8(JR.lget(f, :gx)))
                JR.aset(JR.get(l_imageData, :data), JR.int32(JR.lget(f, :index) + 2), JR.int8(JR.lget(f, :bx)))
            end)
        end
    end)
  end


  def jm_setAlpha(this, p_unusedOriginalImage, p_image, p_imageIndex, p_alphaInt) when is_integer(p_imageIndex) and is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(p_image, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                l_openGLESImage = SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_image)
                JR.rput(l_openGLESImage, :imageProcessor, ModifierOpenGLESImageProcessor.jm_getInstance())
                JR.put(JR.get(l_openGLESImage, :openGLESImageProperties), :alphaf, JR.f32(((JR.i2f(p_alphaInt)) / 255.0)))
                throw({:jreturn, nil})
            end
        end
        JR.call(this, :jm_setAlphaSWT, [p_image, p_alphaInt])
    end)
  end


  def jm_setAlphaSWT(this, p_image, p_alphaInt) when is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_alpha = JR.int8(p_alphaInt)
        JR.lset(f, :newBufferedImage, nil)
        if JR.call(p_image, :jm_isMutable, []) do
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        else
            JR.lset(f, :swtImage, p_image)
            JR.lset(f, :newBufferedImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
        end
        JR.rput(JR.call(JR.lget(f, :newBufferedImage), :jm_getImageData, []), :alpha, l_alpha)
    end)
  end


  def jm_getImageArray(this, p_originalImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_newImageArray = JR.anew(JR.alength(p_originalImageArray), nil)
            l_size = JR.alength(l_newImageArray)
            JR.lset(f, :originalImage, nil)
            (jloop_n79277 = fn jloop_n79277, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :originalImage, JR.aget(p_originalImageArray, l_index))
                l_image = JR.call(JR.get(this, :imageCopyUtil), :jm_createImage, [JR.lget(f, :originalImage)])
                JR.aset(l_newImageArray, l_index, l_image)
                jloop_n79277.(jloop_n79277, JR.int32(l_index + 1))
              end
            end
            jloop_n79277.(jloop_n79277, 0))
            throw({:jreturn, l_newImageArray})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, "getImageArray", JR.lget(f, :e))
            throw({:jreturn, p_originalImageArray})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_handleImage(this, p_imageArray, p_index, p_image) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


