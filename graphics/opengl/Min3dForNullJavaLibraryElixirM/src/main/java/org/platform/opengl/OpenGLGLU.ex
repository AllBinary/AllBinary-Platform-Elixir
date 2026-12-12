# Generated Code Do Not Modify
# package org.platform.opengl

defmodule OpenGLGLU do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLGLU.jnew() end)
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
    OpenGLGLU.jstatic_instance()
  end


  def jm_gluLookAt(this, p_gl, p_eyeX, p_eyeY, p_eyeZ, p_centerX, p_centerY, p_centerZ, p_upX, p_upY, p_upZ) when is_number(p_eyeX) and is_number(p_eyeY) and is_number(p_eyeZ) and is_number(p_centerX) and is_number(p_centerY) and is_number(p_centerZ) and is_number(p_upX) and is_number(p_upY) and is_number(p_upZ) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_gluProject(this, p_gl, p_objX, p_objY, p_objZ, p_model, p_modelOffset, p_project, p_projectOffset, p_view, p_viewOffset, p_win, p_winOffset) when is_number(p_objX) and is_number(p_objY) and is_number(p_objZ) and is_integer(p_modelOffset) and is_integer(p_projectOffset) and is_integer(p_viewOffset) and is_integer(p_winOffset) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_gluUnProject(this, p_gl, p_winX, p_winY, p_winZ, p_model, p_modelOffset, p_project, p_projectOffset, p_view, p_viewOffset, p_obj, p_objOffset) when is_number(p_winX) and is_number(p_winY) and is_number(p_winZ) and is_integer(p_modelOffset) and is_integer(p_projectOffset) and is_integer(p_viewOffset) and is_integer(p_objOffset) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_glFrustumf(this, p_gl, p_lt, p_rt, p_btm, p_top, p_zNear, p_zFar) when is_number(p_lt) and is_number(p_rt) and is_number(p_btm) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


