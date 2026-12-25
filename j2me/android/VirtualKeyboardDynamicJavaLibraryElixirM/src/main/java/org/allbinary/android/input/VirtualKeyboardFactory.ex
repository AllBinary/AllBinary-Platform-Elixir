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
# package org.allbinary.android.input

defmodule VirtualKeyboardFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 1), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_virtualKeyboard(), do: JR.static_get(__MODULE__, :virtualKeyboard, fn -> nil end)
  def jstatic_set_virtualKeyboard(value), do: JR.static_put(__MODULE__, :virtualKeyboard, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :virtualKeyboard, fn -> jstatic_set_virtualKeyboard(VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(p_activity) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_SDK_VERSION = JR.call(AndroidInfoFactory.jm_getInstance(), :jm_getVersion, [])
        if (l_SDK_VERSION <= 2) do
            VirtualKeyboardFactory.jstatic_set_virtualKeyboard(VirtualKeyboardAPI1.jnew(p_activity))
        else
            VirtualKeyboardFactory.jstatic_set_virtualKeyboard(VirtualKeyboardAPI3.jnew(p_activity))
        end
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    VirtualKeyboardFactory.jstatic_virtualKeyboard()
  end
end


