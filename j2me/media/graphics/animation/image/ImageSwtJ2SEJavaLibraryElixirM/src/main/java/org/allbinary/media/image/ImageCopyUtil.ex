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
# package org.allbinary.media.image

defmodule ImageCopyUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createImageForRotation), do: MidpImage
  def jparam_type(:jm_createImage), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageCopyUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameFeatureFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :openGLFeatureFactory, nil)
    JR.put(this, :openGLUtil, nil)
    JR.put(this, :openGLESImageExclusionUtil, nil)
    JR.put(this, :NO_COPY, nil)
    JR.put(this, :UNABLE, nil)
    JR.put(this, :INFORMATION, nil)
    JR.put(this, :LEADERBOARD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
        JR.rput(this, :openGLUtil, OpenGLUtil.jm_getInstance())
        JR.rput(this, :openGLESImageExclusionUtil, OpenGLESImageExclusionUtil.jm_getInstance())
        JR.rput(this, :NO_COPY, "SWT should not copy images after initial loading as the alpha is not honored")
        JR.rput(this, :UNABLE, "Unable to scale image without dimensions")
        JR.rput(this, :INFORMATION, "about_")
        JR.rput(this, :LEADERBOARD, "leaderboard")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageCopyUtil.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_createImageForRotation(this, p_originalImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            JR.lset(f, :image, p_originalImage)
            JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
            throw({:jreturn, JR.lget(f, :image)})
        else
            throw({:jreturn, JR.call(this, :jm_createImage, [p_originalImage])})
        end
    end)
  end


  def jm_createImage(this, p_originalImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_originalImage})
        end
        JR.lset(f, :originalImage2, p_originalImage)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            if (JR.call(p_originalImage, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                l_openGLESImage = SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_originalImage)
                JR.lset(f, :originalImage2, SwtOpenGLESImageBridge.jm_getBitmapImage(l_openGLESImage))
            end
        end
        JR.lset(f, :image, nil)
        if JR.call(JR.lget(f, :originalImage2), :jm_isMutable, []) do
            l_originalMutableImage = JR.lget(f, :originalImage2)
            JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.call(JR.get(l_originalMutableImage, :image), :jm_getImageData, []))))
        else
            l_originalImmutableImage = JR.lget(f, :originalImage2)
            JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.call(JR.get(l_originalImmutableImage, :image), :jm_getImageData, []))))
        end
        JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_createImageWH(this, p_originalImage, p_width, p_height, p_mutable) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_mutable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :originalImage2, p_originalImage)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_originalImage})
        end
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            if SwtOpenGLESImageBridge.jm_isCustomScaling(JR.get(this, :openGLESImageExclusionUtil), p_originalImage) do
                throw({:jreturn, JR.call(this, :jm_createImage2, [p_originalImage, p_width, p_height, p_mutable])})
            end
            if (JR.call(p_originalImage, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                l_openGLESImage = SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_originalImage)
                JR.lset(f, :originalImage2, SwtOpenGLESImageBridge.jm_getBitmapImage(l_openGLESImage))
            end
        end
        JR.lset(f, :image, nil)
        if (JR.call(JR.lget(f, :originalImage2), :jm_isMutable, []) && p_mutable) do
            l_originalMutableImage = JR.lget(f, :originalImage2)
            if (JR.call(l_originalMutableImage, :jm_getImage, []) != nil) do
                JR.lset(f, :imageData2, JR.call(JR.get(l_originalMutableImage, :image), :jm_getImageData, []))
                JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [p_width, p_height]))
                JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
            else
                JR.lset(f, :image, SwtMutableImage.jnew(JR.call(l_originalMutableImage, :jm_getName, []), PostLoadSwtMutableImageProcessor.jnew(l_originalMutableImage)))
            end
        else
            l_originalImmutableImage = JR.lget(f, :originalImage2)
            if (JR.call(l_originalImmutableImage, :jm_getImage, []) != nil) do
                JR.lset(f, :imageData2, JR.call(JR.get(l_originalImmutableImage, :image), :jm_getImageData, []))
                if ((p_width > 0) && (p_height > 0)) do
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [p_width, p_height]))
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(p_originalImage, :jm_getName, []), SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :UNABLE), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(l_originalImmutableImage, :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(l_originalImmutableImage)))
                end
            else
                JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(l_originalImmutableImage, :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(l_originalImmutableImage)))
            end
        end
        JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_createImage2(this, p_originalImage, p_width, p_height, p_mutable) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_mutable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_originalImage2 = p_originalImage
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_originalImage})
        end
        JR.lset(f, :image, nil)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            l_displayInfoSingleton = DisplayInfoSingleton.jm_getInstance()
            if (JR.call(p_originalImage, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_originalImage))
                JR.lset(f, :openGLESImageProperties, JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties))
                l_openGLWidth = JR.call(JR.get(JR.lget(f, :openGLESImage), :openGLBitmap), :jm_getWidth, [])
                l_openGLHeight = JR.call(JR.get(JR.lget(f, :openGLESImage), :openGLBitmap), :jm_getHeight, [])
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, JR.f32((JR.fdiv((JR.i2f(p_width)), JR.i2f(l_openGLWidth))))))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, JR.f32((JR.fdiv((JR.i2f(p_height)), JR.i2f(l_openGLHeight))))))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.75)))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.75)))
                if (rem(JR.call(p_originalImage, :jm_getHeight, []), 2) != 0) do
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleX2) + JR.fdiv(1.0, JR.i2f(l_openGLWidth)))))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleY2) + JR.fdiv(1.0, JR.i2f(l_openGLHeight)))))
                end
                JR.lset(f, :image, SwtOpenGLESImageBridge.jm_asImage(JR.lget(f, :openGLESImage)))
            else
                JR.lset(f, :image, p_originalImage)
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image))))
                JR.lset(f, :openGLESImageProperties, JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, (JR.fdiv((JR.i2f(p_width)), JR.i2f(JR.call(JR.lget(f, :openGLESImage), :jm_getWidth, []))))))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, (JR.fdiv((JR.i2f(p_height)), JR.i2f(JR.call(JR.lget(f, :openGLESImage), :jm_getHeight, []))))))
                if JR.call(JR.call(JR.lget(f, :image), :jm_getName, []), :jm_startsWith, [JR.get(this, :INFORMATION)]) do
                    JR.rput(JR.lget(f, :openGLESImage), :openGLESImageTranslate, OpenGLESDeviceImageTranslate.jnew())
                    JR.lset(f, :openGLESDeviceImageTranslate, JR.get(JR.lget(f, :openGLESImage), :openGLESImageTranslate))
                    JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateX, JR.f32(JR.fdiv((JR.i2f(JR.call(l_displayInfoSingleton, :jm_getLastWidth, [])) / JR.f32(1.4)), JR.get(JR.lget(f, :openGLESImageProperties), :scaleX))))
                    JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateY, JR.f32(JR.fdiv(JR.i2f(div(JR.call(l_displayInfoSingleton, :jm_getLastHeight, []), 4)), JR.get(JR.lget(f, :openGLESImageProperties), :scaleY))))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.25)))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.25)))
                else
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.75)))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.f32((JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.75)))
                    if JR.call(JR.call(JR.lget(f, :image), :jm_getName, []), :jm_startsWith, [JR.get(this, :LEADERBOARD)]) do
                        JR.rput(JR.lget(f, :openGLESImage), :openGLESImageTranslate, OpenGLESDeviceImageTranslate.jnew())
                        JR.lset(f, :openGLESDeviceImageTranslate, JR.get(JR.lget(f, :openGLESImage), :openGLESImageTranslate))
                        JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateX, JR.f32(JR.fdiv(JR.i2f(div(JR.int32(-JR.call(l_displayInfoSingleton, :jm_getLastWidth, [])), 40)), JR.get(JR.lget(f, :openGLESImageProperties), :scaleX))))
                    end
                    if JR.call(JR.call(JR.lget(f, :image), :jm_getName, []), :jm_startsWith, [JR.get(this, :LEADERBOARD)]) do
                        nil
                    else
                        JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, 1.0)
                        JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, 1.0)
                    end
                end
                JR.lset(f, :image, SwtOpenGLESImageBridge.jm_asImage(JR.lget(f, :openGLESImage)))
            end
        else
            if (JR.call(l_originalImage2, :jm_isMutable, []) && p_mutable) do
                l_originalMutableImage = l_originalImage2
                if (JR.call(l_originalMutableImage, :jm_getImage, []) != nil) do
                    JR.lset(f, :imageData2, JR.call(JR.get(l_originalMutableImage, :image), :jm_getImageData, []))
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [p_width, p_height]))
                    JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.lset(f, :image, SwtMutableImage.jnew(JR.call(l_originalMutableImage, :jm_getName, []), PostLoadSwtMutableImageProcessor.jnew(l_originalMutableImage)))
                end
            else
                l_originalImmutableImage = l_originalImage2
                if (JR.call(l_originalImmutableImage, :jm_getImage, []) != nil) do
                    JR.lset(f, :imageData2, JR.call(JR.get(l_originalImmutableImage, :image), :jm_getImageData, []))
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [p_width, p_height]))
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(p_originalImage, :jm_getName, []), SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(l_originalImmutableImage, :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(l_originalImmutableImage)))
                end
            end
            JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_createImageScale(this, p_originalImage, p_canvasScale, p_resize) when is_number(p_canvasScale) and is_boolean(p_resize) do
    p_canvasScale = JR.f32(p_canvasScale)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_originalImage})
        end
        JR.lset(f, :newWidth, JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getWidth, [])) * p_canvasScale)))))
        JR.lset(f, :newHeight, JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getHeight, [])) * p_canvasScale)))))
        if p_resize do
            if (JR.lget(f, :newWidth) < JR.lget(f, :newHeight)) do
                JR.lset(f, :newWidth, JR.lget(f, :newHeight))
            end
            if (JR.lget(f, :newHeight) < JR.lget(f, :newWidth)) do
                JR.lset(f, :newHeight, JR.lget(f, :newWidth))
            end
        end
        l_image = JR.call(this, :jm_createImageWH, [p_originalImage, JR.lget(f, :newWidth), JR.lget(f, :newHeight), true])
        if JR.call(l_image, :jm_isMutable, []) do
            JR.lset(f, :originalImageData, JR.call((JR.call(p_originalImage, :jm_getImage, [])), :jm_getImageData, []))
            l_mutableImage2 = l_image
            JR.lset(f, :halfWidthDelta, div((JR.int32(JR.lget(f, :newWidth) - JR.call(p_originalImage, :jm_getWidth, []))), 2))
            JR.lset(f, :halfHeightDelta, div((JR.int32(JR.lget(f, :newHeight) - JR.call(p_originalImage, :jm_getHeight, []))), 2))
            JR.lset(f, :originalPixelArray, JR.anew(JR.int32(JR.call(p_originalImage, :jm_getWidth, []) * JR.call(p_originalImage, :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :newPixelArray, JR.anew(JR.int32(JR.call(l_image, :jm_getWidth, []) * JR.call(l_image, :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :width, JR.call(p_originalImage, :jm_getWidth, []))
            JR.lset(f, :height, JR.call(p_originalImage, :jm_getHeight, []))
            (jloop_n92709 = fn jloop_n92709, l_i ->
              if (l_i < JR.lget(f, :height)) do
                JR.call(JR.lget(f, :originalImageData), :jm_getPixels, [0, l_i, JR.lget(f, :width), JR.lget(f, :originalPixelArray), (JR.int32(l_i * JR.lget(f, :width)))])
                jloop_n92709.(jloop_n92709, JR.int32(l_i + 1))
              end
            end
            jloop_n92709.(jloop_n92709, 0))
            (jloop_n92859 = fn jloop_n92859, l_index ->
              if (l_index < JR.lget(f, :width)) do
                (jloop_n92867 = fn jloop_n92867, l_index2 ->
                  if (l_index2 < JR.lget(f, :height)) do
                    JR.aset(JR.lget(f, :newPixelArray), JR.int32(l_index + (JR.int32(l_index2 * JR.lget(f, :width)))), JR.aget(JR.lget(f, :originalPixelArray), JR.int32((JR.int32(l_index - JR.lget(f, :halfWidthDelta))) + (JR.int32((JR.int32(l_index2 - JR.lget(f, :halfHeightDelta))) * JR.lget(f, :width))))))
                    jloop_n92867.(jloop_n92867, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n92867.(jloop_n92867, JR.lget(f, :halfHeightDelta)))
                jloop_n92859.(jloop_n92859, JR.int32(l_index + 1))
              end
            end
            jloop_n92859.(jloop_n92859, JR.lget(f, :halfWidthDelta)))
            JR.call(JR.call((JR.call(l_mutableImage2, :jm_getImage, [])), :jm_getImageData, []), :jm_setPixels, [0, 0, JR.call(l_image, :jm_getWidth, []), JR.lget(f, :newPixelArray), 0])
            throw({:jreturn, l_image})
        else
            l_originalImmutableImage = l_image
            JR.lset(f, :originalImageData, JR.call((JR.call(p_originalImage, :jm_getImage, [])), :jm_getImageData, []))
            JR.lset(f, :halfWidthDelta, div((JR.int32(JR.lget(f, :newWidth) - JR.call(p_originalImage, :jm_getWidth, []))), 2))
            JR.lset(f, :halfHeightDelta, div((JR.int32(JR.lget(f, :newHeight) - JR.call(p_originalImage, :jm_getHeight, []))), 2))
            JR.lset(f, :originalPixelArray, JR.anew(JR.int32(JR.call(p_originalImage, :jm_getWidth, []) * JR.call(p_originalImage, :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :newPixelArray, JR.anew(JR.int32(JR.call(l_image, :jm_getWidth, []) * JR.call(l_image, :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :width, JR.call(p_originalImage, :jm_getWidth, []))
            JR.lset(f, :height, JR.call(p_originalImage, :jm_getHeight, []))
            (jloop_n91555 = fn jloop_n91555, l_i ->
              if (l_i < JR.lget(f, :height)) do
                JR.call(JR.lget(f, :originalImageData), :jm_getPixels, [0, l_i, JR.lget(f, :width), JR.lget(f, :originalPixelArray), (JR.int32(l_i * JR.lget(f, :width)))])
                jloop_n91555.(jloop_n91555, JR.int32(l_i + 1))
              end
            end
            jloop_n91555.(jloop_n91555, 0))
            (jloop_n91705 = fn jloop_n91705, l_index ->
              if (l_index < JR.lget(f, :width)) do
                (jloop_n91713 = fn jloop_n91713, l_index2 ->
                  if (l_index2 < JR.lget(f, :height)) do
                    JR.aset(JR.lget(f, :newPixelArray), JR.int32(l_index + (JR.int32(l_index2 * JR.lget(f, :width)))), JR.aget(JR.lget(f, :originalPixelArray), JR.int32((JR.int32(l_index - JR.lget(f, :halfWidthDelta))) + (JR.int32((JR.int32(l_index2 - JR.lget(f, :halfHeightDelta))) * JR.lget(f, :width))))))
                    jloop_n91713.(jloop_n91713, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n91713.(jloop_n91713, JR.lget(f, :halfHeightDelta)))
                jloop_n91705.(jloop_n91705, JR.int32(l_index + 1))
              end
            end
            jloop_n91705.(jloop_n91705, JR.lget(f, :halfWidthDelta)))
            JR.call(JR.call((JR.call(l_originalImmutableImage, :jm_getImage, [])), :jm_getImageData, []), :jm_setPixels, [0, 0, JR.call(l_image, :jm_getWidth, []), JR.lget(f, :newPixelArray), 0])
            throw({:jreturn, l_image})
        end
    end)
  end
end


