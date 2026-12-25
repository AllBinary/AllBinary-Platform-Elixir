# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android.activity

defmodule NullKeyInputViewComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [KeyInputViewCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setKeyInputView), do: View
  def jparam_type(:jm_runOnUiThread), do: J.Runnable
  def jparam_type(_), do: nil

def jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE(), do: JR.static_get(__MODULE__, :NULL_KEY_INPUT_VIEW_COMPOSITE, fn -> nil end)
  def jstatic_set_NULL_KEY_INPUT_VIEW_COMPOSITE(value), do: JR.static_put(__MODULE__, :NULL_KEY_INPUT_VIEW_COMPOSITE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_KEY_INPUT_VIEW_COMPOSITE, fn -> jstatic_set_NULL_KEY_INPUT_VIEW_COMPOSITE(NullKeyInputViewComposite.jnew()) end)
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


  def jm_setKeyInputView(this, p_keyInputView) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getRootView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_runOnUiThread(this, p_action) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


