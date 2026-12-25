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
# package org.allbinary.opengles

#JOGLEToKhronosGL11
defmodule JOGL11 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JOGL10
  def jinterfaces(), do: [GL11]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gl11, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_gl) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gl)
    this
  end

  def jinit(this, p_gl) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JOGL11.jinit(this, p_gl, p_gl)
    end)
  end


  def jnew(p_gl, p_gl2) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gl, p_gl2)
    this
  end

  def jinit(this, p_gl, p_gl2) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JOGL10.jinit(this, p_gl, p_gl2)
        JOGL11.jinitfields(this)
        JR.rput(this, :gl11, JR.implicit(this, __MODULE__, :jm_getJOGLGL, []))
    end)
  end


  def jm_glBindBuffer(this, p_target, p_buffer) when is_integer(p_target) and is_integer(p_buffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glBindBuffer, [p_target, p_buffer])
    end)
  end

  def jm_glBindBuffer(this, a1, a2), do: JR.scall(JOGL10, :jm_glBindBuffer, [this, a1, a2])


  def jm_glBufferData(this, p_target, p_size, p_data, p_usage) when is_integer(p_target) and is_integer(p_size) and is_integer(p_usage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glBufferData, [p_target, p_size, p_data, p_usage])
    end)
  end

  def jm_glBufferData(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glBufferData, [this, a1, a2, a3, a4])


  def jm_glBufferSubData(this, p_target, p_offset, p_size, p_data) when is_integer(p_target) and is_integer(p_offset) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glBufferSubData, [p_target, p_offset, p_size, p_data])
    end)
  end

  def jm_glBufferSubData(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glBufferSubData, [this, a1, a2, a3, a4])


  def jm_glClipPlanef(this, p_plane, p_equation, p_offset) when is_integer(p_plane) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glClipPlanef, [p_plane, p_equation, p_offset])
    end)
  end

  def jm_glClipPlanef(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glClipPlanef, [this, a1, a2, a3])


  def jm_glClipPlanef(this, p_plane, p_equation) when is_integer(p_plane) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glClipPlanef, [p_plane, p_equation])
    end)
  end

  def jm_glClipPlanef(this, a1, a2), do: JR.scall(JOGL10, :jm_glClipPlanef, [this, a1, a2])


  def jm_glColor4ub(this, p_red, p_green, p_blue, p_alpha) when is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glColor4ub, [p_red, p_green, p_blue, p_alpha])
    end)
  end

  def jm_glColor4ub(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glColor4ub, [this, a1, a2, a3, a4])


  def jm_glColorPointer(this, p_size, p_type, p_stride, p_offset) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glColorPointer, [p_size, p_type, p_stride, p_offset])
    end)
  end

  def jm_glColorPointer(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glColorPointer, [this, a1, a2, a3, a4])


  def jm_glDeleteBuffers(this, p_n, p_buffers, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glDeleteBuffers, [p_n, p_buffers, p_offset])
    end)
  end

  def jm_glDeleteBuffers(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glDeleteBuffers, [this, a1, a2, a3])


  def jm_glDeleteBuffers(this, p_n, p_buffers) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glDeleteBuffers, [p_n, p_buffers])
    end)
  end

  def jm_glDeleteBuffers(this, a1, a2), do: JR.scall(JOGL10, :jm_glDeleteBuffers, [this, a1, a2])


  def jm_glDrawElements(this, p_mode, p_count, p_type, p_offset) when is_integer(p_mode) and is_integer(p_count) and is_integer(p_type) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glDrawElements, [p_mode, p_count, p_type, p_offset])
    end)
  end

  def jm_glDrawElements(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glDrawElements, [this, a1, a2, a3, a4])


  def jm_glGenBuffers(this, p_n, p_buffers, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGenBuffers, [p_n, p_buffers, p_offset])
    end)
  end

  def jm_glGenBuffers(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGenBuffers, [this, a1, a2, a3])


  def jm_glGenBuffers(this, p_n, p_buffers) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGenBuffers, [p_n, p_buffers])
    end)
  end

  def jm_glGenBuffers(this, a1, a2), do: JR.scall(JOGL10, :jm_glGenBuffers, [this, a1, a2])


  def jm_glGetBufferParameteriv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetBufferParameteriv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetBufferParameteriv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetBufferParameteriv, [this, a1, a2, a3, a4])


  def jm_glGetBufferParameteriv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetBufferParameteriv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glGetBufferParameteriv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetBufferParameteriv, [this, a1, a2, a3])


  def jm_glGetClipPlanef(this, p_pname, p_eqn, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetClipPlanef, [p_pname, p_eqn, p_offset])
    end)
  end

  def jm_glGetClipPlanef(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetClipPlanef, [this, a1, a2, a3])


  def jm_glGetClipPlanef(this, p_pname, p_eqn) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetClipPlanef, [p_pname, p_eqn])
    end)
  end

  def jm_glGetClipPlanef(this, a1, a2), do: JR.scall(JOGL10, :jm_glGetClipPlanef, [this, a1, a2])


  def jm_glGetFloatv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetFloatv, [p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetFloatv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetFloatv, [this, a1, a2, a3])


  def jm_glGetFloatv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetFloatv, [p_pname, p_params])
    end)
  end

  def jm_glGetFloatv(this, a1, a2), do: JR.scall(JOGL10, :jm_glGetFloatv, [this, a1, a2])


  def jm_glGetLightfv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetLightfv, [p_light, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetLightfv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetLightfv, [this, a1, a2, a3, a4])


  def jm_glGetLightfv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetLightfv, [p_light, p_pname, p_params])
    end)
  end

  def jm_glGetLightfv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetLightfv, [this, a1, a2, a3])


  def jm_glGetMaterialfv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetMaterialfv, [p_face, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetMaterialfv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetMaterialfv, [this, a1, a2, a3, a4])


  def jm_glGetMaterialfv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetMaterialfv, [p_face, p_pname, p_params])
    end)
  end

  def jm_glGetMaterialfv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetMaterialfv, [this, a1, a2, a3])


  def jm_glGetTexEnviv(this, p_env, p_pname, p_params, p_offset) when is_integer(p_env) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexEnviv, [p_env, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetTexEnviv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetTexEnviv, [this, a1, a2, a3, a4])


  def jm_glGetTexEnviv(this, p_env, p_pname, p_params) when is_integer(p_env) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexEnviv, [p_env, p_pname, p_params])
    end)
  end

  def jm_glGetTexEnviv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetTexEnviv, [this, a1, a2, a3])


  def jm_glGetTexParameterfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexParameterfv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetTexParameterfv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetTexParameterfv, [this, a1, a2, a3, a4])


  def jm_glGetTexParameterfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexParameterfv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glGetTexParameterfv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetTexParameterfv, [this, a1, a2, a3])


  def jm_glGetTexParameteriv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexParameteriv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glGetTexParameteriv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glGetTexParameteriv, [this, a1, a2, a3, a4])


  def jm_glGetTexParameteriv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glGetTexParameteriv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glGetTexParameteriv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glGetTexParameteriv, [this, a1, a2, a3])


  def jm_glIsBuffer(this, p_buffer) when is_integer(p_buffer) do
    _ = this
    JR.call(JR.get(this, :gl11), :jm_glIsBuffer, [p_buffer])
  end

  def jm_glIsBuffer(this, a1), do: JR.scall(JOGL10, :jm_glIsBuffer, [this, a1])


  def jm_glIsEnabled(this, p_cap) when is_integer(p_cap) do
    _ = this
    JR.call(JR.get(this, :gl11), :jm_glIsEnabled, [p_cap])
  end

  def jm_glIsEnabled(this, a1), do: JR.scall(JOGL10, :jm_glIsEnabled, [this, a1])


  def jm_glIsTexture(this, p_texture) when is_integer(p_texture) do
    _ = this
    JR.call(JR.get(this, :gl11), :jm_glIsTexture, [p_texture])
  end

  def jm_glIsTexture(this, a1), do: JR.scall(JOGL10, :jm_glIsTexture, [this, a1])


  def jm_glNormalPointer(this, p_type, p_stride, p_offset) when is_integer(p_type) and is_integer(p_stride) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glNormalPointer, [p_type, p_stride, p_offset])
    end)
  end

  def jm_glNormalPointer(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glNormalPointer, [this, a1, a2, a3])


  def jm_glPointParameterf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glPointParameterf, [p_pname, p_param])
    end)
  end

  def jm_glPointParameterf(this, a1, a2), do: JR.scall(JOGL10, :jm_glPointParameterf, [this, a1, a2])


  def jm_glPointParameterfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glPointParameterfv, [p_pname, p_params, p_offset])
    end)
  end

  def jm_glPointParameterfv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glPointParameterfv, [this, a1, a2, a3])


  def jm_glPointParameterfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glPointParameterfv, [p_pname, p_params])
    end)
  end

  def jm_glPointParameterfv(this, a1, a2), do: JR.scall(JOGL10, :jm_glPointParameterfv, [this, a1, a2])


  def jm_glTexCoordPointer(this, p_size, p_type, p_stride, p_offset) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexCoordPointer, [p_size, p_type, p_stride, p_offset])
    end)
  end

  def jm_glTexCoordPointer(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glTexCoordPointer, [this, a1, a2, a3, a4])


  def jm_glTexEnvi(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexEnvi, [p_target, p_pname, p_param])
    end)
  end

  def jm_glTexEnvi(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glTexEnvi, [this, a1, a2, a3])


  def jm_glTexEnviv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexEnviv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glTexEnviv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glTexEnviv, [this, a1, a2, a3, a4])


  def jm_glTexEnviv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexEnviv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glTexEnviv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glTexEnviv, [this, a1, a2, a3])


  def jm_glTexParameterfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameterfv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glTexParameterfv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glTexParameterfv, [this, a1, a2, a3, a4])


  def jm_glTexParameterfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameterfv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glTexParameterfv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glTexParameterfv, [this, a1, a2, a3])


  def jm_glTexParameteri(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameteri, [p_target, p_pname, p_param])
    end)
  end

  def jm_glTexParameteri(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glTexParameteri, [this, a1, a2, a3])


  def jm_glTexParameteriv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameteriv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glTexParameteriv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glTexParameteriv, [this, a1, a2, a3, a4])


  def jm_glTexParameteriv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameteriv, [p_target, p_pname, p_params])
    end)
  end

  def jm_glTexParameteriv(this, a1, a2, a3), do: JR.scall(JOGL10, :jm_glTexParameteriv, [this, a1, a2, a3])


  def jm_glTexParameterxv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glTexParameteriv, [p_target, p_pname, p_params, p_offset])
    end)
  end

  def jm_glTexParameterxv(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glTexParameterxv, [this, a1, a2, a3, a4])


  def jm_glVertexPointer(this, p_size, p_type, p_stride, p_offset) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl11), :jm_glVertexPointer, [p_size, p_type, p_stride, p_offset])
    end)
  end

  def jm_glVertexPointer(this, a1, a2, a3, a4), do: JR.scall(JOGL10, :jm_glVertexPointer, [this, a1, a2, a3, a4])
end


