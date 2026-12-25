#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.android.input.api1

defmodule VirtualKeyboardAPI1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: VirtualKeyboard
  def jinterfaces(), do: [VirtualKeyboardEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onVirtualKeyboardEvent), do: VirtualKeyboardEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_MIN_API(), do: JR.static_get(__MODULE__, :MIN_API, fn -> 1 end)
  def jstatic_set_MIN_API(value), do: JR.static_put(__MODULE__, :MIN_API, value)
def jstatic_MAX_API(), do: JR.static_get(__MODULE__, :MAX_API, fn -> 2 end)
  def jstatic_set_MAX_API(value), do: JR.static_put(__MODULE__, :MAX_API, value)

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


  def jnew(p_activity) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_activity)
    this
  end

  def jinit(this, p_activity) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      VirtualKeyboard.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_onVirtualKeyboardEvent(this, p_virtualKeyboardEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(VirtualKeyboard, :jm_onVirtualKeyboardEvent, [this, p_virtualKeyboardEvent])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(VirtualKeyboard, :jm_onEvent, [this, p_eventObject])
    end)
  end
end


