# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
defmodule SwtOpenGLESImageBridge do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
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
    JR.call(p_util, :jm_addImage, [p_image])
  end


  def jm_isCustomScaling(p_util, p_image) do
    JR.call(p_util, :jm_isCustomScaling, [p_image])
  end


  def jm_getOpenGLESImage(p_image) do
    p_image
  end


  def jm_getBitmapImage(p_image) do
    JR.call(JR.get(p_image, :openGLBitmap), :jm_getImage, [])
  end


  def jm_asImage(p_image) do
    p_image
  end
end


