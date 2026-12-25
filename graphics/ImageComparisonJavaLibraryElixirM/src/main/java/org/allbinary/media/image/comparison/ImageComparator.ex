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

defmodule ImageComparator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageComparatorConstraintsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_imageComparatorConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageComparatorConstraintsInterface)
    this
  end

  def jinit(this, p_imageComparatorConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageComparatorConstraintsInterface, p_imageComparatorConstraintsInterface)
    end)
  end


  def jm_process(this, p_imageComparisonInfo, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isCollsionWithAvoidRectangles = JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isCollisionWithAvoidRectangles, [p_point])
        if !l_isCollsionWithAvoidRectangles do
            l_rgb1 = JR.call(JR.aget(JR.call(p_imageComparisonInfo, :jm_getBufferedImages, []), 0), :jm_getRGB, [JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, [])])
            l_rgb2 = JR.call(JR.aget(JR.call(p_imageComparisonInfo, :jm_getBufferedImages, []), 1), :jm_getRGB, [JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, [])])
            l_automaticCacheInterface = ColorCacheFactory.jm_getInstance()
            l_colorInteger = l_rgb1
            l_colorCacheable = JR.call(l_automaticCacheInterface, :jm_get, [l_colorInteger])
            l_color = JR.call(l_colorCacheable, :jm_getColor, [])
            l_colorInteger2 = l_rgb2
            l_colorCacheable2 = JR.call(l_automaticCacheInterface, :jm_get, [l_colorInteger])
            l_color2 = JR.call(l_colorCacheable, :jm_getColor, [])
            if (JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isColorAllowed, [0, p_point, l_color]) || JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isColorAllowed, [1, p_point, l_color2])) do
                if (JR.jabs(JR.int32(l_rgb1 - l_rgb2)) <= JR.call(p_imageComparisonInfo, :jm_getTolerance, [])) do
                    JR.postinc(p_imageComparisonInfo, :pixelsThatMatch, 1, :int32)
                else
                    JR.call(p_imageComparisonInfo, :jm_add, [PixelDeltaFactory.jm_getInstance(JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, []), l_rgb1, l_rgb2)])
                end
            end
        else
            JR.postinc(p_imageComparisonInfo, :pixelsIgnored, 1, :int32)
        end
    end)
  end


  def jm_compare(this, p_bufferedImage1, p_bufferedImage2, p_frameOne, p_frameTwo, p_tolerance) when is_integer(p_tolerance) do
    _ = this
    JR.call(this, :jm_compare, [p_bufferedImage1, p_bufferedImage2, p_frameOne, p_frameTwo, p_tolerance, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
  end


  def jm_compare(this, p_bufferedImage1, p_bufferedImage2, p_frameOne, p_frameTwo, p_tolerance, p_name) when is_integer(p_tolerance) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((p_bufferedImage1 == nil) || (p_bufferedImage2 == nil)) do
            throw({:jexception, JR.exception("Exception", "Input images must not be null.")})
        end
        l_imageComparisonInfo = ImageComparisonResult.jnew(p_name, p_bufferedImage1, p_bufferedImage2, p_frameOne, p_frameTwo, p_tolerance)
        JR.lset(f, :indexY, 0)
        JR.jfor(fn -> (JR.lget(f, :indexY) < JR.get(l_imageComparisonInfo, :imageHeight)) end, fn -> JR.lpostinc(f, :indexY, 1, :int32) end, fn ->
            JR.lset(f, :indexX, 0)
            JR.jfor(fn -> (JR.lget(f, :indexX) < JR.get(l_imageComparisonInfo, :imageWidth)) end, fn -> JR.lpostinc(f, :indexX, 1, :int32) end, fn ->
                __MODULE__.jm_process(this, l_imageComparisonInfo, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.lget(f, :indexX), JR.lget(f, :indexY)]))
                if (JR.call(JR.call(l_imageComparisonInfo, :jm_getNonMatchingPixelVector, []), :jm_size, []) > JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_getMaxNonMatchingPixelDeltas, [])) do
                    throw(:jbreak)
                end
            end)
        end)
        throw({:jreturn, l_imageComparisonInfo})
    end)
  end
end


