# Generated Code Do Not Modify
# package org.platform.graphics

defmodule OpenGLImageUtil do
  def jsuper(), do: OpenGLImageUtilBase
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLImageUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    OpenGLImageUtilBase.jinit(this)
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
        throw({:jreturn, OpenGLImageUtil.jstatic_instance()})
    end)
  end
end


