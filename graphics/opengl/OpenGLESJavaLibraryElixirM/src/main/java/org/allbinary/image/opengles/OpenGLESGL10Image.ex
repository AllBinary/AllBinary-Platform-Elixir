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
        JR.put(this, :textureVertexFloatBuffer, JR.call(JR.call(ByteBuffer.jm_allocateDirect(JR.int32(JR.int32(4 * 4) * 2)), :jm_order, [ByteOrder.jm_nativeOrder()]), :jm_asFloatBuffer, []))
        JR.put(this, :realOpenGLESImageDraw, OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.jnew(this))
        JR.put(this, :openGLESImageDraw, OpenGLESImageDraw.jm_getInstance())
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
      JR.lset(f, :image, p_image)
      JR.lset(f, :bitmapFactory, p_bitmapFactory)
      JR.lset(f, :textureFactory, p_textureFactory)
        OpenGLESImage.jinit(this, JR.lget(f, :image), JR.lget(f, :bitmapFactory), JR.lget(f, :textureFactory))
        OpenGLESGL10Image.jinitfields(this)
        JR.call(this, :jm_initVertices, [])
    end)
  end


  def jm_initVertices(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.lset(f, :gl10, JR.lget(f, :gl))
        if JR.scall(OpenGLESImage, :jm_initTexture, [this, JR.lget(f, :gl10)]) do
            JR.call(JR.get(this, :textureFactory), :jm_load, [JR.lget(f, :gl10), GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, true])
            JR.call(JR.lget(f, :gl10), :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
            JR.put(this, :openGLESImageDraw, JR.get(this, :realOpenGLESImageDraw))
            JR.call(OpenGLLogUtil.jm_getInstance(), :jm_logError, [JR.lget(f, :gl10), this])
        end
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
        JR.call(JR.get(this, :openGLESImageDraw), :jm_drawRegion, [JR.lget(f, :gl), JR.lget(f, :viewHeight), JR.lget(f, :x_src), JR.lget(f, :y_src), JR.lget(f, :width), JR.lget(f, :height), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :z)])
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(OpenGLESImage, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        JR.call(JR.get(this, :openGLESImageDraw), :jm_draw, [JR.lget(f, :gl), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :z)])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImage, :jm_draw, [this, a1, a2, a3, a4])
end


