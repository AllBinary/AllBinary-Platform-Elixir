# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule AndroidAPI12KeyFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AndroidAPI9KeyFactory
  def jstatic_method?(:jm_getAPI12Instance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance12(), do: JR.static_get(__MODULE__, :instance12, fn -> nil end)
  def jstatic_set_instance12(value), do: JR.static_put(__MODULE__, :instance12, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance12, fn -> jstatic_set_instance12(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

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


  def jm_getAPI12Instance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (AndroidAPI12KeyFactory.jstatic_instance12() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            AndroidAPI12KeyFactory.jstatic_set_instance12(AndroidAPI12KeyFactory.jnew())
        end
        throw({:jreturn, AndroidAPI12KeyFactory.jstatic_instance12()})
    end)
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
      AndroidAPI9KeyFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :KEYCODE_BUTTON_1, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_1(), "BUTTON 1"))
        JR.rput(this, :KEYCODE_BUTTON_10, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_10(), "BUTTON 10"))
        JR.rput(this, :KEYCODE_BUTTON_11, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_11(), "BUTTON 11"))
        JR.rput(this, :KEYCODE_BUTTON_12, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_12(), "BUTTON 12"))
        JR.rput(this, :KEYCODE_BUTTON_13, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_13(), "BUTTON 13"))
        JR.rput(this, :KEYCODE_BUTTON_14, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_14(), "BUTTON 14"))
        JR.rput(this, :KEYCODE_BUTTON_15, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_15(), "BUTTON 15"))
        JR.rput(this, :KEYCODE_BUTTON_16, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_16(), "BUTTON 16"))
        JR.rput(this, :KEYCODE_BUTTON_2, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_2(), "BUTTON 2"))
        JR.rput(this, :KEYCODE_BUTTON_3, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_3(), "BUTTON 3"))
        JR.rput(this, :KEYCODE_BUTTON_4, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_4(), "BUTTON 4"))
        JR.rput(this, :KEYCODE_BUTTON_5, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_5(), "BUTTON 5"))
        JR.rput(this, :KEYCODE_BUTTON_6, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_6(), "BUTTON 6"))
        JR.rput(this, :KEYCODE_BUTTON_7, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_7(), "BUTTON 7"))
        JR.rput(this, :KEYCODE_BUTTON_8, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_8(), "BUTTON 8"))
        JR.rput(this, :KEYCODE_BUTTON_9, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_9(), "BUTTON 9"))
    end)
  end
end


