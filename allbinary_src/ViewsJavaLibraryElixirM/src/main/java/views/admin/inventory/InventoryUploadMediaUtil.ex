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
# package views.admin.inventory

defmodule InventoryUploadMediaUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFileNames), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :mediaUtil, nil)
    JR.put(this, :LARGEWIDTH, 0)
    JR.put(this, :LARGEHEIGHT, 0)
    JR.put(this, :MEDIUMWIDTH, 0)
    JR.put(this, :MEDIUMHEIGHT, 0)
    JR.put(this, :SMALLWIDTH, 0)
    JR.put(this, :SMALLHEIGHT, 0)
    JR.put(this, :SMALL, nil)
    JR.put(this, :MEDIUM, nil)
    JR.put(this, :LARGE, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :itemInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :mediaUtil, MediaUtil.jm_getInstance())
        JR.put(this, :LARGEWIDTH, 1024)
        JR.put(this, :LARGEHEIGHT, 1024)
        JR.put(this, :MEDIUMWIDTH, 256)
        JR.put(this, :MEDIUMHEIGHT, 256)
        JR.put(this, :SMALLWIDTH, 128)
        JR.put(this, :SMALLHEIGHT, 128)
        JR.rput(this, :SMALL, "Small")
        JR.rput(this, :MEDIUM, "Medium")
        JR.rput(this, :LARGE, "Large")
        
        
    nil
  end


  def jnew(p_storeFrontInterface, p_itemInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface, p_itemInterface)
    this
  end

  def jinit(this, p_storeFrontInterface, p_itemInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontInterface, p_storeFrontInterface)
        JR.rput(this, :itemInterface, p_itemInterface)
    end)
  end


  def jm_saveFiles(this, p_byteArray, p_fileName, p_mediaData) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Start FileName: " <> JR.str(p_fileName), this, "saveFiles()"])
        end
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [p_fileName]) do
            throw({:jexception, JR.exception("Exception", "Image File Name Was Null")})
        end
        l_fileUtil = FileUtil.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHostNamePath, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])])
        l_fullPath = JR.call(l_stringBuffer, :jm_toString, [])
        l_imageDirectoryFile = AbFile.jm_createAbFile(l_fullPath)
        if !JR.call(l_imageDirectoryFile, :jm_isDirectory, []) do
            throw({:jexception, JR.exception("Exception", "Unable to save file to non existant directory")})
        end
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [l_fullPath])
        JR.call(l_stringBuffer, :jm_append, [p_fileName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_mediaData, :jm_getName, [])])
        l_originalImageFile = AbFile.jm_createAbFile(JR.call(l_stringBuffer, :jm_toString, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving Original Image: " <> JR.str(l_originalImageFile), this, "saveFiles()"])
        end
        JR.call(l_originalImageFile, :jm_createNewFile, [])
        JR.call(l_fileUtil, :jm_write, [ByteArrayInputStream.jnew(p_byteArray), l_originalImageFile])
        l_uploadMedia = UploadMediaSingleton.jm_getInstance()
        l_isMediaSupported = (JR.call(l_uploadMedia, :jm_isWriterSupported, [JR.call(p_mediaData, :jm_getName, [])]) || JR.call(l_uploadMedia, :jm_isReaderSupported, [JR.call(p_mediaData, :jm_getName, [])]))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["Is Image Type: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_mediaData, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [" supported: "])
            JR.call(l_stringBuffer, :jm_appendboolean, [l_isMediaSupported])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "saveFiles()"])
        end
        l_defaultMediaData = MediaData.jm_getDefault()
        __MODULE__.jm_setFileNames(this, p_fileName)
        if l_isMediaSupported do
            l_isMediaResizable = JR.call(l_uploadMedia, :jm_isWriterMedia, [JR.call(p_mediaData, :jm_getName, []), JR.get(MediaTypeData.jm_getInstance(), :RESIZABLE_MEDIA)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Is "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_mediaData, :jm_toString, [])])
                JR.call(l_stringBuffer, :jm_append, [" Image Resize Supported:"])
                JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_uploadMedia, :jm_isSupported, [JR.call(p_mediaData, :jm_getName, [])])])
                JR.call(l_stringBuffer, :jm_append, [" WriterMedia: "])
                JR.call(l_stringBuffer, :jm_appendboolean, [l_isMediaResizable])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "saveFiles()"])
            end
            if l_isMediaResizable do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving Small Image: " <> JR.str(JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, [])), this, "saveFiles()"])
                end
                JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, []), l_fullPath, p_mediaData, JR.get(this, :SMALLWIDTH), JR.get(this, :SMALLHEIGHT)])
                JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getMediumImage, []), l_fullPath, p_mediaData, JR.get(this, :MEDIUMWIDTH), JR.get(this, :MEDIUMHEIGHT)])
                JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getLargeImage, []), l_fullPath, p_mediaData, JR.get(this, :LARGEWIDTH), JR.get(this, :LARGEHEIGHT)])
            else
                l_isConvertable = JR.call(p_mediaData, :jm_isConvertableTo, [l_defaultMediaData])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, ["Converting: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_defaultMediaData, :jm_getName, [])])
                    JR.call(l_stringBuffer, :jm_append, [" into "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(p_mediaData, :jm_getName, [])])
                    JR.call(l_stringBuffer, :jm_append, [" if Convertable is it: "])
                    JR.call(l_stringBuffer, :jm_appendboolean, [l_isConvertable])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "saveFiles()"])
                end
                if l_isConvertable do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving Small Image: " <> JR.str(JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, [])), this, "saveFiles()"])
                    end
                    JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, []), l_fullPath, l_defaultMediaData, JR.get(this, :SMALLWIDTH), JR.get(this, :SMALLHEIGHT)])
                    JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getMediumImage, []), l_fullPath, l_defaultMediaData, JR.get(this, :MEDIUMWIDTH), JR.get(this, :MEDIUMHEIGHT)])
                    JR.call(JR.get(this, :mediaUtil), :jm_saveImageFile, [l_originalImageFile, JR.call(JR.get(this, :itemInterface), :jm_getLargeImage, []), l_fullPath, l_defaultMediaData, JR.get(this, :LARGEWIDTH), JR.get(this, :LARGEHEIGHT)])
                else
                    l_smallImageFile = AbFile.jm_createAbFile(JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, []))
                    JR.call(l_smallImageFile, :jm_createNewFile, [])
                    JR.call(l_fileUtil, :jm_write, [ByteArrayInputStream.jnew(p_byteArray), l_smallImageFile])
                    l_mediumImageFile = AbFile.jm_createAbFile(JR.call(JR.get(this, :itemInterface), :jm_getMediumImage, []))
                    JR.call(l_smallImageFile, :jm_createNewFile, [])
                    JR.call(l_fileUtil, :jm_write, [ByteArrayInputStream.jnew(p_byteArray), l_mediumImageFile])
                    l_largeImageFile = AbFile.jm_createAbFile(JR.call(JR.get(this, :itemInterface), :jm_getSmallImage, []))
                    JR.call(l_largeImageFile, :jm_createNewFile, [])
                    JR.call(l_fileUtil, :jm_write, [ByteArrayInputStream.jnew(p_byteArray), l_largeImageFile])
                end
            end
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :END), this, "saveFiles()"])
        end
        throw({:jreturn, JR.get(this, :itemInterface)})
    end)
  end


  def jm_setFileNames(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(MediaData.jm_getDefault(), :jm_getName, [])])
        l_END = JR.call(l_stringBuffer, :jm_toString, [])
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [p_fileName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SMALL)])
        JR.call(l_stringBuffer, :jm_append, [l_END])
        JR.lset(f, :newImageFileName, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(JR.get(this, :itemInterface), :jm_setSmallImage, [JR.lget(f, :newImageFileName)])
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [p_fileName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :MEDIUM)])
        JR.call(l_stringBuffer, :jm_append, [l_END])
        JR.lset(f, :newImageFileName, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(JR.get(this, :itemInterface), :jm_setMediumImage, [JR.lget(f, :newImageFileName)])
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [p_fileName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :LARGE)])
        JR.call(l_stringBuffer, :jm_append, [l_END])
        JR.lset(f, :newImageFileName, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(JR.get(this, :itemInterface), :jm_setLargeImage, [JR.lget(f, :newImageFileName)])
    end)
  end
end


