# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

defmodule ShaderOpenGLProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: OpenGLProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process0), do: GL10
  def jparam_type(:jm_process1), do: GL10
  def jparam_type(:jm_process), do: GL10
  def jparam_type(:jm_process2), do: GL10
  def jparam_type(:jm_process3), do: GL10
  def jparam_type(_), do: nil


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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      OpenGLProcessor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_process0(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end


  def jm_process1(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end


  def jm_process(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end


  def jm_process2(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end


  def jm_process3(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end
end


