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
# package org.allbinary.media.image.comparison.motion

defmodule MotionRectanglesImageInputOutput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ImageIOInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_save), do: J.Long
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :NUMBER_OF_IMAGES, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :NUMBER_OF_IMAGES, 1)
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


  def jm_save(this, p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.lset(f, :motionRectanglesResultsFrameCacheable, JR.call((AllMotionRectanglesResultsCacheSingleton.jm_getInstance()), :jm_get, [p_frame]))
        if (JR.lget(f, :motionRectanglesResultsFrameCacheable) != nil) do
            JR.lset(f, :motionRectangles, JR.call(JR.lget(f, :motionRectanglesResultsFrameCacheable), :jm_getMotionRectangles, []))
            JR.call(this, :jm_save, [JR.lget(f, :motionRectangles), p_frame])
            JR.lset(f, :motionRectanglesResultsFrameCacheable, JR.call((ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance()), :jm_get, [p_frame]))
            JR.lset(f, :motionRectangles, JR.call(JR.lget(f, :motionRectanglesResultsFrameCacheable), :jm_getMotionRectangles, []))
            JR.call(this, :jm_save, [JR.lget(f, :motionRectangles), p_frame])
            JR.lset(f, :motionRectanglesResultsFrameCacheable, JR.call((ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance()), :jm_get, [p_frame]))
            JR.lset(f, :motionRectangles, JR.call(JR.lget(f, :motionRectanglesResultsFrameCacheable), :jm_getMotionRectangles, []))
            JR.call(this, :jm_save, [JR.lget(f, :motionRectangles), p_frame])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Motion Rectangle Results for Frame: " <> JR.str(p_frame), this, JR.get(l_commonStrings, :SAVE)])
        end
    end)
  end


  def jm_save(this, p_motionRectangles, p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        l_filePathStringBuffer = StringMaker.jnew()
        JR.call(l_filePathStringBuffer, :jm_append, [ImageOutputData.jstatic_SAVE_PATH()])
        JR.call(l_filePathStringBuffer, :jm_append, [LongUtil.jm_fillIn(JR.call(p_frame, :jm_toString, []))])
        JR.call(l_filePathStringBuffer, :jm_append, ["_"])
        JR.call(l_filePathStringBuffer, :jm_append, [JR.call(p_motionRectangles, :jm_getName, [])])
        l_filePathStringBuffer1 = StringMaker.jnew()
        JR.call(l_filePathStringBuffer1, :jm_append, [JR.call(l_filePathStringBuffer, :jm_toString, [])])
        JR.call(l_filePathStringBuffer1, :jm_append, ["_1"])
        JR.call(l_filePathStringBuffer1, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        l_filePathStringBuffer2 = StringMaker.jnew()
        JR.call(l_filePathStringBuffer2, :jm_append, [JR.call(l_filePathStringBuffer, :jm_toString, [])])
        JR.call(l_filePathStringBuffer2, :jm_append, ["_2"])
        JR.call(l_filePathStringBuffer2, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        l_filePathStringBuffer3 = StringMaker.jnew()
        JR.call(l_filePathStringBuffer3, :jm_append, [JR.call(l_filePathStringBuffer, :jm_toString, [])])
        JR.call(l_filePathStringBuffer3, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Motion Image File Path 1: " <> JR.str(JR.call(l_filePathStringBuffer1, :jm_toString, [])), this, JR.get(l_commonStrings, :SAVE)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Motion Image File Path 2: " <> JR.str(JR.call(l_filePathStringBuffer2, :jm_toString, [])), this, JR.get(l_commonStrings, :SAVE)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Motion Image File Path 2: " <> JR.str(JR.call(l_filePathStringBuffer3, :jm_toString, [])), this, JR.get(l_commonStrings, :SAVE)])
        l_bufferedImageCacheables = JR.anew(JR.get(this, :NUMBER_OF_IMAGES), nil)
        l_imageComparisonInfo = JR.call(p_motionRectangles, :jm_getImageComparisonResult, [])
        l_originalBufferedImage = JR.aget(JR.call(l_imageComparisonInfo, :jm_getBufferedImages, []), 0)
        l_bufferedImageInfo = BufferedImageInfoFactory.jm_getInstance(JR.get(l_imageComparisonInfo, :imageWidth), JR.get(l_imageComparisonInfo, :imageHeight), JR.call(l_originalBufferedImage, :jm_getType, []))
        l_poolInterface = BufferedImagePoolSingleton.jm_getInstance()
        (jloop_n73135 = fn jloop_n73135, l_index ->
          if (l_index < JR.get(this, :NUMBER_OF_IMAGES)) do
            JR.aset(l_bufferedImageCacheables, l_index, JR.call(l_poolInterface, :jm_remove, [l_bufferedImageInfo]))
            jloop_n73135.(jloop_n73135, JR.int32(l_index + 1))
          end
        end
        jloop_n73135.(jloop_n73135, 0))
        JR.call(JR.call(JR.aget(l_bufferedImageCacheables, 0), :jm_getBufferedImage, []), :jm_setData, [JR.call(JR.aget(JR.call(l_imageComparisonInfo, :jm_getBufferedImages, []), 1), :jm_getData, [])])
        if (JR.get(this, :NUMBER_OF_IMAGES) > 1) do
            JR.call(JR.call(JR.aget(l_bufferedImageCacheables, 1), :jm_getBufferedImage, []), :jm_setData, [JR.call(JR.aget(JR.call(l_imageComparisonInfo, :jm_getBufferedImages, []), 1), :jm_getData, [])])
        end
        JR.lset(f, :bufferedImageGraphicsArray, nil)
        JR.lset(f, :bufferedImageGraphicsArray, JR.anew(JR.get(this, :NUMBER_OF_IMAGES), nil))
        (jloop_n73536 = fn jloop_n73536, l_index ->
          if (l_index < JR.get(this, :NUMBER_OF_IMAGES)) do
            JR.aset(JR.lget(f, :bufferedImageGraphicsArray), l_index, JR.call(JR.call(JR.aget(l_bufferedImageCacheables, l_index), :jm_getBufferedImage, []), :jm_getGraphics, []))
            jloop_n73536.(jloop_n73536, JR.int32(l_index + 1))
          end
        end
        jloop_n73536.(jloop_n73536, 0))
        l_rectangelList = JR.call(p_motionRectangles, :jm_getVector, [])
        l_size = JR.call(l_rectangelList, :jm_size, [])
        (jloop_n73774 = fn jloop_n73774, l_index2 ->
          if (l_index2 < l_size) do
            l_motionRectangle = JR.call(l_rectangelList, :jm_get, [l_index2])
            l_rectangle = JR.call(l_motionRectangle, :jm_getRectangle, [])
            (jloop_n73891 = fn jloop_n73891, l_index ->
              if (l_index < JR.get(this, :NUMBER_OF_IMAGES)) do
                JR.call(JR.aget(JR.lget(f, :bufferedImageGraphicsArray), l_index), :jm_setColor, [J.Color.jstatic_ORANGE()])
                JR.call(JR.aget(JR.lget(f, :bufferedImageGraphicsArray), l_index), :jm_drawRect, [JR.get(l_rectangle, :x), JR.get(l_rectangle, :y), JR.get(l_rectangle, :width), JR.get(l_rectangle, :height)])
                jloop_n73891.(jloop_n73891, JR.int32(l_index + 1))
              end
            end
            jloop_n73891.(jloop_n73891, 0))
            jloop_n73774.(jloop_n73774, JR.int32(l_index2 + 1))
          end
        end
        jloop_n73774.(jloop_n73774, 0))
        l_imagePersistanceUtil = ImagePersistanceUtil.jm_getInstance()
        if (JR.get(this, :NUMBER_OF_IMAGES) > 1) do
            JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [JR.call(l_filePathStringBuffer1, :jm_toString, []), JR.call(JR.aget(l_bufferedImageCacheables, 1), :jm_getBufferedImage, [])])
        end
        JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [JR.call(l_filePathStringBuffer2, :jm_toString, []), JR.call(JR.aget(l_bufferedImageCacheables, 0), :jm_getBufferedImage, [])])
        if (JR.get(this, :NUMBER_OF_IMAGES) > 2) do
            JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [JR.call(l_filePathStringBuffer3, :jm_toString, []), JR.call(JR.aget(l_bufferedImageCacheables, 2), :jm_getBufferedImage, [])])
        end
    end)
  end
end


