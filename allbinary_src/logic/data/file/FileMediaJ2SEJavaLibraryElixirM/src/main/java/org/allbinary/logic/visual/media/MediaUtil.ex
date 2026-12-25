# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

#import com.sun.imageio.plugins.common.ImageUtil;
defmodule MediaUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getImageBufferPropertyHashMap, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MediaUtil.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MediaUtil.jstatic_instance()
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


  def jm_saveImageFile(this, p_originalImageFile, p_newImageFileName, p_category, p_mediaData, p_newWidth, p_newHeight) when (is_binary(p_newImageFileName) or is_nil(p_newImageFileName)) and (is_binary(p_category) or is_nil(p_category)) and is_integer(p_newWidth) and is_integer(p_newHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_originalImageFile == nil) || !JR.call(p_originalImageFile, :jm_isFile, [])) do
            throw({:jexception, JR.exception("Exception", "Original Image File Does Not Exist.")})
        end
        l_bufferedImage = ImageIOUtil.jm_read(p_originalImageFile)
        if (l_bufferedImage == nil) do
            throw({:jexception, JR.exception("Exception", "Unable to find ImageReader for this file.")})
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_hashMap = JR.call(this, :jm_getImageBufferPropertyHashMap, [l_bufferedImage])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Image Properties: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "saveImageFile()"])
        end
        l_imageFile = AbFile.jm_createAbFile(JR.str(p_category) <> JR.str(p_newImageFileName))
        JR.call(l_imageFile, :jm_createNewFile, [])
        l_imageUtil = ImageUtil.jm_getInstance()
        l_newBufferedImage = JR.call(l_imageUtil, :jm_createBufferedImageForSave, [l_bufferedImage, p_newWidth, p_newHeight])
        l_isWritten = ImageIOUtil.jm_write(l_newBufferedImage, JR.call(p_mediaData, :jm_getName, []), l_imageFile)
        if !l_isWritten do
            throw({:jexception, JR.exception("Exception", "Unable to write.")})
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_commonLabels = CommonLabels.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Get Path: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_originalImageFile, :jm_getPath, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nNewImageFileName: "])
            JR.call(l_stringBuffer, :jm_append, [p_newImageFileName])
            JR.call(l_stringBuffer, :jm_append, ["\nCategory: "])
            JR.call(l_stringBuffer, :jm_append, [p_category])
            JR.call(l_stringBuffer, :jm_append, ["\nSave File Type: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_mediaData, :jm_getName, [])])
            JR.call(JR.call(l_stringBuffer, :jm_append, ["\nNew"]), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_newWidth])
            JR.call(JR.call(l_stringBuffer, :jm_append, ["\nNew"]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_newHeight])
            JR.call(l_stringBuffer, :jm_append, ["\nFile Length: "])
            JR.call(l_stringBuffer, :jm_appendlong, [JR.call(p_originalImageFile, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nNew File Length: "])
            JR.call(l_stringBuffer, :jm_appendlong, [JR.call(l_imageFile, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "saveImageFile()"])
        end
    end)
  end


  def jm_getImageBufferPropertyHashMap(p_bufferedImage) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_propertyStringArray = JR.call(p_bufferedImage, :jm_getPropertyNames, [])
        if (l_propertyStringArray != nil) do
            (jloop_n73860 = fn jloop_n73860, l_index ->
              if (l_index < JR.alength(l_propertyStringArray)) do
                l_propertyObject = JR.call(p_bufferedImage, :jm_getProperty, [JR.aget(l_propertyStringArray, l_index)])
                JR.call(l_hashMap, :jm_put, [JR.aget(l_propertyStringArray, l_index), JR.call(l_propertyObject, :jm_toString, [])])
                jloop_n73860.(jloop_n73860, JR.int32(l_index + 1))
              end
            end
            jloop_n73860.(jloop_n73860, 0))
        end
        throw({:jreturn, l_hashMap})
    end)
  end
end


