# Generated Code Do Not Modify
# package org.platform.opengl

defmodule OpenGLGLUUtils do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLGLUUtils.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OpenGLGLUUtils.jstatic_instance()})
    end)
  end


  def jm_makeByteBuffer(this, p_bmp, p_flip) when is_boolean(p_flip) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bmp, p_bmp)
      JR.lset(f, :flip, p_flip)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_texImage2D(this, p_gl, p_glVersion, p_target, p_level, p_generateMipMap, p_openGLESImage, p_border, p_flip) when (is_binary(p_glVersion) or is_nil(p_glVersion)) and is_integer(p_target) and is_integer(p_level) and is_boolean(p_generateMipMap) and is_integer(p_border) and is_boolean(p_flip) do
    cond do
      JR.instance_of(p_openGLESImage, OpenGLESImage) -> jm_texImage2D__LGL10_2LString_2IIZLOpenGLESImage_2IZ(this, p_gl, p_glVersion, p_target, p_level, p_generateMipMap, p_openGLESImage, p_border, p_flip)
      true -> jm_texImage2D__LGL10_2LString_2IIZLOpenGLBitmap_2IZ(this, p_gl, p_glVersion, p_target, p_level, p_generateMipMap, p_openGLESImage, p_border, p_flip)
    end
  end

  # Java overload texImage2D(GL10 gl, String glVersion, INT target, INT level, BOOLEAN generateMipMap, OpenGLBitmap bitmap, INT border, BOOLEAN flip) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_texImage2D__LGL10_2LString_2IIZLOpenGLESImage_2IZ(this, p_gl, p_glVersion, p_target, p_level, p_generateMipMap, p_openGLESImage, p_border, p_flip) when (is_binary(p_glVersion) or is_nil(p_glVersion)) and is_integer(p_target) and is_integer(p_level) and is_boolean(p_generateMipMap) and is_integer(p_border) and is_boolean(p_flip) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :glVersion, p_glVersion)
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :generateMipMap, p_generateMipMap)
      JR.lset(f, :openGLESImage, p_openGLESImage)
      JR.lset(f, :border, p_border)
      JR.lset(f, :flip, p_flip)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_texImage2D__LGL10_2LString_2IIZLOpenGLBitmap_2IZ(this, p_gl, p_glVersion, p_target, p_level, p_generateMipMap, p_bitmap, p_border, p_flip) when (is_binary(p_glVersion) or is_nil(p_glVersion)) and is_integer(p_target) and is_integer(p_level) and is_boolean(p_generateMipMap) and is_integer(p_border) and is_boolean(p_flip) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :glVersion, p_glVersion)
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :generateMipMap, p_generateMipMap)
      JR.lset(f, :bitmap, p_bitmap)
      JR.lset(f, :border, p_border)
      JR.lset(f, :flip, p_flip)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

end


