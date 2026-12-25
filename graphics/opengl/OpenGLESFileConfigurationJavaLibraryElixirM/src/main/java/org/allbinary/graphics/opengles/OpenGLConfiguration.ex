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
# package org.allbinary.graphics.opengles

defmodule OpenGLConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageColor), do: OpenGLFeature
  def jparam_type(:jm_setColor), do: OpenGLFeature
  def jparam_type(:jm_setVersionSelector), do: OpenGLFeature
  def jparam_type(:jm_setType), do: OpenGLFeature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :FILE, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :opengl, false)
    JR.put(this, :type, nil)
    JR.put(this, :imageColor, nil)
    JR.put(this, :color, nil)
    JR.put(this, :versionSelector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :FILE, "OpenGLConfiguration.dat")
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.put(this, :opengl, false)
        JR.rput(this, :type, JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AS_GAME_THREAD))
        JR.rput(this, :imageColor, JR.get(OpenGLFeatureFactory.jm_getInstance(), :IMAGE_COLOR_DEPTH_4444))
        JR.rput(this, :color, JR.get(OpenGLFeatureFactory.jm_getInstance(), :IMAGE_COLOR_DEPTH_4444))
        JR.rput(this, :versionSelector, JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AUTO_SELECT))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (OpenGLConfiguration.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            OpenGLConfiguration.jstatic_set_instance(OpenGLConfiguration.jnew())
        end
        throw({:jreturn, OpenGLConfiguration.jstatic_instance()})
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
        try do
            if JR.call(FileFactory.jm_getInstance(), :jm_isFile, [JR.get(this, :FILE)]) do
                __MODULE__.jm_read(this)
            else
                JR.call(this, :jm_write, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
        l_fileInputStream = JR.call(l_fileInputStreamFactory, :jm_getFileInputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)])
        l_dataInputStream = DataInputStream.jnew(l_fileInputStream)
        l_openGLValue = JR.call(l_dataInputStream, :jm_readInt, [])
        if (l_openGLValue == 0) do
            JR.call(this, :jm_setOpenGL, [false])
        else
            if (l_openGLValue == 1) do
            JR.call(this, :jm_setOpenGL, [true])
        else
            throw({:jexception, JR.exception("Exception", "Invalid OpenGL Setting")})
        end
        end
        l_version = JR.call(l_dataInputStream, :jm_readUTF, [])
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_version, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setVersionSelector, [JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_version, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_MINIMUM), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setVersionSelector, [JR.get(l_openGLFeatureFactory, :OPENGL_MINIMUM)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading version selector: " <> JR.str(l_version))})
        end
        end
        l_type = JR.call(l_dataInputStream, :jm_readUTF, [])
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_type, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_AS_GAME_THREAD), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setType, [JR.get(l_openGLFeatureFactory, :OPENGL_AS_GAME_THREAD)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_type, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setType, [JR.get(l_openGLFeatureFactory, :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading image color")})
        end
        end
        l_imageColor = JR.call(l_dataInputStream, :jm_readUTF, [])
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_imageColor, JR.call(JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_imageColor, JR.call(JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_imageColor, JR.call(JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading image color: " <> JR.str(l_imageColor))})
        end
        end
        end
        l_color = JR.call(l_dataInputStream, :jm_readUTF, [])
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_color, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_color, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_565), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_565)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_color, JR.call(JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_8888), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_8888)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading color: " <> JR.str(l_color))})
        end
        end
        end
        PreLogUtil.jm_put("Read Configuration: " <> JR.str(JR.call(this, :jm_toString, [])), this, "read")
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :closeable, NullCloseable.jstatic_NULL_CLOSEABLE())
        try do
            PreLogUtil.jm_put("Write Configuration: " <> JR.str(JR.call(this, :jm_toString, [])), this, "write")
            l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
            l_fileOutputStream = JR.call(l_fileInputStreamFactory, :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)])
            l_dataOutputStream = AbDataOutputStream.jnew(l_fileOutputStream)
            JR.lset(f, :closeable, l_dataOutputStream)
            if JR.call(this, :jm_isOpenGL, []) do
                JR.call(l_dataOutputStream, :jm_writeInt, [1])
            else
                JR.call(l_dataOutputStream, :jm_writeInt, [0])
            end
            JR.call(l_dataOutputStream, :jm_writeUTF, [JR.call(JR.call(this, :jm_getVersionSelector, []), :jm_getName, [])])
            JR.call(l_dataOutputStream, :jm_writeUTF, [JR.call(JR.call(this, :jm_getType, []), :jm_getName, [])])
            JR.call(l_dataOutputStream, :jm_writeUTF, [JR.call(JR.call(this, :jm_getImageColor, []), :jm_getName, [])])
            JR.call(l_dataOutputStream, :jm_writeUTF, [JR.call(JR.call(this, :jm_getColor, []), :jm_getName, [])])
            JR.call(l_dataOutputStream, :jm_flush, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :closeable)])
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :STATIC)]) do
            l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
            if JR.call(this, :jm_isOpenGL, []) do
                if ((JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)])) do
                    if !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Turning on OpenGL as Default", this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(l_features, :jm_addDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Type Feature: " <> JR.str(JR.call(this, :jm_getType, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(l_features, :jm_addDefault, [JR.call(this, :jm_getType, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL ImageColor Feature: " <> JR.str(JR.call(this, :jm_getImageColor, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(l_features, :jm_addDefault, [JR.call(this, :jm_getImageColor, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Color Feature: " <> JR.str(JR.call(this, :jm_getColor, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(l_features, :jm_addDefault, [JR.call(this, :jm_getColor, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Version Selector Feature: " <> JR.str(JR.call(this, :jm_getVersionSelector, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(l_features, :jm_addDefault, [JR.call(this, :jm_getVersionSelector, [])])
                    end
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, JR.get(JR.get(this, :commonStrings), :INIT)])
                end
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["OpenGL is Off", this, JR.get(JR.get(this, :commonStrings), :INIT)])
            end
        else
            if (JR.call(this, :jm_isOpenGL, []) && !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
                PreLogUtil.jm_put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, JR.get(JR.get(this, :commonStrings), :INIT))
            end
        end
        PreLogUtil.jm_put(JR.call(this, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT))
    end)
  end


  def jm_update(this, p_gameFeature, p_colorLocked) when is_boolean(p_colorLocked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        JR.lset(f, :modified, false)
        if (p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL)) do
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                if !JR.call(this, :jm_isOpenGL, []) do
                    JR.call(this, :jm_setOpenGL, [true])
                    JR.lset(f, :modified, true)
                end
            else
                if JR.call(this, :jm_isOpenGL, []) do
                    JR.call(this, :jm_setOpenGL, [false])
                    JR.lset(f, :modified, true)
                end
            end
        end
        if ((p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_AS_GAME_THREAD))) do
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                if (p_gameFeature != JR.call(this, :jm_getType, [])) do
                    JR.call(this, :jm_setType, [p_gameFeature])
                    JR.lset(f, :modified, true)
                end
            end
        end
        if (((p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_565))) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_8888))) do
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                if (JR.call(this, :jm_getImageColor, []) != p_gameFeature) do
                    JR.call(this, :jm_setImageColor, [p_gameFeature])
                    if p_colorLocked do
                        if (p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)) do
                            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_4444)])
                        else
                            if (p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_565)) do
                            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_565)])
                        else
                            if (p_gameFeature == JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_8888)) do
                            JR.call(this, :jm_setColor, [JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_8888)])
                        end
                        end
                        end
                    end
                    JR.lset(f, :modified, true)
                end
            end
        end
        if (((p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_4444)) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_565))) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_COLOR_DEPTH_8888))) do
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                if (JR.call(this, :jm_getColor, []) != p_gameFeature) do
                    JR.call(this, :jm_setColor, [p_gameFeature])
                    JR.lset(f, :modified, true)
                end
            end
        end
        if ((p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT)) || (p_gameFeature == JR.get(l_openGLFeatureFactory, :OPENGL_MINIMUM))) do
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                JR.call(this, :jm_setVersionSelector, [p_gameFeature])
            end
            JR.lset(f, :modified, true)
        end
        if JR.lget(f, :modified) do
            JR.call(this, :jm_write, [])
        end
    end)
  end


  def jm_setOpenGL(this, p_opengl) when is_boolean(p_opengl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :opengl, p_opengl)
    end)
  end


  def jm_isOpenGL(this) do
    _ = this
    JR.get(this, :opengl)
  end


  def jm_setImageColor(this, p_imageColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageColor, p_imageColor)
    end)
  end


  def jm_getImageColor(this) do
    _ = this
    JR.get(this, :imageColor)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :color, p_color)
    end)
  end


  def jm_getColor(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_setVersionSelector(this, p_versionSelector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :versionSelector, p_versionSelector)
    end)
  end


  def jm_getVersionSelector(this) do
    _ = this
    JR.get(this, :versionSelector)
  end


  def jm_setType(this, p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :type, p_type)
    end)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [" isOpenGL: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isOpenGL, [])])
        JR.call(l_stringBuffer, :jm_append, [" VersionSelector: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.call(this, :jm_getVersionSelector, [])])])
        JR.call(l_stringBuffer, :jm_append, [" Type: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.call(this, :jm_getType, [])])])
        JR.call(l_stringBuffer, :jm_append, [" Image Color: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.call(this, :jm_getImageColor, [])])])
        JR.call(l_stringBuffer, :jm_append, [" Color: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.call(this, :jm_getColor, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


