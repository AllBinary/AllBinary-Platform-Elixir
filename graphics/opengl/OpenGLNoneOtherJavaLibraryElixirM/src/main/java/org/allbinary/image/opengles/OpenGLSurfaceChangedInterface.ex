# Generated Code Do Not Modify
# package org.allbinary.image.opengles

defmodule OpenGLSurfaceChangedInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil



  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "set")})
    end)
  end
end


