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
# package org.allbinary.input.media.image.capture

defmodule CapturedImageInputOutput do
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
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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


  def jm_save(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_capturedBufferedImageCacheable = (JR.call((CapturedBufferedImagesCacheSingleton.jm_getInstance()), :jm_get, [p_frame]))
        JR.call(JR.get(this, :logUtil), :jm_putF, [("Saving: " <> JR.str(JR.call(l_capturedBufferedImageCacheable, :jm_toString, []))), this, JR.get(l_commonStrings, :SAVE)])
        JR.call(this, :jm_save, [JR.call(l_capturedBufferedImageCacheable, :jm_getBufferedImage, []), p_frame])
    end)
  end


  def jm_save(this, p_bufferedImage, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_imageUtil = ImageUtil.jm_getInstance()
        l_filePathStringBuffer = StringMaker.jnew()
        JR.call(l_filePathStringBuffer, :jm_append, [ImageOutputData.jstatic_SAVE_PATH()])
        JR.call(l_filePathStringBuffer, :jm_append, [LongUtil.jm_fillIn(JR.call(p_frame, :jm_toString, []))])
        JR.call(l_filePathStringBuffer, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
        l_filePath = JR.call(l_filePathStringBuffer, :jm_toString, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [("Image File Path: " <> JR.str(l_filePath) <> JR.str(JR.call(l_imageUtil, :jm_toString, [p_bufferedImage]))), this, JR.get(l_commonStrings, :SAVE)])
        l_imagePersistanceUtil = ImagePersistanceUtil.jm_getInstance()
        JR.call(l_imagePersistanceUtil, :jm_saveWithImageIO, [l_filePath, p_bufferedImage])
    end)
  end
end


