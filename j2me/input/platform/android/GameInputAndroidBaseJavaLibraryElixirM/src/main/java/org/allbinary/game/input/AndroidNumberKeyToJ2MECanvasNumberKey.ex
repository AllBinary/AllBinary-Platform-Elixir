# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule AndroidNumberKeyToJ2MECanvasNumberKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getKey, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_androidtoJavaMicroEditionKeyMap(), do: JR.static_get(__MODULE__, :androidtoJavaMicroEditionKeyMap, fn -> nil end)
  def jstatic_set_androidtoJavaMicroEditionKeyMap(value), do: JR.static_put(__MODULE__, :androidtoJavaMicroEditionKeyMap, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :androidtoJavaMicroEditionKeyMap, fn -> jstatic_set_androidtoJavaMicroEditionKeyMap(JR.anew(17, 0, "I")) end)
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


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_0(), MidpCanvas.jstatic_KEY_NUM0())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_1(), MidpCanvas.jstatic_KEY_NUM1())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_2(), MidpCanvas.jstatic_KEY_NUM2())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_3(), MidpCanvas.jstatic_KEY_NUM3())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_4(), MidpCanvas.jstatic_KEY_NUM4())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_5(), MidpCanvas.jstatic_KEY_NUM5())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_6(), MidpCanvas.jstatic_KEY_NUM6())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_7(), MidpCanvas.jstatic_KEY_NUM7())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_8(), MidpCanvas.jstatic_KEY_NUM8())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_9(), MidpCanvas.jstatic_KEY_NUM9())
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getKey(p_key) when is_integer(p_key) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (p_key < JR.alength(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap())) do
            l_value = JR.aget(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), p_key)
            if (l_value != 0) do
                throw({:jreturn, l_value})
            end
        end
        throw({:jreturn, p_key})
    end)
  end
end


