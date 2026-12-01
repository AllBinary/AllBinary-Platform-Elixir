# Generated Code Do Not Modify
# package org.allbinary.image.opengles

defmodule OpenGLSurfaceChangedInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil



  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      throw({:jexception, JR.exception("AbstractMethodError", "set")})
    end)
  end
end


