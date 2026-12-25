# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package javax.microedition.lcdui

#PlatformNullImageJavaLibrary
defmodule PlatformImage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getImage), do: JObject
  def jparam_type(:jm_getData), do: MidpImage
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getImage(this, p_graphicsSurface2) do
    _ = this
    NullImage.jstatic_NULL_IMAGE()
  end


  def jm_getSurfaceWidth(this, p_graphicsSurface2, p_width) when is_integer(p_width) do
    _ = this
    p_width
  end


  def jm_getSurfaceHeight(this, p_graphicsSurface2, p_height) when is_integer(p_height) do
    _ = this
    p_height
  end


  def jm_getWidth(this, p_image, p_width) when is_integer(p_width) do
    _ = this
    p_width
  end


  def jm_getHeight(this, p_image, p_height) when is_integer(p_height) do
    _ = this
    p_height
  end


  def jm_getGraphics(this, p_graphicsSurface, p_width, p_height, p_image) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_drawImage(this, p_image, p_x, p_y, p_anchor, p_g2, p_g) when is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_drawRegion(this, p_image, p_x_src, p_y_src, p_width, p_height, p_transform, p_x_dst, p_y_dst, p_anchor, p_g) when is_integer(p_x_src) and is_integer(p_y_src) and is_integer(p_width) and is_integer(p_height) and is_integer(p_transform) and is_integer(p_x_dst) and is_integer(p_y_dst) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getRGB(this, p_argb, p_offset, p_scanlength, p_x, p_y, p_width, p_height, p_image) when is_integer(p_offset) and is_integer(p_scanlength) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setRGB(this, p_argb, p_offset, p_scanlength, p_x, p_y, p_width, p_height, p_image) when is_integer(p_offset) and is_integer(p_scanlength) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getData(this, p_image) do
    _ = this
    JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY)
  end
end


