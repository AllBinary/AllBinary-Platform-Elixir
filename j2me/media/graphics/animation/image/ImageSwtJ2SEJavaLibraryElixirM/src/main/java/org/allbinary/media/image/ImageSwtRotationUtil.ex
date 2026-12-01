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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageSwtRotationUtil.jstatic_instance()})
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


  def jm_getRotatedImage(this, p_bufferedImage, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :totalAngle, p_totalAngle)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :bufferedImage)})
        end
        throw({:jreturn, JR.lget(f, :bufferedImage)})
    end)
  end


  def jm_getRotatedImage2(this, p_bufferedImage, p_newBufferedImage, p_gc, p_angle) when is_number(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :newBufferedImage, p_newBufferedImage)
      JR.lset(f, :gc, p_gc)
      JR.lset(f, :angle, p_angle)
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            throw({:jreturn, JR.lget(f, :bufferedImage)})
        end
        throw({:jreturn, JR.lget(f, :bufferedImage)})
    end)
  end


  def jm_rotateImage(this, p_originalSwtImage, p_newSwtImage, p_gc, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalSwtImage, p_originalSwtImage)
      JR.lset(f, :newSwtImage, p_newSwtImage)
      JR.lset(f, :gc, p_gc)
      JR.lset(f, :totalAngle, p_totalAngle)
        throw({:jreturn, JR.call(this, :jm_getRotatedImage2, [JR.lget(f, :originalSwtImage), JR.lget(f, :newSwtImage), JR.lget(f, :gc), JR.lget(f, :totalAngle)])})
    end)
  end


  def jm_getRotatedImageSWT(this, p_bufferedImage, p_newSwtImage, p_gc, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :newSwtImage, p_newSwtImage)
      JR.lset(f, :gc, p_gc)
      JR.lset(f, :totalAngle, p_totalAngle)
        throw({:jreturn, JR.call(this, :jm_getRotatedImage2, [JR.lget(f, :bufferedImage), JR.lget(f, :newSwtImage), JR.lget(f, :gc), JR.lget(f, :totalAngle)])})
    end)
  end


  def jm_getRotatedImages(this, p_bufferedImage, p_numberOfFrames, p_totalAngle) when is_integer(p_numberOfFrames) and is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :numberOfFrames, p_numberOfFrames)
      JR.lset(f, :totalAngle, p_totalAngle)
        JR.lset(f, :bufferedImageArray, JR.anew(JR.lget(f, :numberOfFrames), nil))
        JR.lset(f, :angle, 0)
        JR.lset(f, :size, JR.alength(JR.lget(f, :bufferedImageArray)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :angle, JR.int32((div(JR.lget(f, :totalAngle), JR.lget(f, :size))) * JR.lget(f, :index)))
            JR.aset(JR.lget(f, :bufferedImageArray), JR.lget(f, :index), JR.call(this, :jm_getRotatedImage, [JR.lget(f, :bufferedImage), JR.lget(f, :angle)]))
        end)
        throw({:jreturn, JR.lget(f, :bufferedImageArray)})
    end)
  end


  def jm_createSpriteImage(this, p_bufferedImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImageArray, p_bufferedImageArray)
        JR.lset(f, :columns, 9)
        JR.lset(f, :rows, 0)
        JR.lset(f, :size, JR.alength(JR.lget(f, :bufferedImageArray)))
        if (JR.lget(f, :size) < JR.lget(f, :columns)) do
            JR.lset(f, :columns, JR.lget(f, :size))
        end
        JR.lset(f, :rows, (div(JR.lget(f, :size), JR.lget(f, :columns))))
        if (rem(JR.lget(f, :size), JR.lget(f, :columns)) != 0) do
            JR.lpostinc(f, :rows, 1)
        end
        JR.lset(f, :firstBufferedImage, JR.aget(JR.lget(f, :bufferedImageArray), 0))
        JR.lset(f, :imageData, JR.call(JR.lget(f, :firstBufferedImage), :jm_getImageData, []))
        JR.lset(f, :bufferedImage, JR.call(JR.get(this, :imageUtil), :jm_create, [(JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :columns)), (JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :rows))]))
        JR.lset(f, :gc, GC.jnew(JR.lget(f, :bufferedImage)))
        JR.call(JR.lget(f, :gc), :jm_setAntialias, [SWT.jstatic_ON()])
        JR.call(JR.lget(f, :gc), :jm_setInterpolation, [SWT.jstatic_HIGH()])
        JR.lset(f, :columnIndex, 0)
        JR.lset(f, :rowIndex, 0)
        JR.lset(f, :nextBufferedImage, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            if ((div(JR.lget(f, :index), 9) != 0) && (rem(JR.lget(f, :index), 9) == 0)) do
                JR.lpostinc(f, :rowIndex, 1)
                JR.lset(f, :columnIndex, 0)
            end
            JR.lset(f, :nextBufferedImage, JR.aget(JR.lget(f, :bufferedImageArray), JR.lget(f, :index)))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :nextBufferedImage), :jm_getImageData, []))
            JR.call(JR.lget(f, :gc), :jm_drawImage, [JR.lget(f, :bufferedImage), 0, 0, JR.get(JR.call(JR.lget(f, :bufferedImage), :jm_getBounds, []), :width), JR.get(JR.call(JR.lget(f, :bufferedImage), :jm_getBounds, []), :height), (JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :columnIndex)), (JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :rowIndex)), JR.get(JR.lget(f, :imageData), :width), JR.get(JR.lget(f, :imageData), :height)])
            JR.lpostinc(f, :columnIndex, 1)
        end)
        JR.call(JR.lget(f, :gc), :jm_dispose, [])
        throw({:jreturn, JR.lget(f, :bufferedImage)})
    end)
  end
end


