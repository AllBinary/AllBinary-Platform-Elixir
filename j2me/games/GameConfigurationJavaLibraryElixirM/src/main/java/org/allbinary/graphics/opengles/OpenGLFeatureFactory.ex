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
# package org.allbinary.graphics.opengles

defmodule OpenGLFeatureFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLFeatureFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :OPENGL_OPTIONS, nil)
    JR.put(this, :OPENGL, nil)
    JR.put(this, :OPENGL_SURFACE_VIEW, nil)
    JR.put(this, :OPENGL_2D, nil)
    JR.put(this, :OPENGL_3D, nil)
    JR.put(this, :OPENGL_2D_AND_3D, nil)
    JR.put(this, :OPENGL_AUTO_SELECT, nil)
    JR.put(this, :OPENGL_MINIMUM, nil)
    JR.put(this, :OPENGL_AS_GAME_THREAD, nil)
    JR.put(this, :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS, nil)
    JR.put(this, :IMAGE_COLOR_DEPTH_4444, nil)
    JR.put(this, :IMAGE_COLOR_DEPTH_8888, nil)
    JR.put(this, :IMAGE_COLOR_DEPTH_565, nil)
    JR.put(this, :OPENGL_COLOR_DEPTH_4444, nil)
    JR.put(this, :OPENGL_COLOR_DEPTH_8888, nil)
    JR.put(this, :OPENGL_COLOR_DEPTH_565, nil)
    JR.put(this, :OPENGL_DRAW_TEXTURE, nil)
    JR.put(this, :OPENGL_VERTEX_BUFFER_OBJECT, nil)
    JR.put(this, :OPENGL_SIMPLE_OBJECT3D_PROCESSOR, nil)
    JR.put(this, :OPENGL_COMPLEX_OBJECT3D_PROCESSOR, nil)
    JR.put(this, :OPENGL_SIMPLE_TEXTURE_PROCESSOR, nil)
    JR.put(this, :OPENGL_COMPLEX_TEXTURE_PROCESSOR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :OPENGL_OPTIONS, OpenGLFeature.jnew("OpenGL Options"))
        JR.rput(this, :OPENGL, OpenGLFeature.jnew("OpenGL"))
        JR.rput(this, :OPENGL_SURFACE_VIEW, OpenGLFeature.jnew("GLSurfaceView"))
        JR.rput(this, :OPENGL_2D, OpenGLFeature.jnew("OpenGL 2D"))
        JR.rput(this, :OPENGL_3D, OpenGLFeature.jnew("OpenGL 3D"))
        JR.rput(this, :OPENGL_2D_AND_3D, OpenGLFeature.jnew("OpenGL 2D/3D"))
        JR.rput(this, :OPENGL_AUTO_SELECT, OpenGLFeature.jnew("Auto Select"))
        JR.rput(this, :OPENGL_MINIMUM, OpenGLFeature.jnew("Minimum"))
        JR.rput(this, :OPENGL_AS_GAME_THREAD, OpenGLFeature.jnew("As game thread"))
        JR.rput(this, :OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS, OpenGLFeature.jnew("As different threads"))
        JR.rput(this, :IMAGE_COLOR_DEPTH_4444, OpenGLFeature.jnew("4444"))
        JR.rput(this, :IMAGE_COLOR_DEPTH_8888, OpenGLFeature.jnew("8888"))
        JR.rput(this, :IMAGE_COLOR_DEPTH_565, OpenGLFeature.jnew("565"))
        JR.rput(this, :OPENGL_COLOR_DEPTH_4444, OpenGLFeature.jnew("4444"))
        JR.rput(this, :OPENGL_COLOR_DEPTH_8888, OpenGLFeature.jnew("8888"))
        JR.rput(this, :OPENGL_COLOR_DEPTH_565, OpenGLFeature.jnew("565"))
        JR.rput(this, :OPENGL_DRAW_TEXTURE, OpenGLFeature.jnew("GL_OES_draw_texture"))
        JR.rput(this, :OPENGL_VERTEX_BUFFER_OBJECT, OpenGLFeature.jnew("vertex_buffer_object"))
        JR.rput(this, :OPENGL_SIMPLE_OBJECT3D_PROCESSOR, OpenGLFeature.jnew("Simple Object3d Processor"))
        JR.rput(this, :OPENGL_COMPLEX_OBJECT3D_PROCESSOR, OpenGLFeature.jnew("Complex Object3d Processor"))
        JR.rput(this, :OPENGL_SIMPLE_TEXTURE_PROCESSOR, OpenGLFeature.jnew("Simple Texture Processor"))
        JR.rput(this, :OPENGL_COMPLEX_TEXTURE_PROCESSOR, OpenGLFeature.jnew("Complex Texture Processor"))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLFeatureFactory.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


