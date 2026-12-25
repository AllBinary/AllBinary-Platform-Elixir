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

#OpenGLESSWTJOGLImageJavaLibrary
defmodule OpenGLESImage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MidpImage
  def jinterfaces(), do: [OpenGLSurfaceChangedInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(:jm_initTexture), do: GL10
  def jparam_type(_), do: nil

def jstatic_NULL_OPENGL_IMAGE(), do: JR.static_get(__MODULE__, :NULL_OPENGL_IMAGE, fn -> nil end)
  def jstatic_set_NULL_OPENGL_IMAGE(value), do: JR.static_put(__MODULE__, :NULL_OPENGL_IMAGE, value)
def jstatic_texture2dList(), do: JR.static_get(__MODULE__, :texture2dList, fn -> nil end)
  def jstatic_set_texture2dList(value), do: JR.static_put(__MODULE__, :texture2dList, value)
def jstatic_TYPE(), do: 4
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_OPENGL_IMAGE, fn -> jstatic_set_NULL_OPENGL_IMAGE(OpenGLESImage.jnew(NullImage.jstatic_NULL_IMAGE(), PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY(), PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY())) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :texture2dList, fn -> jstatic_set_texture2dList(BasicArrayListD.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :textureFactory, nil)
    JR.put(this, :openGLBitmap, nil)
    JR.put(this, :imageProcessor, nil)
    JR.put(this, :openGLESImageTranslate, nil)
    JR.put(this, :openGLESImageProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.rput(this, :imageProcessor, OpenGLESImageProcessor.jm_getInstance())
        JR.rput(this, :openGLESImageTranslate, OpenGLESImageTranslate.jm_getInstance())
        JR.rput(this, :openGLESImageProperties, OpenGLESImageProperties.jnew())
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
        MidpImage.jinit(this, JR.call(p_image, :jm_getName, []), PostLoadImageProcessor.jstatic_NULL_POST_LOAD_IMAGE_PROCESSOR())
        OpenGLESImage.jinitfields(this)
        JR.rput(this, :openGLBitmap, JR.call(p_bitmapFactory, :jm_createBitmap, [p_image]))
        JR.rput(this, :textureFactory, p_textureFactory)
        JR.call(OpenGLImageCacheFactory.jm_getInstance(), :jm_init, [this])
        JR.rput(this, :platformImage, OpenGLESPostLoadPlatformImage.jm_getInstance())
    end)
  end


  def jm_getHeight(this) do
    _ = this
    JR.int32(((JR.call(JR.get(this, :openGLBitmap), :jm_getHeight, []) * JR.get(JR.get(this, :openGLESImageProperties), :scaleY2))))
  end


  def jm_getWidth(this) do
    _ = this
    JR.int32(((JR.call(JR.get(this, :openGLBitmap), :jm_getWidth, []) * JR.get(JR.get(this, :openGLESImageProperties), :scaleX2))))
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_initTexture(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(OpenGLESImage.jstatic_texture2dList(), :jm_contains, [this]) do
            JR.call(OpenGLESImage.jstatic_texture2dList(), :jm_add, [this])
            l_textures = JR.anew(1, 0, "I")
            JR.call(p_gl, :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
            if (JR.get(JR.get(this, :openGLESImageProperties), :textureID) != -1) do
                JR.aset(l_textures, 0, JR.get(JR.get(this, :openGLESImageProperties), :textureID))
                JR.call(p_gl, :jm_glDeleteTextures, [1, l_textures, 0])
            end
            JR.call(p_gl, :jm_glGenTextures, [1, l_textures, 0])
            JR.put(JR.get(this, :openGLESImageProperties), :textureID, JR.aget(l_textures, 0))
            JR.call(p_gl, :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
            JR.call(p_gl, :jm_glTexParameterf, [GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_MIN_FILTER(), GL10.jstatic_GL_NEAREST()])
            JR.call(p_gl, :jm_glTexParameterf, [GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_WRAP_S(), GL10.jstatic_GL_CLAMP_TO_EDGE()])
            JR.call(p_gl, :jm_glTexParameterf, [GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_WRAP_T(), GL10.jstatic_GL_CLAMP_TO_EDGE()])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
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
        nil
    end)
  end

  def jm_drawRegion(this, a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(MidpImage, :jm_drawRegion, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(MidpImage, :jm_draw, [this, a1, a2, a3, a4])


  def jm_getType(this) do
    _ = this
    OpenGLESImage.jstatic_TYPE()
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicsStrings = GraphicsStrings.jm_getInstance()
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(this, :jm_getName, [])]), :jm_append, [JR.scall(MidpImage, :jm_toString, [this])]), :jm_append, [JR.get(l_graphicsStrings, :OPACITY)]), :jm_appendfloat, [JR.get(JR.get(this, :openGLESImageProperties), :alphaf)]), :jm_toString, [])})
    end)
  end
end


