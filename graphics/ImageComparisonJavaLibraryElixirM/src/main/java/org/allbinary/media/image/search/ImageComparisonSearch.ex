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
# package org.allbinary.media.image.search

defmodule ImageComparisonSearch do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: PixelDelta
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :isSameHeight, false)
    JR.put(this, :isSameWidth, false)
    JR.put(this, :pixelsThatMatch, 0)
    JR.put(this, :pixelsIgnored, 0)
    JR.put(this, :imageHeight, 0)
    JR.put(this, :imageWidth, 0)
    JR.put(this, :tolerance, 0)
    JR.put(this, :nonMatchingPixelVector, nil)
    JR.put(this, :bufferedImages, nil)
    JR.put(this, :matchingPercent, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
        JR.put(this, :matchingPercent, JR.f32(JR.i2f(-1)))
    nil
  end


  def jnew(p_bufferedImage, p_bufferedImage2, p_tolerance) when is_integer(p_tolerance) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bufferedImage, p_bufferedImage2, p_tolerance)
    this
  end

  def jinit(this, p_bufferedImage, p_bufferedImage2, p_tolerance) when is_integer(p_tolerance) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :nonMatchingPixelVector, BasicArrayListD.jnew())
        __MODULE__.jm_setBufferedImages(this, JR.anew(2, nil))
        JR.aset(JR.call(this, :jm_getBufferedImages, []), 0, p_bufferedImage)
        JR.aset(JR.call(this, :jm_getBufferedImages, []), 1, p_bufferedImage2)
        JR.put(this, :imageHeight, JR.call(p_bufferedImage, :jm_getHeight, []))
        JR.put(this, :imageWidth, JR.call(p_bufferedImage, :jm_getWidth, []))
        if (JR.call(p_bufferedImage, :jm_getHeight, []) != JR.call(p_bufferedImage2, :jm_getHeight, [])) do
            JR.put(this, :isSameHeight, false)
            if (JR.get(this, :imageHeight) > JR.call(p_bufferedImage2, :jm_getHeight, [])) do
                JR.put(this, :imageHeight, JR.call(p_bufferedImage2, :jm_getHeight, []))
            end
        else
            JR.put(this, :isSameHeight, true)
        end
        if (JR.call(p_bufferedImage, :jm_getWidth, []) != JR.call(p_bufferedImage2, :jm_getWidth, [])) do
            JR.put(this, :isSameWidth, false)
            if (JR.get(this, :imageWidth) > JR.call(p_bufferedImage2, :jm_getWidth, [])) do
                JR.put(this, :imageWidth, JR.call(p_bufferedImage2, :jm_getWidth, []))
            end
        else
            JR.put(this, :isSameWidth, true)
        end
        if (!JR.get(this, :isSameWidth) || !JR.get(this, :isSameHeight)) do
            l_imageUtil = ImageUtil.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Images were not the same size? Most likely a resolution change.", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["1: " <> JR.str(JR.call(l_imageUtil, :jm_toString, [p_bufferedImage])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["2: " <> JR.str(JR.call(l_imageUtil, :jm_toString, [p_bufferedImage2])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_getMatchingPercent(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :matchingPercent) == JR.i2f(-1)) do
            JR.put(this, :matchingPercent, JR.f32(JR.fdiv(JR.i2f(JR.get(this, :pixelsThatMatch)), JR.i2f((JR.int32(JR.get(this, :imageWidth) * JR.get(this, :imageHeight)))))))
        end
        throw({:jreturn, JR.get(this, :matchingPercent)})
    end)
  end


  def jm_add(this, p_pixel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :nonMatchingPixelVector), :jm_add, [p_pixel])
    end)
  end


  def jm_getNonMatchingPixelVector(this) do
    _ = this
    JR.get(this, :nonMatchingPixelVector)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "ImageComparisonInfo: " <> " Number Of Matching Pixels: " <> JR.str(JR.get(this, :pixelsThatMatch)) <> "\nNumber Of Non-Matching Pixels: " <> JR.str(JR.call(JR.call(this, :jm_getNonMatchingPixelVector, []), :jm_size, [])) <> "\nNumber Of Pixels Ignored: " <> JR.str(JR.get(this, :pixelsIgnored)) <> "\nMatching Percentage: " <> JR.fstr(__MODULE__.jm_getMatchingPercent(this))})
    end)
  end


  def jm_getBufferedImages(this) do
    _ = this
    JR.get(this, :bufferedImages)
  end


  def jm_setBufferedImages(this, p_bufferedImages) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :bufferedImages, p_bufferedImages)
    end)
  end


  def jm_getTolerance(this) do
    _ = this
    JR.get(this, :tolerance)
  end


  def jm_setTolerance(this, p_tolerance) when is_integer(p_tolerance) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :tolerance, p_tolerance)
    end)
  end
end


