# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
defmodule SwtOpenGLESImageBridge do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_addImage, 2), do: true
  def jstatic_method?(:jm_isCustomScaling, 2), do: true
  def jstatic_method?(:jm_getOpenGLESImage, 1), do: true
  def jstatic_method?(:jm_getBitmapImage, 1), do: true
  def jstatic_method?(:jm_asImage, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


