# Generated Code Do Not Modify
# package org.allbinary.device

defmodule OpenGLESGraphics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Graphics
  def jinterfaces(), do: [OpenGLSurfaceChangedInterface, GraphicsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateGL), do: GL
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gl, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gl, NullGL10.jstatic_NULL_GL10())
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
      Graphics.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_updateGL(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setOrthoginalMode(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setCameraMode(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getGl10(this) do
    _ = this
    JR.get(this, :gl)
  end


  def jm_setFontDebug(this, p_font, p_fontDebug) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


