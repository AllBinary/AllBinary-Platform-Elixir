# Generated Code Do Not Modify
# package org.allbinary.view

defmodule EmulatorViewInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMidlet), do: MIDlet
  def jparam_type(:jm_onEmulatorInitComplete), do: JObject
  def jparam_type(:jm_onSetDisplayable), do: Displayable
  def jparam_type(_), do: nil



  def jm_setMidlet(this, p_midlet) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMidlet")})
    end)
  end


  def jm_onEmulatorInitComplete(this, p_midletActivity) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onEmulatorInitComplete")})
    end)
  end


  def jm_onSetDisplayable(this, p_displayable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onSetDisplayable")})
    end)
  end
end


