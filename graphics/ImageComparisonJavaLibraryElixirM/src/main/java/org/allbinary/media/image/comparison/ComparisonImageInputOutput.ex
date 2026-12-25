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

defmodule ComparisonImageInputOutput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ImageIOInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_save), do: J.Long
  def jparam_type(_), do: nil

def jstatic_ROOT_NAME(), do: "_Changed_"
  def jstatic_set_ROOT_NAME(value), do: JR.static_put(__MODULE__, :ROOT_NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        if (p_frame > 0) do
            l_imageComparisonResultFrameCacheable = JR.call((ImageComparisonResultCacheSingleton.jm_getInstance()), :jm_get, [p_frame])
            if (l_imageComparisonResultFrameCacheable != nil) do
                l_imageComparisonResult = JR.call(l_imageComparisonResultFrameCacheable, :jm_getImageComparisonResult, [])
                JR.call(this, :jm_save, [l_imageComparisonResult, JR.call(l_imageComparisonResultFrameCacheable, :jm_getFrame, [])])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Comparison Results Not Available for Output: " <> JR.str(p_frame), this, JR.get(l_commonStrings, :SAVE)])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Comparison Results: for first frame: " <> JR.str(p_frame), this, JR.get(l_commonStrings, :SAVE)])
        end
    end)
  end


  def jm_save(this, p_imageComparisonResult, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_filePathStringBuffer = StringMaker.jnew()
        JR.call(l_filePathStringBuffer, :jm_append, [ImageOutputData.jstatic_SAVE_PATH()])
        JR.call(l_filePathStringBuffer, :jm_append, [LongUtil.jm_fillIn(JR.call(p_frame, :jm_toString, []))])
        JR.call(l_filePathStringBuffer, :jm_append, [ComparisonImageInputOutput.jstatic_ROOT_NAME()])
        l_filePathStringBuffer1 = StringMaker.jnew()
        JR.call(l_filePathStringBuffer1, :jm_append, [JR.call(l_filePathStringBuffer, :jm_toString, [])])
        JR.call(l_filePathStringBuffer1, :jm_append, ["_1"])
        JR.call(l_filePathStringBuffer1, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        l_filePath1 = JR.call(l_filePathStringBuffer1, :jm_toString, [])
        l_filePathStringBuffer2 = StringMaker.jnew()
        JR.call(l_filePathStringBuffer2, :jm_append, [JR.call(l_filePathStringBuffer, :jm_toString, [])])
        JR.call(l_filePathStringBuffer2, :jm_append, ["_2"])
        JR.call(l_filePathStringBuffer2, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        l_filePath2 = JR.call(l_filePathStringBuffer2, :jm_toString, [])
        l_bufferedImageCacheables = ChangedPixelsUtil.jm_generateBufferedImageChacheables(p_imageComparisonResult)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Comparison Image File Path 1: " <> JR.str(l_filePath1), this, JR.get(l_commonStrings, :SAVE)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Comparison Image File Path 2: " <> JR.str(l_filePath2), this, JR.get(l_commonStrings, :SAVE)])
        l_bufferedImageArray = JR.anew(2, nil)
        JR.aset(l_bufferedImageArray, 0, JR.call(JR.aget(l_bufferedImageCacheables, 0), :jm_getBufferedImage, []))
        JR.aset(l_bufferedImageArray, 1, JR.call(JR.aget(l_bufferedImageCacheables, 1), :jm_getBufferedImage, []))
        l_imagePersistanceUtil = ImagePersistanceUtil.jm_getInstance()
        JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [l_filePath1, JR.aget(l_bufferedImageArray, 0)])
        JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [l_filePath2, JR.aget(l_bufferedImageArray, 1)])
    end)
  end
end


