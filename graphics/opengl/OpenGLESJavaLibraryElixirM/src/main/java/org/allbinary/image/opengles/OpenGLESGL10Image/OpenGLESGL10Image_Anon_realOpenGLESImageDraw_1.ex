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
      JR.lset(f, :jouter, p_jouter)
        OpenGLESImageDraw.jinit(this)
        OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.jinitfields(this)
        JR.put(this, :jouter, JR.lget(f, :jouter))
        JR.put(this, :glUtil, GLUtil.jm_getInstance())
        JR.put(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.put(this, :textureVertexFloatBuffer, JR.get(JR.lget(f, :jouter), :textureVertexFloatBuffer))
        JR.put(this, :regionTextureRectangleFloatArray, JR.anew(8, 0.0, "F"))
        JR.put(this, :regionTextureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.put(this, :regionRectangleFloatArray, JR.afrom([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]))
        JR.put(this, :regionRectangleVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 3)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.put(this, :openGLESImageProperties, JR.get(JR.lget(f, :jouter), :openGLESImageProperties))
    end)
  end


  def jm_drawRegion(this, p_gl, p_viewHeight, p_x_src, p_y_src, p_width, p_height, p_x, p_y, p_z) when is_integer(p_viewHeight) and is_number(p_x_src) and is_number(p_y_src) and is_number(p_width) and is_number(p_height) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :viewHeight, p_viewHeight)
      JR.lset(f, :x_src, p_x_src)
      JR.lset(f, :y_src, p_y_src)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        JR.lset(f, :imageWidth, JR.call(JR.get(this, :jouter), :jm_getWidth, []))
        JR.lset(f, :imageHeight, JR.call(JR.get(this, :jouter), :jm_getHeight, []))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, (JR.lget(f, :viewHeight) * 1.0))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, (JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - JR.lget(f, :height)))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, JR.lget(f, :width))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 4, JR.aget(JR.get(this, :regionRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 9, JR.aget(JR.get(this, :regionRectangleFloatArray), 3))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 10, JR.aget(JR.get(this, :regionRectangleFloatArray), 7))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 0, (JR.lget(f, :x_src) / (JR.lget(f, :imageWidth) * 1.0)))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 1, ((JR.add(JR.lget(f, :y_src), JR.lget(f, :height))) / (JR.lget(f, :imageHeight) * 1.0)))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 2, ((JR.add(JR.lget(f, :x_src), JR.lget(f, :width))) / (JR.lget(f, :imageWidth) * 1.0)))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 3, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 1))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 4, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 0))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 5, (JR.lget(f, :y_src) / (JR.lget(f, :imageHeight) * 1.0)))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 6, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 2))
        JR.aset(JR.get(this, :regionTextureRectangleFloatArray), 7, JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 5))
        JR.lset(f, :u_center, ((JR.add(JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 0), JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 2))) / 2.0))
        JR.lset(f, :v_center, ((JR.add(JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 5), JR.aget(JR.get(this, :regionTextureRectangleFloatArray), 1))) / 2.0))
        JR.call(JR.get(this, :glUtil), :jm_rotateUVs, [JR.get(this, :regionTextureRectangleFloatArray), (-JR.get(JR.get(this, :openGLESImageProperties), :angle) * 1.0), JR.lget(f, :u_center), JR.lget(f, :v_center)])
        JR.call(JR.lget(f, :gl), :jm_glPushMatrix, [])
        JR.lset(f, :imageProcessor, JR.get(JR.get(this, :jouter), :imageProcessor))
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate, [JR.lget(f, :gl), JR.get(this, :jouter), (JR.lget(f, :x) * 1.0), (-JR.lget(f, :y) * 1.0)])
        JR.call(JR.lget(f, :imageProcessor), :jm_scale, [JR.lget(f, :gl), JR.get(JR.get(this, :openGLESImageProperties), :scaleX), JR.get(JR.get(this, :openGLESImageProperties), :scaleY)])
        JR.call(JR.lget(f, :imageProcessor), :jm_colorMask, [JR.lget(f, :gl), JR.get(JR.get(this, :openGLESImageProperties), :redf), JR.get(JR.get(this, :openGLESImageProperties), :greenf), JR.get(JR.get(this, :openGLESImageProperties), :bluef), JR.get(JR.get(this, :openGLESImageProperties), :alphaf)])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate2, [JR.lget(f, :gl), JR.get(this, :jouter)])
        JR.call(JR.get(this, :regionRectangleVertexFloatBuffer), :jm_put, [JR.get(this, :regionRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(JR.lget(f, :gl), :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(JR.lget(f, :gl), :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(JR.lget(f, :gl), :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(JR.lget(f, :gl), :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :regionTextureVertexFloatBuffer), :jm_put, [JR.get(this, :regionTextureRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionTextureVertexFloatBuffer), 0])
        JR.call(JR.lget(f, :gl), :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionTextureVertexFloatBuffer)])
        JR.call(JR.lget(f, :gl), :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(JR.lget(f, :gl), :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(JR.lget(f, :gl), :jm_glPopMatrix, [])
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(OpenGLESImageDraw, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        JR.lset(f, :width, JR.call(JR.get(this, :jouter), :jm_getWidth, []))
        JR.lset(f, :height, JR.call(JR.get(this, :jouter), :jm_getHeight, []))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 7, (JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHeight, []) * 1.0))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 1, (JR.aget(JR.get(this, :regionRectangleFloatArray), 7) - (JR.lget(f, :height) * 1.0)))
        JR.aset(JR.get(this, :regionRectangleFloatArray), 3, (JR.lget(f, :width) * 1.0))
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
        JR.call(JR.lget(f, :gl), :jm_glPushMatrix, [])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate, [JR.lget(f, :gl), JR.get(this, :jouter), (JR.lget(f, :x) * 1.0), (-JR.lget(f, :y) * 1.0)])
        JR.lset(f, :imageProcessor, JR.get(JR.get(this, :jouter), :imageProcessor))
        JR.call(JR.lget(f, :imageProcessor), :jm_scale, [JR.lget(f, :gl), JR.get(JR.get(this, :openGLESImageProperties), :scaleX), JR.get(JR.get(this, :openGLESImageProperties), :scaleY)])
        JR.call(JR.lget(f, :imageProcessor), :jm_colorMask, [JR.lget(f, :gl), JR.get(JR.get(this, :openGLESImageProperties), :redf), JR.get(JR.get(this, :openGLESImageProperties), :greenf), JR.get(JR.get(this, :openGLESImageProperties), :bluef), JR.get(JR.get(this, :openGLESImageProperties), :alphaf)])
        JR.call(JR.get(JR.get(this, :jouter), :openGLESImageTranslate), :jm_translate2, [JR.lget(f, :gl), JR.get(this, :jouter)])
        JR.call(JR.get(this, :regionRectangleVertexFloatBuffer), :jm_put, [JR.get(this, :regionRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :regionRectangleVertexFloatBuffer), 0])
        JR.call(JR.lget(f, :gl), :jm_glVertexPointer, [3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :regionRectangleVertexFloatBuffer)])
        JR.call(JR.lget(f, :gl), :jm_glEnableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(JR.lget(f, :gl), :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.call(JR.lget(f, :gl), :jm_glEnableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.get(this, :glUtil), :jm_rotateUVs, [JR.get(this, :regionTextureRectangleFloatArray), (-JR.get(JR.get(this, :openGLESImageProperties), :angle) * 1.0), 0.5, 0.5])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :textureVertexFloatBuffer), 0])
        JR.call(JR.get(this, :textureVertexFloatBuffer), :jm_put, [JR.get(this, :regionTextureRectangleFloatArray)])
        JR.call(JR.get(this, :glUtil), :jm_position, [JR.get(this, :textureVertexFloatBuffer), 0])
        JR.call(JR.lget(f, :gl), :jm_glTexCoordPointer, [2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, :textureVertexFloatBuffer)])
        JR.call(JR.lget(f, :gl), :jm_glDrawArrays, [GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4])
        JR.call(JR.lget(f, :gl), :jm_glDisableClientState, [GL10.jstatic_GL_VERTEX_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glDisableClientState, [GL10.jstatic_GL_TEXTURE_COORD_ARRAY()])
        JR.call(JR.lget(f, :gl), :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(JR.lget(f, :gl), :jm_glPopMatrix, [])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImageDraw, :jm_draw, [this, a1, a2, a3, a4])
end


