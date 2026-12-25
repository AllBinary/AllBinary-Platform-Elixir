# Generated Code Do Not Modify
# package org.allbinary.graphics.form

defmodule ScreenInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ScreenInfo.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SMALL_WIDTH, 0)
    JR.put(this, :SMALL_HEIGHT, 0)
    JR.put(this, :MEDIUM_WIDTH, 0)
    JR.put(this, :MEDIUM_HEIGHT, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :SMALL_WIDTH, 320)
        JR.put(this, :SMALL_HEIGHT, 240)
        JR.put(this, :MEDIUM_WIDTH, 800)
        JR.put(this, :MEDIUM_HEIGHT, 600)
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
    JR.class_init(__MODULE__)
    ScreenInfo.jstatic_instance()
  end
end


