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
# package org.allbinary.image.opengles.OpenGLESGL10Image

defmodule OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OpenGLESImageDraw
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :glUtil, nil)
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :textureVertexFloatBuffer, nil)
    JR.put(this, :regionTextureRectangleFloatArray, nil)
    JR.put(this, :regionTextureVertexFloatBuffer, nil)
    JR.put(this, :regionRectangleFloatArray, nil)
    JR.put(this, :regionRectangleVertexFloatBuffer, nil)
    JR.put(this, :openGLESImageProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        OpenGLESImageDraw.jinit(this)
        OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :glUtil, GLUtil.jm_getInstance())
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :textureVertexFloatBuffer, JR.get(p_jouter, :textureVertexFloatBuffer))
        JR.rput(this, :regionTextureRectangleFloatArray, JR.anew(8, 0.0, "F"))
        JR.rput(this, :regionTextureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.rput(this, :regionRectangleFloatArray, JR.afrom([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]))
        JR.rput(this, :regionRectangleVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 3)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.rput(this, :openGLESImageProperties, JR.get(p_jouter, :openGLESImageProperties))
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
        l_imageWidth = JR.call(JR.get(this, :jouter), :jm_getWidth, [])
        l_imageHeight = JR.call(JR.get(this, :jouter), :jm_getHeight, [])
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, JR.i2f(p_viewHeight))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, JR.f32((JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - p_height)))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, p_width)
        JR.aset(JR.get(this, :regionRectangleFloatArray), 4, JR.aget(JR.get(this, :regionRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 9, JR.aget(JR.get(this, :regionRectangleFloatArray), 3))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 10, JR.aget(JR.get(this, :regionRectangleFloatArray), 7))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 0, JR.f32(JR.fdiv(p_x_src, JR.i2f(l_imageWidth))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 1, JR.f32(JR.fdiv(((p_y_src + p_height)), JR.i2f(l_imageHeight))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 2, JR.f32(JR.fdiv(((p_x_src + p_width)), JR.i2f(l_imageWidth))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 3, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 4, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 0))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 5, JR.f32(JR.fdiv(p_y_src, JR.i2f(l_imageHeight))))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 6, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 2))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 7, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 5))
        l_u_center = JR.f32((((JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 0) + JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 2))) / 2.0))
        l_v_center = JR.f32((((JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 5) + JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 1))) / 2.0))
        JR.call(JR.get(this, :glUtil), :jm_rotateUVs, [JR.get(this, :regionTextureRectangleFloatArray), JR.i2f(JR.int32(-JR.get(JR.get(this, :openGLESImageProperties), :angle))), l_u_center, l_v_center])
        JR.call(p_gl, :jm_glPushMatrix, [])
        l_imageProcessor = JR.get(JR.get(this, :jouter), :imageProcessor)
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate, [p_gl, JR.get(this, :jouter), JR.i2f(p_x), JR.i2f(JR.int32(-p_y))])
        JR.call(l_imageProcessor, :jm_scale, [p_gl, JR.get(JR.get(this, :openGLESImageProperties), :scaleX), JR.get(JR.get(this, :openGLESImageProperties), :scaleY)])
        JR.call(l_imageProcessor, :jm_colorMask, [p_gl, JR.get(JR.get(this, :openGLESImageProperties), :redf), JR.get(JR.get(this, :openGLESImageProperties), :greenf), JR.get(JR.get(this, :openGLESImageProperties), :bluef), JR.get(JR.get(this, :openGLESImageProperties), :alphaf)])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate2, [p_gl, JR.get(this, :jouter)])
        JR.call(JR.get(this, :regionRectangleVertexFloatBuffer), :jm_put, [JR.get(this, :regionRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :regionTextureVertexFloatBuffer), :jm_put, [JR.get(this, :regionTextureRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionTextureVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionTextureVertexFloatBuffer)])
        JR.call(p_gl, :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(p_gl, :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glPopMatrix, [])
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(OpenGLESImageDraw, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = JR.call(JR.get(this, :jouter), :jm_getWidth, [])
        l_height = JR.call(JR.get(this, :jouter), :jm_getHeight, [])
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, JR.i2f(JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHeight, [])))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, JR.f32((JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - JR.i2f(l_height))))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, JR.i2f(l_width))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 4, JR.aget(JR.get(this, :regionRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 9, JR.aget(JR.get(this, :regionRectangleFloatArray), 3))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 10, JR.aget(JR.get(this, :regionRectangleFloatArray), 7))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 0, 0.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 1, 1.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 2, 1.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 3, 1.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 4, 0.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 5, 0.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 6, 1.0)
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 7, 0.0)
        JR.call(p_gl, :jm_glPushMatrix, [])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate, [p_gl, JR.get(this, :jouter), JR.i2f(p_x), JR.i2f(JR.int32(-p_y))])
        l_imageProcessor = JR.get(JR.get(this, :jouter), :imageProcessor)
        JR.call(l_imageProcessor, :jm_scale, [p_gl, JR.get(JR.get(this, :openGLESImageProperties), :scaleX), JR.get(JR.get(this, :openGLESImageProperties), :scaleY)])
        JR.call(l_imageProcessor, :jm_colorMask, [p_gl, JR.get(JR.get(this, :openGLESImageProperties), :redf), JR.get(JR.get(this, :openGLESImageProperties), :greenf), JR.get(JR.get(this, :openGLESImageProperties), :bluef), JR.get(JR.get(this, :openGLESImageProperties), :alphaf)])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate2, [p_gl, JR.get(this, :jouter)])
        JR.call(JR.get(this, :regionRectangleVertexFloatBuffer), :jm_put, [JR.get(this, :regionRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(p_gl, :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :glUtil), :jm_rotateUVs, [JR.get(this, :regionTextureRectangleFloatArray), JR.i2f(JR.int32(-JR.get(JR.get(this, :openGLESImageProperties), :angle))), 0.5, 0.5])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :textureVertexFloatBuffer), 0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [JR.get(this, :regionTextureRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :textureVertexFloatBuffer), 0])
        JR.call(p_gl, :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :textureVertexFloatBuffer)])
        JR.call(p_gl, :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(p_gl, :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(p_gl, :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(p_gl, :jm_glPopMatrix, [])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImageDraw, :jm_draw, [this, a1, a2, a3, a4])
end


