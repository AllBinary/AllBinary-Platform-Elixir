# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

# No demo is active unless the game supplies one. 
defmodule BaseRenderQualitySource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RenderQualitySource]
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


  def jm_scene(this) do
    _ = this
    FrameQuality.jstatic_NONE()
  end


  def jm_targetMs(this) do
    _ = this
    33
  end
end


