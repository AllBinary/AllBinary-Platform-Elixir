# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

defmodule ImageIOUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_read, 1), do: true
  def jstatic_method?(:jm_write, 3), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_read(p_file) do
    ImageIO.jm_read(AbFileNativeUtil.jm_get(p_file))
  end


  def jm_write(p_renderedImage, p_name, p_file) when (is_binary(p_name) or is_nil(p_name)) do
    ImageIO.jm_write(p_renderedImage, p_name, AbFileNativeUtil.jm_get(p_file))
  end
end


