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
# package org.allbinary.image.opengles

defmodule OpenGLESGL10Image do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OpenGLESImage
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :textureVertexFloatBuffer, nil)
    JR.put(this, :realOpenGLESImageDraw, nil)
    JR.put(this, :openGLESImageDraw, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :textureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.rput(this, :realOpenGLESImageDraw, OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.jnew(this))
        JR.rput(this, :openGLESImageDraw, OpenGLESImageDraw.jm_getInstance())
    nil
  end


  def jnew(p_image, p_bitmapFactory, p_textureFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_bitmapFactory, p_textureFactory)
    this
  end

  def jinit(this, p_image, p_bitmapFactory, p_textureFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        OpenGLESImage.jinit(this, p_image, p_bitmapFactory, p_textureFactory)
        OpenGLESGL10Image.jinitfields(this)
        JR.call(this, :jm_initVertices, [])
    end)
  end


  def jm_initVertices(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [0.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [1.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [1.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [1.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [0.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [0.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [1.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [0.0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_rewind, [])
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gl10 = p_gl
        if JR.scall(OpenGLESImage, :jm_initTexture, [this, l_gl10]) do
            JR.call(JR.get(this, :textureFactory), :jm_load, [l_gl10, GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, true])
            JR.call(l_gl10, :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
            JR.rput(this, :openGLESImageDraw, JR.get(this, :realOpenGLESImageDraw))
            JR.call(OpenGLLogUtil.jm_getInstance(), :jm_logError, [l_gl10, this])
        end
    end)
  end


  def jm_drawRegion(this, p_gl, p_viewHeight, p_x_src, p_y_src, p_width, p_height, p_x, p_y, p_z) when is_integer(p_viewHeight) and is_number(p_x_src) and is_number(p_y_src) and is_number(p_width) and is_number(p_height) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    p_x_src = JR.f32(p_x_src)
    p_y_src = JR.f32(p_y_src)
    p_width = JR.f32(p_width)
    p_height = JR.f32(p_height)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :openGLESImageDraw), :jm_drawRegion, [p_gl, p_viewHeight, p_x_src, p_y_src, p_width, p_height, p_x, p_y, p_z])
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(OpenGLESImage, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :openGLESImageDraw), :jm_draw, [p_gl, p_x, p_y, p_z])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImage, :jm_draw, [this, a1, a2, a3, a4])
end


