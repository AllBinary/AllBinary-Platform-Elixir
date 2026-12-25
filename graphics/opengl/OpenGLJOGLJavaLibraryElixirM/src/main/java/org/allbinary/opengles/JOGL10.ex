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

#JOGLEToKhronosGL10
defmodule JOGL10 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GL10]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_glLoadMatrixf), do: FloatBuffer
  def jparam_type(:jm_glMultMatrixf), do: FloatBuffer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :RED, nil)
    JR.put(this, :GREEN, nil)
    JR.put(this, :BLUE, nil)
    JR.put(this, :ALPHA, nil)
    JR.put(this, :PNAME, nil)
    JR.put(this, :_PNAME, nil)
    JR.put(this, :PARAM, nil)
    JR.put(this, :PARAMS, nil)
    JR.put(this, :LIGHT, nil)
    JR.put(this, :FACE, nil)
    JR.put(this, :TARGET, nil)
    JR.put(this, :gl10, nil)
    JR.put(this, :glu, nil)
    JR.put(this, :GL_LINE, 0)
    JR.put(this, :GL_QUAD_STRIP, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :RED, "red: ")
        JR.rput(this, :GREEN, " green: ")
        JR.rput(this, :BLUE, " blue: ")
        JR.rput(this, :ALPHA, " alpha: ")
        JR.rput(this, :PNAME, "pname: ")
        JR.rput(this, :_PNAME, " pname: ")
        JR.rput(this, :PARAM, " param: ")
        JR.rput(this, :PARAMS, " params: ")
        JR.rput(this, :LIGHT, "light: ")
        JR.rput(this, :FACE, "face: ")
        JR.rput(this, :TARGET, "target: ")
        
        
        
        
    nil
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :gl10, p_gl2)
        JR.rput(this, :glu, GLU.jm_createGLU(JR.get(this, :gl10)))
        JR.put(this, :GL_LINE, GL2.jstatic_GL_LINE())
        JR.put(this, :GL_QUAD_STRIP, GL2.jstatic_GL_QUAD_STRIP())
    end)
  end


  def jm_getJOGLGL(this) do
    _ = this
    JR.get(this, :gl10)
  end


  def jm_glActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glActiveTexture, [p_texture])
    end)
  end


  def jm_glAlphaFunc(this, p_func, p_ref) when is_integer(p_func) and is_number(p_ref) do
    p_ref = JR.f32(p_ref)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glAlphaFunc, [p_func, p_ref])
    end)
  end


  def jm_glBindTexture(this, p_target, p_texture) when is_integer(p_target) and is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glBindTexture, [p_target, p_texture])
    end)
  end


  def jm_glBlendFunc(this, p_sfactor, p_dfactor) when is_integer(p_sfactor) and is_integer(p_dfactor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glBlendFunc, [p_sfactor, p_dfactor])
    end)
  end


  def jm_glClear(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glClear, [p_mask])
    end)
  end


  def jm_glClearColor(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glClearColor, [p_red, p_green, p_blue, p_alpha])
    end)
  end


  def jm_glClearDepthf(this, p_depth) when is_number(p_depth) do
    p_depth = JR.f32(p_depth)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glClearDepthf, [p_depth])
    end)
  end


  def jm_glClearStencil(this, p_s) when is_integer(p_s) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glClearStencil, [p_s])
    end)
  end


  def jm_glClientActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glClientActiveTexture, [p_texture])
    end)
  end


  def jm_glColor4f(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glColor4f, [p_red, p_green, p_blue, p_alpha])
    end)
  end


  def jm_glColorMask(this, p_red, p_green, p_blue, p_alpha) when is_boolean(p_red) and is_boolean(p_green) and is_boolean(p_blue) and is_boolean(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glColorMask, [p_red, p_green, p_blue, p_alpha])
    end)
  end


  def jm_glColorPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glColorPointer, [p_size, p_type, p_stride, p_pointer])
    end)
  end


  def jm_glCompressedTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glCompressedTexImage2D, [p_target, p_level, p_internalformat, p_width, p_height, p_border, p_imageSize, p_data])
    end)
  end


  def jm_glCompressedTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glCompressedTexSubImage2D, [p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_imageSize, p_data])
    end)
  end


  def jm_glCopyTexImage2D(this, p_target, p_level, p_internalformat, p_x, p_y, p_width, p_height, p_border) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glCopyTexImage2D, [p_target, p_level, p_internalformat, p_x, p_y, p_width, p_height, p_border])
    end)
  end


  def jm_glCopyTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_x, p_y, p_width, p_height) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glCopyTexSubImage2D, [p_target, p_level, p_xoffset, p_yoffset, p_x, p_y, p_width, p_height])
    end)
  end


  def jm_glCullFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glCullFace, [p_mode])
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDeleteTextures, [p_n, p_textures, p_offset])
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDeleteTextures, [p_n, p_textures])
    end)
  end


  def jm_glDepthFunc(this, p_func) when is_integer(p_func) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDepthFunc, [p_func])
    end)
  end


  def jm_glDepthMask(this, p_flag) when is_boolean(p_flag) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDepthMask, [p_flag])
    end)
  end


  def jm_glDepthRangef(this, p_zNear, p_zFar) when is_number(p_zNear) and is_number(p_zFar) do
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDepthRangef, [p_zNear, p_zFar])
    end)
  end


  def jm_glDisable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDisable, [p_cap])
    end)
  end


  def jm_glDisableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDisableClientState, [p_array])
    end)
  end


  def jm_glDrawArrays(this, p_mode, p_first, p_count) when is_integer(p_mode) and is_integer(p_first) and is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDrawArrays, [p_mode, p_first, p_count])
    end)
  end


  def jm_glDrawElements(this, p_mode, p_count, p_type, p_indices) when is_integer(p_mode) and is_integer(p_count) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glDrawElements, [p_mode, p_count, p_type, p_indices])
    end)
  end


  def jm_glEnable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glEnable, [p_cap])
    end)
  end


  def jm_glEnableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glEnableClientState, [p_array])
    end)
  end


  def jm_glFinish(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFinish, [])
    end)
  end


  def jm_glFlush(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFlush, [])
    end)
  end


  def jm_glFogf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFogf, [p_pname, p_param])
    end)
  end


  def jm_glFogfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFogfv, [p_pname, p_params, p_offset])
    end)
  end


  def jm_glFogfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFogfv, [p_pname, p_params])
    end)
  end


  def jm_glFrontFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFrontFace, [p_mode])
    end)
  end


  def jm_glFrustumf(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glFrustumf, [p_left, p_right, p_bottom, p_top, p_zNear, p_zFar])
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glGenTextures, [p_n, p_textures, p_offset])
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glGenTextures, [p_n, p_textures])
    end)
  end


  def jm_glGetError(this) do
    _ = this
    JR.call(JR.get(this, :gl10), :jm_glGetError, [])
  end


  def jm_glGetIntegerv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glGetIntegerv, [p_pname, p_params, p_offset])
    end)
  end


  def jm_glGetIntegerv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glGetIntegerv, [p_pname, p_params])
    end)
  end


  def jm_glGetString(this, p_name) when is_integer(p_name) do
    _ = this
    JR.call(JR.get(this, :gl10), :jm_glGetString, [p_name])
  end


  def jm_glHint(this, p_target, p_mode) when is_integer(p_target) and is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glHint, [p_target, p_mode])
    end)
  end


  def jm_glLightModelf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightModelf, [p_pname, p_param])
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightModelfv, [p_pname, p_params, p_offset])
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightModelfv, [p_pname, p_params])
    end)
  end


  def jm_glLightf(this, p_light, p_pname, p_param) when is_integer(p_light) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightf, [p_light, p_pname, p_param])
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightfv, [p_light, p_pname, p_params, p_offset])
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLightfv, [p_light, p_pname, p_params])
    end)
  end


  def jm_glLineWidth(this, p_width) when is_number(p_width) do
    p_width = JR.f32(p_width)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLineWidth, [p_width])
    end)
  end


  def jm_glLoadIdentity(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLoadIdentity, [])
    end)
  end


  def jm_glLoadMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLoadMatrixf, [p_m, p_offset])
    end)
  end


  def jm_glLoadMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLoadMatrixf, [p_m])
    end)
  end


  def jm_glLogicOp(this, p_opcode) when is_integer(p_opcode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glLogicOp, [p_opcode])
    end)
  end


  def jm_glMaterialf(this, p_face, p_pname, p_param) when is_integer(p_face) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMaterialf, [p_face, p_pname, p_param])
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMaterialfv, [p_face, p_pname, p_params, p_offset])
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMaterialfv, [p_face, p_pname, p_params])
    end)
  end


  def jm_glMatrixMode(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMatrixMode, [p_mode])
    end)
  end


  def jm_glMultMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMultMatrixf, [p_m, p_offset])
    end)
  end


  def jm_glMultMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMultMatrixf, [p_m])
    end)
  end


  def jm_glMultiTexCoord4f(this, p_target, p_s, p_t, p_r, p_q) when is_integer(p_target) and is_number(p_s) and is_number(p_t) and is_number(p_r) and is_number(p_q) do
    p_s = JR.f32(p_s)
    p_t = JR.f32(p_t)
    p_r = JR.f32(p_r)
    p_q = JR.f32(p_q)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glMultiTexCoord4f, [p_target, p_s, p_t, p_r, p_q])
    end)
  end


  def jm_glNormal3f(this, p_nx, p_ny, p_nz) when is_number(p_nx) and is_number(p_ny) and is_number(p_nz) do
    p_nx = JR.f32(p_nx)
    p_ny = JR.f32(p_ny)
    p_nz = JR.f32(p_nz)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glNormal3f, [p_nx, p_ny, p_nz])
    end)
  end


  def jm_glNormalPointer(this, p_type, p_stride, p_pointer) when is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glNormalPointer, [p_type, p_stride, p_pointer])
    end)
  end


  def jm_glOrthof(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glOrthof, [p_left, p_right, p_bottom, p_top, p_zNear, p_zFar])
    end)
  end


  def jm_glPixelStorei(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPixelStorei, [p_pname, p_param])
    end)
  end


  def jm_glPointSize(this, p_size) when is_number(p_size) do
    p_size = JR.f32(p_size)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPointSize, [p_size])
    end)
  end


  def jm_glPolygonOffset(this, p_factor, p_units) when is_number(p_factor) and is_number(p_units) do
    p_factor = JR.f32(p_factor)
    p_units = JR.f32(p_units)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPolygonOffset, [p_factor, p_units])
    end)
  end


  def jm_glPopMatrix(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPopMatrix, [])
    end)
  end


  def jm_glPushMatrix(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPushMatrix, [])
    end)
  end


  def jm_glReadPixels(this, p_x, p_y, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glReadPixels, [p_x, p_y, p_width, p_height, p_format, p_type, p_pixels])
    end)
  end


  def jm_glRotatef(this, p_angle, p_x, p_y, p_z) when is_number(p_angle) and is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_angle = JR.f32(p_angle)
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glRotatef, [p_angle, p_x, p_y, p_z])
    end)
  end


  def jm_glRotatex(this, p_angle, p_x, p_y, p_z) when is_integer(p_angle) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glRotatef, [p_angle, p_x, p_y, p_z])
    end)
  end


  def jm_glSampleCoverage(this, p_value, p_invert) when is_number(p_value) and is_boolean(p_invert) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glSampleCoverage, [p_value, p_invert])
    end)
  end


  def jm_glScalef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glScalef, [p_x, p_y, p_z])
    end)
  end


  def jm_glScalex(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glScalef, [p_x, p_y, p_z])
    end)
  end


  def jm_glScissor(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glScissor, [p_x, p_y, p_width, p_height])
    end)
  end


  def jm_glShadeModel(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glShadeModel, [p_mode])
    end)
  end


  def jm_glStencilFunc(this, p_func, p_ref, p_mask) when is_integer(p_func) and is_integer(p_ref) and is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glStencilFunc, [p_func, p_ref, p_mask])
    end)
  end


  def jm_glStencilMask(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glStencilMask, [p_mask])
    end)
  end


  def jm_glStencilOp(this, p_fail, p_zfail, p_zpass) when is_integer(p_fail) and is_integer(p_zfail) and is_integer(p_zpass) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glStencilOp, [p_fail, p_zfail, p_zpass])
    end)
  end


  def jm_glTexCoordPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexCoordPointer, [p_size, p_type, p_stride, p_pointer])
    end)
  end


  def jm_glTexEnvf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexEnvf, [p_target, p_pname, p_param])
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexEnvfv, [p_target, p_pname, p_params, p_offset])
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexEnvfv, [p_target, p_pname, p_params])
    end)
  end


  def jm_glTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexImage2D, [p_target, p_level, p_internalformat, p_width, p_height, p_border, p_format, p_type, p_pixels])
    end)
  end


  def jm_glTexParameterf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexParameterf, [p_target, p_pname, p_param])
    end)
  end


  def jm_glTexParameteri(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexParameteri, [p_target, p_pname, p_param])
    end)
  end


  def jm_glTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTexSubImage2D, [p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_type, p_pixels])
    end)
  end


  def jm_glTranslatef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glTranslatef, [p_x, p_y, p_z])
    end)
  end


  def jm_glVertexPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glVertexPointer, [p_size, p_type, p_stride, p_pointer])
    end)
  end


  def jm_glViewport(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glViewport, [p_x, p_y, p_width, p_height])
    end)
  end


  def jm_glBegin(this, p_i) when is_integer(p_i) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glBegin, [p_i])
    end)
  end


  def jm_glEnd(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glEnd, [])
    end)
  end


  def jm_glVertex3f(this, p_f, p_f2, p_f3) when is_number(p_f) and is_number(p_f2) and is_number(p_f3) do
    p_f = JR.f32(p_f)
    p_f2 = JR.f32(p_f2)
    p_f3 = JR.f32(p_f3)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glVertex3f, [p_f, p_f2, p_f3])
    end)
  end


  def jm_glPolygonMode(this, p_i, p_i1) when is_integer(p_i) and is_integer(p_i1) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gl10), :jm_glPolygonMode, [p_i, p_i1])
    end)
  end
end


