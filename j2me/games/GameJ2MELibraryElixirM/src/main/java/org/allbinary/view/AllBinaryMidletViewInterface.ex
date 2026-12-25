# Generated Code Do Not Modify
# package org.allbinary.view

defmodule AllBinaryMidletViewInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MidletCompositeInterface, EmulatorViewInterface, DemoGameMidletEventListener, GameInitializedListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_onResume(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onResume")})
    end)
  end


  def jm_onPause(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onPause")})
    end)
  end


  def jm_onDestroy(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onDestroy")})
    end)
  end
end


