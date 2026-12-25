# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.device

defmodule NullGL10 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GL10]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_glLoadMatrixf), do: FloatBuffer
  def jparam_type(:jm_glLoadMatrixx), do: IntBuffer
  def jparam_type(:jm_glMultMatrixf), do: FloatBuffer
  def jparam_type(:jm_glMultMatrixx), do: IntBuffer
  def jparam_type(_), do: nil

def jstatic_NULL_GL10(), do: JR.static_get(__MODULE__, :NULL_GL10, fn -> nil end)
  def jstatic_set_NULL_GL10(value), do: JR.static_put(__MODULE__, :NULL_GL10, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GL10, fn -> jstatic_set_NULL_GL10(NullGL10.jnew()) end)
    end)
    nil
  end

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


  def jm_glActiveTexture(this, p_texture) when is_integer(p_texture) do
    _ = this
    nil
  end


  def jm_glAlphaFunc(this, p_func, p_ref) when is_integer(p_func) and is_number(p_ref) do
    p_ref = JR.f32(p_ref)
    _ = this
    nil
  end


  def jm_glAlphaFuncx(this, p_func, p_ref) when is_integer(p_func) and is_integer(p_ref) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glBindTexture(this, p_target, p_texture) when is_integer(p_target) and is_integer(p_texture) do
    _ = this
    nil
  end


  def jm_glBlendFunc(this, p_sfactor, p_dfactor) when is_integer(p_sfactor) and is_integer(p_dfactor) do
    _ = this
    nil
  end


  def jm_glClear(this, p_mask) when is_integer(p_mask) do
    _ = this
    nil
  end


  def jm_glClearColor(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    _ = this
    nil
  end


  def jm_glClearColorx(this, p_red, p_green, p_blue, p_alpha) when is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glClearDepthf(this, p_depth) when is_number(p_depth) do
    p_depth = JR.f32(p_depth)
    _ = this
    nil
  end


  def jm_glClearDepthx(this, p_depth) when is_integer(p_depth) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glClearStencil(this, p_s) when is_integer(p_s) do
    _ = this
    nil
  end


  def jm_glClientActiveTexture(this, p_texture) when is_integer(p_texture) do
    _ = this
    nil
  end


  def jm_glColor4f(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    _ = this
    nil
  end


  def jm_glColor4x(this, p_red, p_green, p_blue, p_alpha) when is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glColorMask(this, p_red, p_green, p_blue, p_alpha) when is_boolean(p_red) and is_boolean(p_green) and is_boolean(p_blue) and is_boolean(p_alpha) do
    _ = this
    nil
  end


  def jm_glColorPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    _ = this
    nil
  end


  def jm_glCompressedTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_imageSize) do
    _ = this
    nil
  end


  def jm_glCompressedTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_imageSize) do
    _ = this
    nil
  end


  def jm_glCopyTexImage2D(this, p_target, p_level, p_internalformat, p_x, p_y, p_width, p_height, p_border) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) do
    _ = this
    nil
  end


  def jm_glCopyTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_x, p_y, p_width, p_height) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    nil
  end


  def jm_glCullFace(this, p_mode) when is_integer(p_mode) do
    _ = this
    nil
  end


  def jm_glDeleteTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glDeleteTextures(this, p_n, p_textures) when is_integer(p_n) do
    _ = this
    nil
  end


  def jm_glDepthFunc(this, p_func) when is_integer(p_func) do
    _ = this
    nil
  end


  def jm_glDepthMask(this, p_flag) when is_boolean(p_flag) do
    _ = this
    nil
  end


  def jm_glDepthRangef(this, p_zNear, p_zFar) when is_number(p_zNear) and is_number(p_zFar) do
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    _ = this
    nil
  end


  def jm_glDepthRangex(this, p_zNear, p_zFar) when is_integer(p_zNear) and is_integer(p_zFar) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glDisable(this, p_cap) when is_integer(p_cap) do
    _ = this
    nil
  end


  def jm_glDisableClientState(this, p_array) when is_integer(p_array) do
    _ = this
    nil
  end


  def jm_glDrawArrays(this, p_mode, p_first, p_count) when is_integer(p_mode) and is_integer(p_first) and is_integer(p_count) do
    _ = this
    nil
  end


  def jm_glDrawElements(this, p_mode, p_count, p_type, p_indices) when is_integer(p_mode) and is_integer(p_count) and is_integer(p_type) do
    _ = this
    nil
  end


  def jm_glEnable(this, p_cap) when is_integer(p_cap) do
    _ = this
    nil
  end


  def jm_glEnableClientState(this, p_array) when is_integer(p_array) do
    _ = this
    nil
  end


  def jm_glFinish(this) do
    _ = this
    nil
  end


  def jm_glFlush(this) do
    _ = this
    nil
  end


  def jm_glFogf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glFogfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glFogfv(this, p_pname, p_params) when is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glFogx(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glFogxv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glFogxv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glFrontFace(this, p_mode) when is_integer(p_mode) do
    _ = this
    nil
  end


  def jm_glFrustumf(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    _ = this
    nil
  end


  def jm_glFrustumx(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_integer(p_left) and is_integer(p_right) and is_integer(p_bottom) and is_integer(p_top) and is_integer(p_zNear) and is_integer(p_zFar) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glGenTextures(this, p_n, p_textures) when is_integer(p_n) do
    _ = this
    nil
  end


  def jm_glGetError(this) do
    _ = this
    0
  end


  def jm_glGetIntegerv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glGetIntegerv(this, p_pname, p_params) when is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glGetString(this, p_name) when is_integer(p_name) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_glHint(this, p_target, p_mode) when is_integer(p_target) and is_integer(p_mode) do
    _ = this
    nil
  end


  def jm_glLightModelf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glLightModelfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glLightModelfv(this, p_pname, p_params) when is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glLightModelx(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLightModelxv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLightModelxv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLightf(this, p_light, p_pname, p_param) when is_integer(p_light) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glLightfv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glLightfv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glLightx(this, p_light, p_pname, p_param) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLightxv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLightxv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLineWidth(this, p_width) when is_number(p_width) do
    p_width = JR.f32(p_width)
    _ = this
    nil
  end


  def jm_glLineWidthx(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLoadIdentity(this) do
    _ = this
    nil
  end


  def jm_glLoadMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glLoadMatrixf(this, p_m) do
    _ = this
    nil
  end


  def jm_glLoadMatrixx(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLoadMatrixx(this, p_m) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glLogicOp(this, p_opcode) when is_integer(p_opcode) do
    _ = this
    nil
  end


  def jm_glMaterialf(this, p_face, p_pname, p_param) when is_integer(p_face) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glMaterialx(this, p_face, p_pname, p_param) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glMaterialxv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glMaterialxv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glMatrixMode(this, p_mode) when is_integer(p_mode) do
    _ = this
    nil
  end


  def jm_glMultMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glMultMatrixf(this, p_m) do
    _ = this
    nil
  end


  def jm_glMultMatrixx(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glMultMatrixx(this, p_m) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glMultiTexCoord4f(this, p_target, p_s, p_t, p_r, p_q) when is_integer(p_target) and is_number(p_s) and is_number(p_t) and is_number(p_r) and is_number(p_q) do
    p_s = JR.f32(p_s)
    p_t = JR.f32(p_t)
    p_r = JR.f32(p_r)
    p_q = JR.f32(p_q)
    _ = this
    nil
  end


  def jm_glMultiTexCoord4x(this, p_target, p_s, p_t, p_r, p_q) when is_integer(p_target) and is_integer(p_s) and is_integer(p_t) and is_integer(p_r) and is_integer(p_q) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glNormal3f(this, p_nx, p_ny, p_nz) when is_number(p_nx) and is_number(p_ny) and is_number(p_nz) do
    p_nx = JR.f32(p_nx)
    p_ny = JR.f32(p_ny)
    p_nz = JR.f32(p_nz)
    _ = this
    nil
  end


  def jm_glNormal3x(this, p_nx, p_ny, p_nz) when is_integer(p_nx) and is_integer(p_ny) and is_integer(p_nz) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glNormalPointer(this, p_type, p_stride, p_pointer) when is_integer(p_type) and is_integer(p_stride) do
    _ = this
    nil
  end


  def jm_glOrthof(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    _ = this
    nil
  end


  def jm_glOrthox(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_integer(p_left) and is_integer(p_right) and is_integer(p_bottom) and is_integer(p_top) and is_integer(p_zNear) and is_integer(p_zFar) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glPixelStorei(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    _ = this
    nil
  end


  def jm_glPointSize(this, p_size) when is_number(p_size) do
    p_size = JR.f32(p_size)
    _ = this
    nil
  end


  def jm_glPointSizex(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glPolygonOffset(this, p_factor, p_units) when is_number(p_factor) and is_number(p_units) do
    p_factor = JR.f32(p_factor)
    p_units = JR.f32(p_units)
    _ = this
    nil
  end


  def jm_glPolygonOffsetx(this, p_factor, p_units) when is_integer(p_factor) and is_integer(p_units) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glPopMatrix(this) do
    _ = this
    nil
  end


  def jm_glPushMatrix(this) do
    _ = this
    nil
  end


  def jm_glReadPixels(this, p_x, p_y, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    _ = this
    nil
  end


  def jm_glRotatef(this, p_angle, p_x, p_y, p_z) when is_number(p_angle) and is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_angle = JR.f32(p_angle)
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    _ = this
    nil
  end


  def jm_glRotatex(this, p_angle, p_x, p_y, p_z) when is_integer(p_angle) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    _ = this
    nil
  end


  def jm_glSampleCoverage(this, p_value, p_invert) when is_number(p_value) and is_boolean(p_invert) do
    p_value = JR.f32(p_value)
    _ = this
    nil
  end


  def jm_glSampleCoveragex(this, p_value, p_invert) when is_integer(p_value) and is_boolean(p_invert) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glScalef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    _ = this
    nil
  end


  def jm_glScalex(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    _ = this
    nil
  end


  def jm_glScissor(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    nil
  end


  def jm_glShadeModel(this, p_mode) when is_integer(p_mode) do
    _ = this
    nil
  end


  def jm_glStencilFunc(this, p_func, p_ref, p_mask) when is_integer(p_func) and is_integer(p_ref) and is_integer(p_mask) do
    _ = this
    nil
  end


  def jm_glStencilMask(this, p_mask) when is_integer(p_mask) do
    _ = this
    nil
  end


  def jm_glStencilOp(this, p_fail, p_zfail, p_zpass) when is_integer(p_fail) and is_integer(p_zfail) and is_integer(p_zpass) do
    _ = this
    nil
  end


  def jm_glTexCoordPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    _ = this
    nil
  end


  def jm_glTexEnvf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    _ = this
    nil
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    _ = this
    nil
  end


  def jm_glTexEnvx(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glTexEnvxv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glTexEnvxv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_format) and is_integer(p_type) do
    _ = this
    nil
  end


  def jm_glTexParameterf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    _ = this
    nil
  end


  def jm_glTexParameterx(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    _ = this
    nil
  end


  def jm_glTranslatef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    _ = this
    nil
  end


  def jm_glTranslatex(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glVertexPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    _ = this
    nil
  end


  def jm_glViewport(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    nil
  end
end


