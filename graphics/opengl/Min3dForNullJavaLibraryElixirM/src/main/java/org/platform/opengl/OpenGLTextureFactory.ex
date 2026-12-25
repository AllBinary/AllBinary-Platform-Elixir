# Generated Code Do Not Modify
# package org.platform.opengl

defmodule OpenGLTextureFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlatformTextureBaseFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLTextureFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gluUtils, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gluUtils, OpenGLGLUUtils.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLTextureFactory.jstatic_instance()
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
      PlatformTextureBaseFactory.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_load(this, p_gl, p_target, p_level, p_image, p_border, p_flip) when is_integer(p_target) and is_integer(p_level) and is_integer(p_border) and is_boolean(p_flip) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_load(this, a1, a2, a3, a4, a5, a6), do: JR.scall(PlatformTextureBaseFactory, :jm_load, [this, a1, a2, a3, a4, a5, a6])
end


