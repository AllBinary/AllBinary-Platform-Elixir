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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createImageForRotation), do: MidpImage
  def jparam_type(:jm_createImage), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageCopyUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.put(this, :features, Features.jm_getInstance())
        JR.put(this, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
        JR.put(this, :openGLUtil, OpenGLUtil.jm_getInstance())
        JR.put(this, :openGLESImageExclusionUtil, OpenGLESImageExclusionUtil.jm_getInstance())
        JR.put(this, :NO_COPY, "SWT should not copy images after initial loading as the alpha is not honored")
        JR.put(this, :UNABLE, "Unable to scale image without dimensions")
        JR.put(this, :INFORMATION, "about_")
        JR.put(this, :LEADERBOARD, "leaderboard")
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageCopyUtil.jstatic_instance()})
    end)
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
      JR.lset(f, :originalImage, p_originalImage)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            JR.lset(f, :image, JR.lget(f, :originalImage))
            JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
            throw({:jreturn, JR.lget(f, :image)})
        else
            throw({:jreturn, JR.call(this, :jm_createImage, [JR.lget(f, :originalImage)])})
        end
    end)
  end


  def jm_createImage(this, p_originalImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImage, p_originalImage)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :originalImage)})
        end
        JR.lset(f, :originalImage2, JR.lget(f, :originalImage))
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            if (JR.call(JR.lget(f, :originalImage), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :originalImage)))
                JR.lset(f, :originalImage2, SwtOpenGLESImageBridge.jm_getBitmapImage(JR.lget(f, :openGLESImage)))
            end
        end
        JR.lset(f, :image, nil)
        if JR.call(JR.lget(f, :originalImage2), :jm_isMutable, []) do
            JR.lset(f, :originalMutableImage, JR.lget(f, :originalImage2))
            JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.call(JR.get(JR.lget(f, :originalMutableImage), :image), :jm_getImageData, []))))
        else
            JR.lset(f, :originalImmutableImage, JR.lget(f, :originalImage2))
            JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.call(JR.get(JR.lget(f, :originalImmutableImage), :image), :jm_getImageData, []))))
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
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :mutable, p_mutable)
        JR.lset(f, :originalImage2, JR.lget(f, :originalImage))
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :originalImage)})
        end
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            if SwtOpenGLESImageBridge.jm_isCustomScaling(JR.get(this, :openGLESImageExclusionUtil), JR.lget(f, :originalImage)) do
                throw({:jreturn, JR.call(this, :jm_createImage2, [JR.lget(f, :originalImage), JR.lget(f, :width), JR.lget(f, :height), JR.lget(f, :mutable)])})
            end
            if (JR.call(JR.lget(f, :originalImage), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :originalImage)))
                JR.lset(f, :originalImage2, SwtOpenGLESImageBridge.jm_getBitmapImage(JR.lget(f, :openGLESImage)))
            end
        end
        JR.lset(f, :image, nil)
        if (JR.call(JR.lget(f, :originalImage2), :jm_isMutable, []) && JR.lget(f, :mutable)) do
            JR.lset(f, :originalMutableImage, JR.lget(f, :originalImage2))
            if (JR.call(JR.lget(f, :originalMutableImage), :jm_getImage, []) != nil) do
                JR.lset(f, :imageData2, JR.call(JR.get(JR.lget(f, :originalMutableImage), :image), :jm_getImageData, []))
                JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [JR.lget(f, :width), JR.lget(f, :height)]))
                JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
            else
                JR.lset(f, :image, SwtMutableImage.jnew(JR.call(JR.lget(f, :originalMutableImage), :jm_getName, []), PostLoadSwtMutableImageProcessor.jnew(JR.lget(f, :originalMutableImage))))
            end
        else
            JR.lset(f, :originalImmutableImage, JR.lget(f, :originalImage2))
            if (JR.call(JR.lget(f, :originalImmutableImage), :jm_getImage, []) != nil) do
                JR.lset(f, :imageData2, JR.call(JR.get(JR.lget(f, :originalImmutableImage), :image), :jm_getImageData, []))
                if ((JR.lget(f, :width) > 0) && (JR.lget(f, :height) > 0)) do
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [JR.lget(f, :width), JR.lget(f, :height)]))
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(JR.lget(f, :originalImage), :jm_getName, []), SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :UNABLE), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(JR.lget(f, :originalImmutableImage), :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(JR.lget(f, :originalImmutableImage))))
                end
            else
                JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(JR.lget(f, :originalImmutableImage), :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(JR.lget(f, :originalImmutableImage))))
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
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :mutable, p_mutable)
        JR.lset(f, :originalImage2, JR.lget(f, :originalImage))
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :originalImage)})
        end
        JR.lset(f, :image, nil)
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :openGLFeatureFactory), :OPENGL)]) do
            JR.lset(f, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
            if (JR.call(JR.lget(f, :originalImage), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :originalImage)))
                JR.lset(f, :openGLESImageProperties, JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties))
                JR.lset(f, :openGLWidth, JR.call(JR.get(JR.lget(f, :openGLESImage), :openGLBitmap), :jm_getWidth, []))
                JR.lset(f, :openGLHeight, JR.call(JR.get(JR.lget(f, :openGLESImage), :openGLBitmap), :jm_getHeight, []))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, ((((JR.lget(f, :width) * 1.0)) / (JR.lget(f, :openGLWidth) * 1.0))))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.get(JR.lget(f, :openGLESImageProperties), :scaleX2))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, ((((JR.lget(f, :height) * 1.0)) / (JR.lget(f, :openGLHeight) * 1.0))))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.get(JR.lget(f, :openGLESImageProperties), :scaleY2))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.75))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.75))
                if (JR.jrem(JR.call(JR.lget(f, :originalImage), :jm_getHeight, []), 2) != 0) do
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, JR.add(JR.get(JR.lget(f, :openGLESImageProperties), :scaleX2), (1.0 / (JR.lget(f, :openGLWidth) * 1.0))))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, JR.add(JR.get(JR.lget(f, :openGLESImageProperties), :scaleY2), (1.0 / (JR.lget(f, :openGLHeight) * 1.0))))
                end
                JR.lset(f, :image, SwtOpenGLESImageBridge.jm_asImage(JR.lget(f, :openGLESImage)))
            else
                JR.lset(f, :image, JR.lget(f, :originalImage))
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image))))
                JR.lset(f, :openGLESImageProperties, JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX2, (((((JR.lget(f, :width) * 1.0)) / JR.call(JR.lget(f, :openGLESImage), :jm_getWidth, []))) * 1.0))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, JR.get(JR.lget(f, :openGLESImageProperties), :scaleX2))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY2, (((((JR.lget(f, :height) * 1.0)) / JR.call(JR.lget(f, :openGLESImage), :jm_getHeight, []))) * 1.0))
                JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, JR.get(JR.lget(f, :openGLESImageProperties), :scaleY2))
                if JR.call(JR.call(JR.lget(f, :image), :jm_getName, []), :jm_startsWith, [JR.get(this, :INFORMATION)]) do
                    JR.put(JR.lget(f, :openGLESImage), :openGLESImageTranslate, OpenGLESDeviceImageTranslate.jnew())
                    JR.lset(f, :openGLESDeviceImageTranslate, JR.get(JR.lget(f, :openGLESImage), :openGLESImageTranslate))
                    JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateX, JR.divide((JR.call(JR.lget(f, :displayInfoSingleton), :jm_getLastWidth, []) / 1.4), JR.get(JR.lget(f, :openGLESImageProperties), :scaleX)))
                    JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateY, JR.divide(JR.divide(JR.call(JR.lget(f, :displayInfoSingleton), :jm_getLastHeight, []), 4), JR.get(JR.lget(f, :openGLESImageProperties), :scaleY)))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.25))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.25))
                else
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleX, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleX) * 0.75))
                    JR.put(JR.lget(f, :openGLESImageProperties), :scaleY, (JR.get(JR.lget(f, :openGLESImageProperties), :scaleY) * 0.75))
                    if JR.call(JR.call(JR.lget(f, :image), :jm_getName, []), :jm_startsWith, [JR.get(this, :LEADERBOARD)]) do
                        JR.put(JR.lget(f, :openGLESImage), :openGLESImageTranslate, OpenGLESDeviceImageTranslate.jnew())
                        JR.lset(f, :openGLESDeviceImageTranslate, JR.get(JR.lget(f, :openGLESImage), :openGLESImageTranslate))
                        JR.put(JR.lget(f, :openGLESDeviceImageTranslate), :translateX, JR.divide(JR.divide(-JR.call(JR.lget(f, :displayInfoSingleton), :jm_getLastWidth, []), 40), JR.get(JR.lget(f, :openGLESImageProperties), :scaleX)))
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
            if (JR.call(JR.lget(f, :originalImage2), :jm_isMutable, []) && JR.lget(f, :mutable)) do
                JR.lset(f, :originalMutableImage, JR.lget(f, :originalImage2))
                if (JR.call(JR.lget(f, :originalMutableImage), :jm_getImage, []) != nil) do
                    JR.lset(f, :imageData2, JR.call(JR.get(JR.lget(f, :originalMutableImage), :image), :jm_getImageData, []))
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [JR.lget(f, :width), JR.lget(f, :height)]))
                    JR.lset(f, :image, SwtMutableImage.jnew(SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.lset(f, :image, SwtMutableImage.jnew(JR.call(JR.lget(f, :originalMutableImage), :jm_getName, []), PostLoadSwtMutableImageProcessor.jnew(JR.lget(f, :originalMutableImage))))
                end
            else
                JR.lset(f, :originalImmutableImage, JR.lget(f, :originalImage2))
                if (JR.call(JR.lget(f, :originalImmutableImage), :jm_getImage, []) != nil) do
                    JR.lset(f, :imageData2, JR.call(JR.get(JR.lget(f, :originalImmutableImage), :image), :jm_getImageData, []))
                    JR.lset(f, :imageData, JR.call(JR.lget(f, :imageData2), :jm_scaledTo, [JR.lget(f, :width), JR.lget(f, :height)]))
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(JR.lget(f, :originalImage), :jm_getName, []), SwtDeviceComponent.jm_createImage(JR.lget(f, :imageData))))
                else
                    JR.lset(f, :image, SwtImmutableImage.jnew(JR.call(JR.lget(f, :originalImmutableImage), :jm_getName, []), PostLoadSwtImmutableImageProcessor.jnew(JR.lget(f, :originalImmutableImage))))
                end
            end
            JR.lset(f, :image, SwtOpenGLESImageBridge.jm_addImage(JR.get(this, :openGLUtil), JR.lget(f, :image)))
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_createImageScale(this, p_originalImage, p_canvasScale, p_resize) when is_number(p_canvasScale) and is_boolean(p_resize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :canvasScale, p_canvasScale)
      JR.lset(f, :resize, p_resize)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :originalImage)})
        end
        JR.lset(f, :newWidth, JR.int32(((JR.call(JR.lget(f, :originalImage), :jm_getWidth, []) * JR.lget(f, :canvasScale)))))
        JR.lset(f, :newHeight, JR.int32(((JR.call(JR.lget(f, :originalImage), :jm_getHeight, []) * JR.lget(f, :canvasScale)))))
        if JR.lget(f, :resize) do
            if (JR.lget(f, :newWidth) < JR.lget(f, :newHeight)) do
                JR.lset(f, :newWidth, JR.lget(f, :newHeight))
            end
            if (JR.lget(f, :newHeight) < JR.lget(f, :newWidth)) do
                JR.lset(f, :newHeight, JR.lget(f, :newWidth))
            end
        end
        JR.lset(f, :image, JR.call(this, :jm_createImageWH, [JR.lget(f, :originalImage), JR.lget(f, :newWidth), JR.lget(f, :newHeight), true]))
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :originalImageData, JR.call((JR.call(JR.lget(f, :originalImage), :jm_getImage, [])), :jm_getImageData, []))
            JR.lset(f, :mutableImage2, JR.lget(f, :image))
            JR.lset(f, :halfWidthDelta, JR.divide(((JR.lget(f, :newWidth) - JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))), 2))
            JR.lset(f, :halfHeightDelta, JR.divide(((JR.lget(f, :newHeight) - JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))), 2))
            JR.lset(f, :originalPixelArray, JR.anew((JR.call(JR.lget(f, :originalImage), :jm_getWidth, []) * JR.call(JR.lget(f, :originalImage), :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :newPixelArray, JR.anew((JR.call(JR.lget(f, :image), :jm_getWidth, []) * JR.call(JR.lget(f, :image), :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :width, JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))
            JR.lset(f, :height, JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
                JR.call(JR.lget(f, :originalImageData), :jm_getPixels, [0, JR.lget(f, :i), JR.lget(f, :width), JR.lget(f, :originalPixelArray), (JR.int32(JR.lget(f, :i) * JR.lget(f, :width)))])
            end)
            JR.lset(f, :index, JR.lget(f, :halfWidthDelta))
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :width)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :index2, JR.lget(f, :halfHeightDelta))
                JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                    JR.aset(JR.lget(f, :newPixelArray), JR.int32(JR.lget(f, :index) + (JR.int32(JR.lget(f, :index2) * JR.lget(f, :width)))), JR.aget(JR.lget(f, :originalPixelArray), JR.int32((JR.int32(JR.lget(f, :index) - JR.lget(f, :halfWidthDelta))) + (JR.int32((JR.int32(JR.lget(f, :index2) - JR.lget(f, :halfHeightDelta))) * JR.lget(f, :width))))))
                end)
            end)
            JR.call(JR.call((JR.call(JR.lget(f, :mutableImage2), :jm_getImage, [])), :jm_getImageData, []), :jm_setPixels, [0, 0, JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.lget(f, :newPixelArray), 0])
            throw({:jreturn, JR.lget(f, :image)})
        else
            JR.lset(f, :originalImmutableImage, JR.lget(f, :image))
            JR.lset(f, :originalImageData, JR.call((JR.call(JR.lget(f, :originalImage), :jm_getImage, [])), :jm_getImageData, []))
            JR.lset(f, :halfWidthDelta, JR.divide(((JR.lget(f, :newWidth) - JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))), 2))
            JR.lset(f, :halfHeightDelta, JR.divide(((JR.lget(f, :newHeight) - JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))), 2))
            JR.lset(f, :originalPixelArray, JR.anew((JR.call(JR.lget(f, :originalImage), :jm_getWidth, []) * JR.call(JR.lget(f, :originalImage), :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :newPixelArray, JR.anew((JR.call(JR.lget(f, :image), :jm_getWidth, []) * JR.call(JR.lget(f, :image), :jm_getHeight, [])), 0, "I"))
            JR.lset(f, :width, JR.call(JR.lget(f, :originalImage), :jm_getWidth, []))
            JR.lset(f, :height, JR.call(JR.lget(f, :originalImage), :jm_getHeight, []))
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
                JR.call(JR.lget(f, :originalImageData), :jm_getPixels, [0, JR.lget(f, :i), JR.lget(f, :width), JR.lget(f, :originalPixelArray), (JR.int32(JR.lget(f, :i) * JR.lget(f, :width)))])
            end)
            JR.lset(f, :index, JR.lget(f, :halfWidthDelta))
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :width)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :index2, JR.lget(f, :halfHeightDelta))
                JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                    JR.aset(JR.lget(f, :newPixelArray), JR.int32(JR.lget(f, :index) + (JR.int32(JR.lget(f, :index2) * JR.lget(f, :width)))), JR.aget(JR.lget(f, :originalPixelArray), JR.int32((JR.int32(JR.lget(f, :index) - JR.lget(f, :halfWidthDelta))) + (JR.int32((JR.int32(JR.lget(f, :index2) - JR.lget(f, :halfHeightDelta))) * JR.lget(f, :width))))))
                end)
            end)
            JR.call(JR.call((JR.call(JR.lget(f, :originalImmutableImage), :jm_getImage, [])), :jm_getImageData, []), :jm_setPixels, [0, 0, JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.lget(f, :newPixelArray), 0])
            throw({:jreturn, JR.lget(f, :image)})
        end
    end)
  end
end


