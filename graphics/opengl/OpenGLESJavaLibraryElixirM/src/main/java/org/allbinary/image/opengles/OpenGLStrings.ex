# Generated Code Do Not Modify
# package org.allbinary.image.opengles

defmodule OpenGLStrings do
  def jsuper(), do: JObject
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLStrings.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :GL_ERROR_LABEL, nil)
    JR.put(this, :SET, nil)
        JR.put(this, :GL_ERROR_LABEL, "GLError: ")
        JR.put(this, :SET, "set(GL10)")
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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OpenGLStrings.jstatic_instance()})
    end)
  end
end


