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
# package org.allbinary.media.image.comparison

defmodule ChangedPixelsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_generateBufferedImageChacheables, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_START_X(), do: 0
  def jstatic_set_START_X(value), do: JR.static_put(__MODULE__, :START_X, value)
def jstatic_START_Y(), do: 0
  def jstatic_set_START_Y(value), do: JR.static_put(__MODULE__, :START_Y, value)
def jstatic_OFFSET(), do: 0
  def jstatic_set_OFFSET(value), do: JR.static_put(__MODULE__, :OFFSET, value)
def jstatic_SCAN_SIZE(), do: 0
  def jstatic_set_SCAN_SIZE(value), do: JR.static_put(__MODULE__, :SCAN_SIZE, value)
def jstatic_CLEAR_INT_ARRAY(), do: JR.static_get(__MODULE__, :CLEAR_INT_ARRAY, fn -> nil end)
  def jstatic_set_CLEAR_INT_ARRAY(value), do: JR.static_put(__MODULE__, :CLEAR_INT_ARRAY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CLEAR_INT_ARRAY, fn -> jstatic_set_CLEAR_INT_ARRAY(JR.anew(JR.int32(1800 * 1600), 0, "I")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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


  def jm_generateBufferedImageChacheables(p_imageComparisonInfo) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :bufferedImageCacheables, nil)
        l_originalBufferedImage = JR.aget(JR.call(p_imageComparisonInfo, :jm_getBufferedImages, []), 0)
        JR.lset(f, :bufferedImageCacheables, JR.anew(2, nil))
        l_bufferedImageInfo = BufferedImageInfoFactory.jm_getInstance(JR.get(p_imageComparisonInfo, :imageWidth), JR.get(p_imageComparisonInfo, :imageHeight), JR.call(l_originalBufferedImage, :jm_getType, []))
        l_poolInterface = BufferedImagePoolSingleton.jm_getInstance()
        (jloop_n68528 = fn jloop_n68528, l_index ->
          if (l_index < JR.alength(JR.lget(f, :bufferedImageCacheables))) do
            l_bufferedImageCacheable = JR.call(l_poolInterface, :jm_remove, [l_bufferedImageInfo])
            JR.aset(JR.lget(f, :bufferedImageCacheables), l_index, l_bufferedImageCacheable)
            JR.call(JR.call(JR.aget(JR.lget(f, :bufferedImageCacheables), l_index), :jm_getBufferedImage, []), :jm_setRGB, [ChangedPixelsUtil.jstatic_START_X(), ChangedPixelsUtil.jstatic_START_Y(), JR.call(l_bufferedImageInfo, :jm_getWidth, []), JR.call(l_bufferedImageInfo, :jm_getHeight, []), ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY(), ChangedPixelsUtil.jstatic_OFFSET(), ChangedPixelsUtil.jstatic_SCAN_SIZE()])
            jloop_n68528.(jloop_n68528, JR.int32(l_index + 1))
          end
        end
        jloop_n68528.(jloop_n68528, 0))
        l_vector = JR.call(p_imageComparisonInfo, :jm_getNonMatchingPixelVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n68968 = fn jloop_n68968, l_index ->
          if (l_index < l_size) do
            l_pixelDelta = JR.call(l_vector, :jm_get, [l_index])
            if (JR.call(l_pixelDelta, :jm_getColorDelta, []) == nil) do
                IO.write(JR.str("ColorDelta"))
                J.System.jm_exit(0)
            end
            JR.call(JR.call(JR.aget(JR.lget(f, :bufferedImageCacheables), 0), :jm_getBufferedImage, []), :jm_setRGB, [JR.call(JR.call(l_pixelDelta, :jm_getPoint, []), :jm_getX, []), JR.call(JR.call(l_pixelDelta, :jm_getPoint, []), :jm_getY, []), JR.call(JR.call(l_pixelDelta, :jm_getColorDelta, []), :jm_getRgb1, [])])
            JR.call(JR.call(JR.aget(JR.lget(f, :bufferedImageCacheables), 1), :jm_getBufferedImage, []), :jm_setRGB, [JR.call(JR.call(l_pixelDelta, :jm_getPoint, []), :jm_getX, []), JR.call(JR.call(l_pixelDelta, :jm_getPoint, []), :jm_getY, []), JR.call(JR.call(l_pixelDelta, :jm_getColorDelta, []), :jm_getRgb2, [])])
            jloop_n68968.(jloop_n68968, JR.int32(l_index + 1))
          end
        end
        jloop_n68968.(jloop_n68968, 0))
        throw({:jreturn, JR.lget(f, :bufferedImageCacheables)})
    end)
  end
end


