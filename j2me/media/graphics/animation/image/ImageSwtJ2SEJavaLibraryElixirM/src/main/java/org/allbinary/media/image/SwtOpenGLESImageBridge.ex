# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
defmodule SwtOpenGLESImageBridge do
  def jsuper(), do: JObject

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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


  def jm_addImage(p_util, p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :util, p_util)
      JR.lset(f, :image, p_image)
        throw({:jreturn, JR.call(JR.lget(f, :util), :jm_addImage, [JR.lget(f, :image)])})
    end)
  end


  def jm_isCustomScaling(p_util, p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :util, p_util)
      JR.lset(f, :image, p_image)
        throw({:jreturn, JR.call(JR.lget(f, :util), :jm_isCustomScaling, [JR.lget(f, :image)])})
    end)
  end


  def jm_getOpenGLESImage(p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_getBitmapImage(p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        throw({:jreturn, JR.call(JR.get(JR.lget(f, :image), :openGLBitmap), :jm_getImage, [])})
    end)
  end


  def jm_asImage(p_image) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end
end


