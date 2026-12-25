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
# package org.allbinary.android.input.api3

defmodule VirtualKeyboardAPI3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: VirtualKeyboard
  def jinterfaces(), do: [VirtualKeyboardEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onVirtualKeyboardEvent), do: VirtualKeyboardEvent
  def jparam_type(_), do: nil

def jstatic_MAX_API(), do: JR.static_get(__MODULE__, :MAX_API, fn -> 0 end)
  def jstatic_set_MAX_API(value), do: JR.static_put(__MODULE__, :MAX_API, value)
def jstatic_MIN_API(), do: JR.static_get(__MODULE__, :MIN_API, fn -> 3 end)
  def jstatic_set_MIN_API(value), do: JR.static_put(__MODULE__, :MIN_API, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MAX_API, fn -> jstatic_set_MAX_API(J.Integer.jstatic_MAX_VALUE()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :virtualKeyboard, false)
    JR.put(this, :activity, nil)
    JR.put(this, :showVirtualKeyboardRunnable, nil)
    JR.put(this, :hideVirtualKeyboardRunnable, nil)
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
        VirtualKeyboardAPI3.jinitfields(this)
        JR.rput(this, :activity, p_activity)
        JR.rput(this, :showVirtualKeyboardRunnable, ShowVirtualKeyboardRunnable.jnew(JR.get(this, :activity)))
        JR.rput(this, :hideVirtualKeyboardRunnable, HideVirtualKeyboardRunnable.jnew(JR.get(this, :activity)))
        l_virtualKeyboardEventHandler = VirtualKeyboardEventHandler.jm_getInstance()
        JR.call(l_virtualKeyboardEventHandler, :jm_removeAllListeners, [])
        JR.call(l_virtualKeyboardEventHandler, :jm_addListenerInterface, [this])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onVirtualKeyboardEvent(this, p_virtualKeyboardEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isShow = JR.call(p_virtualKeyboardEvent, :jm_getSource, [])
        if JR.call(l_isShow, :jm_booleanValue, []) do
            __MODULE__.jm_showVirtualKeyboard(this)
        else
            __MODULE__.jm_hideVirtualKeyboard(this)
        end
    end)
  end


  def jm_forceHide(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_hideVirtualKeyboard(this)
    end)
  end


  def jm_hide(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :virtualKeyboard) do
            JR.call(this, :jm_forceHide, [])
        end
    end)
  end


  def jm_showVirtualKeyboard(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :activity), :jm_runOnUiThread, [JR.get(this, :showVirtualKeyboardRunnable)])
        JR.put(this, :virtualKeyboard, true)
    end)
  end


  def jm_hideVirtualKeyboard(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :activity), :jm_runOnUiThread, [JR.get(this, :hideVirtualKeyboardRunnable)])
        JR.put(this, :virtualKeyboard, false)
    end)
  end
end


