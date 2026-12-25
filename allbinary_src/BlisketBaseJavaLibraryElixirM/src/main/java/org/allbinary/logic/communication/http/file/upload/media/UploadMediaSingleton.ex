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
# package org.allbinary.logic.communication.http.file.upload.media

defmodule UploadMediaSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isReaderSupported), do: String
  def jparam_type(:jm_isWriterSupported), do: String
  def jparam_type(:jm_isSupported), do: String
  def jparam_type(_), do: nil

def jstatic_uploadMedia(), do: JR.static_get(__MODULE__, :uploadMedia, fn -> nil end)
  def jstatic_set_uploadMedia(value), do: JR.static_put(__MODULE__, :uploadMedia, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :readerFileTypesHashMap, nil)
    JR.put(this, :writerFileTypesHashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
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
        JR.rput(this, :readerFileTypesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.rput(this, :writerFileTypesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        l_hashMap = MediaData.jm_toHashMap()
        l_set = JR.call(l_hashMap, :jm_keySet, [])
        l_mediaDataNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_mediaDataNameArray)
        (jloop_n70070 = fn jloop_n70070, l_index ->
          if (l_index < l_size) do
            l_mediaDataName = JR.aget(l_mediaDataNameArray, l_index)
            l_mediaData = JR.call(l_hashMap, :jm_get, [l_mediaDataName])
            JR.call(JR.get(this, :readerFileTypesHashMap), :jm_put, [JR.call(l_mediaData, :jm_getName, []), JR.call(l_mediaData, :jm_getType, [])])
            jloop_n70070.(jloop_n70070, JR.int32(l_index + 1))
          end
        end
        jloop_n70070.(jloop_n70070, 0))
        l_mediaIOUtil = MediaIOUtil.jm_getInstance()
        l_RESIZABLE_MEDIA = JR.get(MediaTypeData.jm_getInstance(), :RESIZABLE_MEDIA)
        l_readerFileTypes = JR.call(l_mediaIOUtil, :jm_getReaderFormatNames, [])
        (jloop_n70476 = fn jloop_n70476, l_index ->
          if (l_index < JR.alength(l_readerFileTypes)) do
            JR.call(JR.get(this, :readerFileTypesHashMap), :jm_put, [JR.aget(l_readerFileTypes, l_index), l_RESIZABLE_MEDIA])
            jloop_n70476.(jloop_n70476, JR.int32(l_index + 1))
          end
        end
        jloop_n70476.(jloop_n70476, 0))
        l_writerFileTypes = JR.call(l_mediaIOUtil, :jm_getWriterFormatNames, [])
        (jloop_n70664 = fn jloop_n70664, l_index ->
          if (l_index < JR.alength(l_writerFileTypes)) do
            JR.call(JR.get(this, :writerFileTypesHashMap), :jm_put, [JR.aget(l_writerFileTypes, l_index), l_RESIZABLE_MEDIA])
            jloop_n70664.(jloop_n70664, JR.int32(l_index + 1))
          end
        end
        jloop_n70664.(jloop_n70664, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Supported Media Readers: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :readerFileTypesHashMap), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [" Writers: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :writerFileTypesHashMap), :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      _ = nil
        if (UploadMediaSingleton.jstatic_uploadMedia() == nil) do
            UploadMediaSingleton.jstatic_set_uploadMedia(UploadMediaSingleton.jnew())
        end
        throw({:jreturn, UploadMediaSingleton.jstatic_uploadMedia()})
    end)
  end


  def jm_isReaderSupported(this, p_mediaFileType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) do
    _ = this
    JR.call(JR.get(this, :readerFileTypesHashMap), :jm_containsKey, [p_mediaFileType])
  end


  def jm_isWriterSupported(this, p_mediaFileType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) do
    _ = this
    JR.call(JR.get(this, :readerFileTypesHashMap), :jm_containsKey, [p_mediaFileType])
  end


  def jm_isSupported(this, p_mediaFileType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) do
    _ = this
    (JR.call(this, :jm_isReaderSupported, [p_mediaFileType]) && JR.call(this, :jm_isWriterSupported, [p_mediaFileType]))
  end


  def jm_isMedia(this, p_mediaFileType, p_aMediaType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) and (is_binary(p_aMediaType) or is_nil(p_aMediaType)) do
    _ = this
    (JR.call(this, :jm_isReaderMedia, [p_mediaFileType, p_aMediaType]) && JR.call(this, :jm_isWriterMedia, [p_mediaFileType, p_aMediaType]))
  end


  def jm_isReaderMedia(this, p_mediaFileType, p_aMediaType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) and (is_binary(p_aMediaType) or is_nil(p_aMediaType)) do
    _ = this
    __MODULE__.jm_isMedia(this, p_mediaFileType, p_aMediaType, JR.get(this, :readerFileTypesHashMap))
  end


  def jm_isWriterMedia(this, p_mediaFileType, p_aMediaType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) and (is_binary(p_aMediaType) or is_nil(p_aMediaType)) do
    _ = this
    __MODULE__.jm_isMedia(this, p_mediaFileType, p_aMediaType, JR.get(this, :writerFileTypesHashMap))
  end


  def jm_isMedia(this, p_mediaFileType, p_aMediaType, p_hashMap) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) and (is_binary(p_aMediaType) or is_nil(p_aMediaType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_hashMap, :jm_containsKey, [p_mediaFileType]) do
            l_mediaType = JR.call(p_hashMap, :jm_get, [p_mediaFileType])
            if (JR.call(l_mediaType, :jm_compareTo, [p_aMediaType]) == 0) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            throw({:jreturn, false})
        end
    end)
  end
end


