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

#This is not actually VBO impl
defmodule OpenGLESGL11VBOImage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OpenGLESImage
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :glUtil, nil)
    JR.put(this, :textureVertexFloatBuffer, nil)
    JR.put(this, :regionRectangleFloatArray, nil)
    JR.put(this, :regionRectangleVertexFloatBuffer, nil)
    JR.put(this, :regionTextureRectangleFloatArray, nil)
    JR.put(this, :regionTextureVertexFloatBuffer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :glUtil, GLUtil.jm_getInstance())
        JR.rput(this, :textureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.rput(this, :regionRectangleFloatArray, JR.afloats([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]))
        JR.rput(this, :regionRectangleVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 3)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.rput(this, :regionTextureRectangleFloatArray, JR.anew(8, 0.0, "F"))
        JR.rput(this, :regionTextureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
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
        OpenGLESGL11VBOImage.jinitfields(this)
        JR.call(this, :jm_initVertices, [])
        JR.call(JR.get(this, :regionRectangleVertexFloatBuffer), :jm_put, [FloatBuffer.jm_wrap(JR.get(this, :regionRectangleFloatArray))])
        JR.call(JR.get(this, :regionTextureVertexFloatBuffer), :jm_put, [FloatBuffer.jm_wrap(JR.get(this, :regionTextureRectangleFloatArray))])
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
        JR.aset(JR.get(this, :regionRectangleFloatArray), 0, JR.i2f(p_x))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, JR.f32(JR.i2f(JR.int32(p_viewHeight - p_y))))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, JR.f32((JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - p_height)))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, JR.f32((JR.i2f(p_x) + p_width)))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 4, JR.aget(JR.get(this, :regionRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 6, JR.i2f(p_x))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 9, JR.aget(JR.get(this, :regionRectangleFloatArray), 3))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 10, JR.aget(JR.get(this, :regionRectangleFloatArray), 7))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 0, JR.f32(JR.fdiv(p_x_src, JR.i2f(JR.call(this, :jm_getWidth, [])))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 1, JR.f32(JR.fdiv(((p_y_src + p_height)), JR.i2f(JR.call(this, :jm_getHeight, [])))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 2, JR.f32(JR.fdiv(((p_x_src + p_width)), JR.i2f(JR.call(this, :jm_getWidth, [])))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 3, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 4, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 0))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 5, JR.f32(JR.fdiv(p_y_src, JR.i2f(JR.call(this, :jm_getHeight, [])))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 6, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 2))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 7, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 5))
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionTextureVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionTextureVertexFloatBuffer)])
        JR.call(p_gl, :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(p_gl, :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(OpenGLESImage, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :regionRectangleFloatArray), 0, JR.i2f(p_x))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, JR.i2f((JR.int32(JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_getLastHeight, []) - p_y))))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, JR.f32((JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - JR.i2f(JR.call(this, :jm_getHeight, [])))))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, JR.i2f((JR.int32(p_x + JR.call(this, :jm_getWidth, [])))))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 4, JR.aget(JR.get(this, :regionRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 6, JR.i2f(p_x))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 9, JR.aget(JR.get(this, :regionRectangleFloatArray), 3))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 10, JR.aget(JR.get(this, :regionRectangleFloatArray), 7))
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :textureVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :textureVertexFloatBuffer)])
        JR.call(p_gl, :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(p_gl, :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImage, :jm_draw, [this, a1, a2, a3, a4])
end


