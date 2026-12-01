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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OpenGLGLU.jstatic_instance()})
    end)
  end


  def jm_gluLookAt(this, p_gl, p_eyeX, p_eyeY, p_eyeZ, p_centerX, p_centerY, p_centerZ, p_upX, p_upY, p_upZ) when is_number(p_eyeX) and is_number(p_eyeY) and is_number(p_eyeZ) and is_number(p_centerX) and is_number(p_centerY) and is_number(p_centerZ) and is_number(p_upX) and is_number(p_upY) and is_number(p_upZ) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :eyeX, p_eyeX)
      JR.lset(f, :eyeY, p_eyeY)
      JR.lset(f, :eyeZ, p_eyeZ)
      JR.lset(f, :centerX, p_centerX)
      JR.lset(f, :centerY, p_centerY)
      JR.lset(f, :centerZ, p_centerZ)
      JR.lset(f, :upX, p_upX)
      JR.lset(f, :upY, p_upY)
      JR.lset(f, :upZ, p_upZ)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_gluProject(this, p_gl, p_objX, p_objY, p_objZ, p_model, p_modelOffset, p_project, p_projectOffset, p_view, p_viewOffset, p_win, p_winOffset) when is_number(p_objX) and is_number(p_objY) and is_number(p_objZ) and is_integer(p_modelOffset) and is_integer(p_projectOffset) and is_integer(p_viewOffset) and is_integer(p_winOffset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :objX, p_objX)
      JR.lset(f, :objY, p_objY)
      JR.lset(f, :objZ, p_objZ)
      JR.lset(f, :model, p_model)
      JR.lset(f, :modelOffset, p_modelOffset)
      JR.lset(f, :project, p_project)
      JR.lset(f, :projectOffset, p_projectOffset)
      JR.lset(f, :view, p_view)
      JR.lset(f, :viewOffset, p_viewOffset)
      JR.lset(f, :win, p_win)
      JR.lset(f, :winOffset, p_winOffset)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_gluUnProject(this, p_gl, p_winX, p_winY, p_winZ, p_model, p_modelOffset, p_project, p_projectOffset, p_view, p_viewOffset, p_obj, p_objOffset) when is_number(p_winX) and is_number(p_winY) and is_number(p_winZ) and is_integer(p_modelOffset) and is_integer(p_projectOffset) and is_integer(p_viewOffset) and is_integer(p_objOffset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :winX, p_winX)
      JR.lset(f, :winY, p_winY)
      JR.lset(f, :winZ, p_winZ)
      JR.lset(f, :model, p_model)
      JR.lset(f, :modelOffset, p_modelOffset)
      JR.lset(f, :project, p_project)
      JR.lset(f, :projectOffset, p_projectOffset)
      JR.lset(f, :view, p_view)
      JR.lset(f, :viewOffset, p_viewOffset)
      JR.lset(f, :obj, p_obj)
      JR.lset(f, :objOffset, p_objOffset)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_glFrustumf(this, p_gl, p_lt, p_rt, p_btm, p_top, p_zNear, p_zFar) when is_number(p_lt) and is_number(p_rt) and is_number(p_btm) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :lt, p_lt)
      JR.lset(f, :rt, p_rt)
      JR.lset(f, :btm, p_btm)
      JR.lset(f, :top, p_top)
      JR.lset(f, :zNear, p_zNear)
      JR.lset(f, :zFar, p_zFar)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


