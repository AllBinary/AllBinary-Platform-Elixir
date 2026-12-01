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

#Many devices don't support this even though it is supposed to
defmodule OpenGLESGL11ExtImage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: OpenGLESImage
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :a, 0)
    JR.put(this, :rectangle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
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
        OpenGLESGL11ExtImage.jinitfields(this)
        JR.call(this, :jm_onDisplayChangeEvent, [JR.get(DisplayInfoSingleton.jm_getInstance(), :displayChangeEvent)])
        JR.put(this, :rectangle, JR.afrom([0, JR.call(this, :jm_getHeight, []), JR.call(this, :jm_getWidth, []), -JR.call(this, :jm_getHeight, [])]))
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :displayChangeEvent, p_displayChangeEvent)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onResize"])
            JR.put(this, :a, (JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_getLastHeight, []) - JR.call(this, :jm_getHeight, [])))
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onResize", JR.lget(f, :e)])
        end
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.call(this, :jm_onDisplayChangeEvent, [JR.get(DisplayInfoSingleton.jm_getInstance(), :displayChangeEvent)])
        JR.lset(f, :gl11, JR.lget(f, :gl))
        if JR.scall(OpenGLESImage, :jm_initTexture, [this, JR.lget(f, :gl11)]) do
            JR.call(JR.get(this, :textureFactory), :jm_load, [JR.lget(f, :gl11), GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, true])
            JR.call(JR.lget(f, :gl11), :jm_glTexParameteriv, [GL10.jstatic_GL_TEXTURE_2D(), GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES(), JR.get(this, :rectangle), 0])
            JR.call(JR.lget(f, :gl11), :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
            JR.call(OpenGLLogUtil.jm_getInstance(), :jm_logError, [JR.lget(f, :gl11), this])
        end
    end)
  end


  def jm_draw(this, p_gl, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        JR.call(JR.lget(f, :gl), :jm_glEnable, [GL10.jstatic_GL_TEXTURE_2D()])
        JR.call(JR.lget(f, :gl), :jm_glBindTexture, [GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, :openGLESImageProperties), :textureID)])
        JR.lset(f, :gl11Ext, JR.lget(f, :gl))
        JR.call(JR.lget(f, :gl11Ext), :jm_glDrawTexfOES, [(JR.lget(f, :x) * 1.0), ((JR.int32(JR.get(this, :a) - JR.lget(f, :y))) * 1.0), (JR.lget(f, :z) * 1.0), (JR.call(this, :jm_getWidth, []) * 1.0), (JR.call(this, :jm_getHeight, []) * 1.0)])
        JR.call(JR.lget(f, :gl), :jm_glDisable, [GL10.jstatic_GL_TEXTURE_2D()])
    end)
  end

  def jm_draw(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImage, :jm_draw, [this, a1, a2, a3, a4])
end


