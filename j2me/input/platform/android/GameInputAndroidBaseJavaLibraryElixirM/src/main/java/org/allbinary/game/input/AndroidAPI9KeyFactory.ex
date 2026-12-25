# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule AndroidAPI9KeyFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AndroidKeyFactory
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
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


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (AndroidAPI9KeyFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            AndroidAPI9KeyFactory.jstatic_set_instance(AndroidAPI9KeyFactory.jnew())
        end
        throw({:jreturn, AndroidAPI9KeyFactory.jstatic_instance()})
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
      AndroidKeyFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :KEYCODE_BUTTON_L1, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_L1(), "BUTTON L1"))
        JR.rput(this, :KEYCODE_BUTTON_R1, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_R1(), "BUTTON R1"))
        JR.rput(this, :KEYCODE_BUTTON_THUMBR, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_THUMBR(), "BUTTON THUMBR"))
        JR.rput(this, :KEYCODE_BUTTON_THUMBL, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_THUMBL(), "BUTTON THUMBL"))
        JR.rput(this, :KEYCODE_BUTTON_START, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_START(), "BUTTON START"))
        JR.rput(this, :KEYCODE_BUTTON_MODE, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_MODE(), "BUTTON MODE"))
        JR.rput(this, :KEYCODE_BUTTON_B, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_B(), "BUTTON B"))
        JR.rput(this, :KEYCODE_BUTTON_A, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_A(), "BUTTON A"))
        JR.rput(this, :KEYCODE_BUTTON_X, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_X(), "BUTTON X"))
        JR.rput(this, :KEYCODE_BUTTON_Y, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_Y(), "BUTTON Y"))
        JR.rput(this, :KEYCODE_BUTTON_L2, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_L2(), "BUTTON L2"))
        JR.rput(this, :KEYCODE_BUTTON_R2, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_R2(), "BUTTON R2"))
        JR.rput(this, :KEYCODE_BUTTON_SELECT, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_SELECT(), "BUTTON SELECT"))
        JR.rput(this, :KEYCODE_BUTTON_C, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_C(), "BUTTON C"))
        JR.rput(this, :KEYCODE_BUTTON_Z, AndroidGameKey.jnew(KeyEvent.jstatic_KEYCODE_BUTTON_Z(), "BUTTON Z"))
    end)
  end
end


