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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageColor), do: OpenGLFeature
  def jparam_type(:jm_setColor), do: OpenGLFeature
  def jparam_type(:jm_setVersionSelector), do: OpenGLFeature
  def jparam_type(:jm_setType), do: OpenGLFeature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT) end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :FILE, "OpenGLConfiguration.dat")
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :tsUtil, TsUtil.jm_getInstance())
        JR.put(this, :opengl, false)
        JR.put(this, :type, JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AS_GAME_THREAD))
        JR.put(this, :imageColor, JR.get(OpenGLFeatureFactory.jm_getInstance(), :IMAGE_COLOR_DEPTH_4444))
        JR.put(this, :color, JR.get(OpenGLFeatureFactory.jm_getInstance(), :IMAGE_COLOR_DEPTH_4444))
        JR.put(this, :versionSelector, JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL_AUTO_SELECT))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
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
                JR.call(this, :jm_read, [])
            else
                JR.call(this, :jm_write, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
        end
    end)
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
        JR.lset(f, :fileInputStreamFactory, FileStreamFactory.jm_getInstance())
        JR.lset(f, :fileInputStream, JR.call(JR.lget(f, :fileInputStreamFactory), :jm_getFileInputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)]))
        JR.lset(f, :dataInputStream, DataInputStream.jnew(JR.lget(f, :fileInputStream)))
        JR.lset(f, :openGLValue, JR.call(JR.lget(f, :dataInputStream), :jm_readInt, []))
        if (JR.lget(f, :openGLValue) == 0) do
            JR.call(this, :jm_setOpenGL, [false])
        else
            if (JR.lget(f, :openGLValue) == 1) do
            JR.call(this, :jm_setOpenGL, [true])
        else
            throw({:jexception, JR.exception("Exception", "Invalid OpenGL Setting")})
        end
        end
        JR.lset(f, :version, JR.call(JR.lget(f, :dataInputStream), :jm_readUTF, []))
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :version), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AUTO_SELECT), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setVersionSelector, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AUTO_SELECT)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :version), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_MINIMUM), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setVersionSelector, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_MINIMUM)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading version selector: " <> JR.lget(f, :version))})
        end
        end
        JR.lset(f, :type, JR.call(JR.lget(f, :dataInputStream), :jm_readUTF, []))
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :type), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AS_GAME_THREAD), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setType, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AS_GAME_THREAD)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :type), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setType, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading image color")})
        end
        end
        JR.lset(f, :imageColor, JR.call(JR.lget(f, :dataInputStream), :jm_readUTF, []))
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :imageColor), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :imageColor), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :imageColor), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setImageColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading image color: " <> JR.lget(f, :imageColor))})
        end
        end
        end
        JR.lset(f, :color, JR.call(JR.lget(f, :dataInputStream), :jm_readUTF, []))
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :color), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_4444), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_4444)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :color), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_565), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_565)])
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.lget(f, :color), JR.call(JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_8888), :jm_getName, [])]) == 0) do
            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_8888)])
        else
            throw({:jexception, JR.exception("Exception", "OpenGLConfiguration: Error reading color: " <> JR.lget(f, :color))})
        end
        end
        end
        PreLogUtil.jm_put("Read Configuration: " <> JR.call(this, :jm_toString, []), this, "read")
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :closeable, NullCloseable.jstatic_NULL_CLOSEABLE())
        try do
            PreLogUtil.jm_put("Write Configuration: " <> JR.call(this, :jm_toString, []), this, "write")
            JR.lset(f, :fileInputStreamFactory, FileStreamFactory.jm_getInstance())
            JR.lset(f, :fileOutputStream, JR.call(JR.lget(f, :fileInputStreamFactory), :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)]))
            JR.lset(f, :dataOutputStream, AbDataOutputStream.jnew(JR.lget(f, :fileOutputStream)))
            JR.lset(f, :closeable, JR.lget(f, :dataOutputStream))
            if JR.call(this, :jm_isOpenGL, []) do
                JR.call(JR.lget(f, :dataOutputStream), :jm_writeInt, [1])
            else
                JR.call(JR.lget(f, :dataOutputStream), :jm_writeInt, [0])
            end
            JR.call(JR.lget(f, :dataOutputStream), :jm_writeUTF, [JR.call(JR.call(this, :jm_getVersionSelector, []), :jm_getName, [])])
            JR.call(JR.lget(f, :dataOutputStream), :jm_writeUTF, [JR.call(JR.call(this, :jm_getType, []), :jm_getName, [])])
            JR.call(JR.lget(f, :dataOutputStream), :jm_writeUTF, [JR.call(JR.call(this, :jm_getImageColor, []), :jm_getName, [])])
            JR.call(JR.lget(f, :dataOutputStream), :jm_writeUTF, [JR.call(JR.call(this, :jm_getColor, []), :jm_getName, [])])
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :closeable)])
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :features, Features.jm_getInstance())
        if JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_isChangedFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :STATIC)]) do
            JR.lset(f, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
            if JR.call(this, :jm_isOpenGL, []) do
                if ((JR.call(JR.lget(f, :features), :jm_isFeature, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_2D)]) || JR.call(JR.lget(f, :features), :jm_isFeature, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_3D)])) || JR.call(JR.lget(f, :features), :jm_isFeature, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_2D_AND_3D)])) do
                    if !JR.call(JR.lget(f, :features), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Turning on OpenGL as Default", this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(JR.lget(f, :features), :jm_addDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Type Feature: " <> JR.str(JR.call(this, :jm_getType, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(JR.lget(f, :features), :jm_addDefault, [JR.call(this, :jm_getType, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL ImageColor Feature: " <> JR.str(JR.call(this, :jm_getImageColor, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(JR.lget(f, :features), :jm_addDefault, [JR.call(this, :jm_getImageColor, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Color Feature: " <> JR.str(JR.call(this, :jm_getColor, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(JR.lget(f, :features), :jm_addDefault, [JR.call(this, :jm_getColor, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Using OpenGL Version Selector Feature: " <> JR.str(JR.call(this, :jm_getVersionSelector, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                        JR.call(JR.lget(f, :features), :jm_addDefault, [JR.call(this, :jm_getVersionSelector, [])])
                    end
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, JR.get(JR.get(this, :commonStrings), :INIT)])
                end
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["OpenGL is Off", this, JR.get(JR.get(this, :commonStrings), :INIT)])
            end
        else
            if (JR.call(this, :jm_isOpenGL, []) && !JR.call(JR.lget(f, :features), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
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
      JR.lset(f, :gameFeature, p_gameFeature)
      JR.lset(f, :colorLocked, p_colorLocked)
        JR.lset(f, :features, Features.jm_getInstance())
        JR.lset(f, :openGLFeatureFactory, OpenGLFeatureFactory.jm_getInstance())
        JR.lset(f, :modified, false)
        if (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL)) do
            if JR.call(JR.lget(f, :features), :jm_isFeature, [JR.lget(f, :gameFeature)]) do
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
        if ((JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AS_GAME_THREAD))) do
            if JR.call(JR.lget(f, :features), :jm_isFeature, [JR.lget(f, :gameFeature)]) do
                if (JR.lget(f, :gameFeature) != JR.call(this, :jm_getType, [])) do
                    JR.call(this, :jm_setType, [JR.lget(f, :gameFeature)])
                    JR.lset(f, :modified, true)
                end
            end
        end
        if (((JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444)) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_565))) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_8888))) do
            if JR.call(JR.lget(f, :features), :jm_isFeature, [JR.lget(f, :gameFeature)]) do
                if (JR.call(this, :jm_getImageColor, []) != JR.lget(f, :gameFeature)) do
                    JR.call(this, :jm_setImageColor, [JR.lget(f, :gameFeature)])
                    if JR.lget(f, :colorLocked) do
                        if (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_4444)) do
                            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_4444)])
                        else
                            if (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_565)) do
                            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_565)])
                        else
                            if (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :IMAGE_COLOR_DEPTH_8888)) do
                            JR.call(this, :jm_setColor, [JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_8888)])
                        end
                        end
                        end
                    end
                    JR.lset(f, :modified, true)
                end
            end
        end
        if (((JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_4444)) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_565))) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_COLOR_DEPTH_8888))) do
            if JR.call(JR.lget(f, :features), :jm_isFeature, [JR.lget(f, :gameFeature)]) do
                if (JR.call(this, :jm_getColor, []) != JR.lget(f, :gameFeature)) do
                    JR.call(this, :jm_setColor, [JR.lget(f, :gameFeature)])
                    JR.lset(f, :modified, true)
                end
            end
        end
        if ((JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_AUTO_SELECT)) || (JR.lget(f, :gameFeature) == JR.get(JR.lget(f, :openGLFeatureFactory), :OPENGL_MINIMUM))) do
            if JR.call(JR.lget(f, :features), :jm_isFeature, [JR.lget(f, :gameFeature)]) do
                JR.call(this, :jm_setVersionSelector, [JR.lget(f, :gameFeature)])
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
      f = JR.frame()
      _ = f
      JR.lset(f, :opengl, p_opengl)
        JR.put(this, :opengl, JR.lget(f, :opengl))
    end)
  end


  def jm_isOpenGL(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :opengl)})
    end)
  end


  def jm_setImageColor(this, p_imageColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :imageColor, p_imageColor)
        JR.put(this, :imageColor, JR.lget(f, :imageColor))
    end)
  end


  def jm_getImageColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :imageColor)})
    end)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :color, p_color)
        JR.put(this, :color, JR.lget(f, :color))
    end)
  end


  def jm_getColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :color)})
    end)
  end


  def jm_setVersionSelector(this, p_versionSelector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :versionSelector, p_versionSelector)
        JR.put(this, :versionSelector, JR.lget(f, :versionSelector))
    end)
  end


  def jm_getVersionSelector(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :versionSelector)})
    end)
  end


  def jm_setType(this, p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
        JR.put(this, :type, JR.lget(f, :type))
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :type)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.lset(f, :stringUtil, StringUtil.jm_getInstance())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" isOpenGL: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(this, :jm_isOpenGL, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" VersionSelector: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.call(this, :jm_getVersionSelector, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Type: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.call(this, :jm_getType, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Image Color: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.call(this, :jm_getImageColor, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Color: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.call(this, :jm_getColor, [])])])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


