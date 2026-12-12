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

defmodule ImageSwtRotationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageSwtRotationUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageUtil, nil)
    JR.put(this, :gameFeatureFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :NO_COPY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :imageUtil, ImageUtil.jm_getInstance())
        JR.put(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.put(this, :features, Features.jm_getInstance())
        JR.put(this, :NO_COPY, "SWT should not copy images after initial loading as the alpha is not honored")
    nil
  end


  def jm_getInstance() do
    ImageSwtRotationUtil.jstatic_instance()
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


  def jm_getRotatedImage(this, p_bufferedImage, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_bufferedImage})
        end
        throw({:jreturn, p_bufferedImage})
    end)
  end


  def jm_getRotatedImage2(this, p_bufferedImage, p_newBufferedImage, p_gc, p_angle) when is_number(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, p_bufferedImage})
        end
        throw({:jreturn, p_bufferedImage})
    end)
  end


  def jm_rotateImage(this, p_originalSwtImage, p_newSwtImage, p_gc, p_totalAngle) when is_integer(p_totalAngle) do
    _ = this
    JR.call(this, :jm_getRotatedImage2, [p_originalSwtImage, p_newSwtImage, p_gc, p_totalAngle])
  end


  def jm_getRotatedImageSWT(this, p_bufferedImage, p_newSwtImage, p_gc, p_totalAngle) when is_integer(p_totalAngle) do
    _ = this
    JR.call(this, :jm_getRotatedImage2, [p_bufferedImage, p_newSwtImage, p_gc, p_totalAngle])
  end


  def jm_getRotatedImages(this, p_bufferedImage, p_numberOfFrames, p_totalAngle) when is_integer(p_numberOfFrames) and is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_bufferedImageArray = JR.anew(p_numberOfFrames, nil)
        JR.lset(f, :angle, 0)
        l_size = JR.alength(l_bufferedImageArray)
        (jloop_n67258 = fn jloop_n67258, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :angle, JR.int32((div(p_totalAngle, l_size)) * l_index))
            JR.aset(l_bufferedImageArray, l_index, JR.call(this, :jm_getRotatedImage, [p_bufferedImage, JR.lget(f, :angle)]))
            jloop_n67258.(jloop_n67258, JR.int32(l_index + 1))
          end
        end
        jloop_n67258.(jloop_n67258, 0))
        throw({:jreturn, l_bufferedImageArray})
    end)
  end


  def jm_createSpriteImage(this, p_bufferedImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :columns, 9)
        JR.lset(f, :rows, 0)
        l_size = JR.alength(p_bufferedImageArray)
        if (l_size < JR.lget(f, :columns)) do
            JR.lset(f, :columns, l_size)
        end
        JR.lset(f, :rows, (div(l_size, JR.lget(f, :columns))))
        if (rem(l_size, JR.lget(f, :columns)) != 0) do
            JR.lpostinc(f, :rows, 1)
        end
        l_firstBufferedImage = JR.aget(p_bufferedImageArray, 0)
        JR.lset(f, :imageData, JR.call(l_firstBufferedImage, :jm_getImageData, []))
        l_bufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [(JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :columns)), (JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :rows))])
        l_gc = GC.jnew(l_bufferedImage)
        JR.call(l_gc, :jm_setAntialias, [SWT.jstatic_ON()])
        JR.call(l_gc, :jm_setInterpolation, [SWT.jstatic_HIGH()])
        JR.lset(f, :columnIndex, 0)
        JR.lset(f, :rowIndex, 0)
        JR.lset(f, :nextBufferedImage, nil)
        (jloop_n68248 = fn jloop_n68248, l_index ->
          if (l_index < l_size) do
            if ((div(l_index, 9) != 0) && (rem(l_index, 9) == 0)) do
                JR.lpostinc(f, :rowIndex, 1)
                JR.lset(f, :columnIndex, 0)
            end
            JR.lset(f, :nextBufferedImage, JR.aget(p_bufferedImageArray, l_index))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :nextBufferedImage), :jm_getImageData, []))
            JR.call(l_gc, :jm_drawImage, [l_bufferedImage, 0, 0, JR.get(JR.call(l_bufferedImage, :jm_getBounds, []), :width), JR.get(JR.call(l_bufferedImage, :jm_getBounds, []), :height), (JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :columnIndex)), (JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :rowIndex)), JR.get(JR.lget(f, :imageData), :width), JR.get(JR.lget(f, :imageData), :height)])
            JR.lpostinc(f, :columnIndex, 1)
            jloop_n68248.(jloop_n68248, JR.int32(l_index + 1))
          end
        end
        jloop_n68248.(jloop_n68248, 0))
        JR.call(l_gc, :jm_dispose, [])
        throw({:jreturn, l_bufferedImage})
    end)
  end
end


