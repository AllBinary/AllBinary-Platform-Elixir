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
# package org.allbinary.android.activity

defmodule SimpleProgressActivityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_runOnUiThread), do: J.Runnable
  def jparam_type(_), do: nil



  def jm_runOnUiThread(this, p_action) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "runOnUiThread")})
    end)
  end


  def jm_onSetProgress(this, p_value, p_text) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onSetProgress")})
    end)
  end


  def jm_onDismissProgress(this, p_animationSequence) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onDismissProgress")})
    end)
  end


  def jm_onShowProgress(this, p_indeterminate, p_animationSequence) when is_boolean(p_indeterminate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "onShowProgress")})
    end)
  end
end


