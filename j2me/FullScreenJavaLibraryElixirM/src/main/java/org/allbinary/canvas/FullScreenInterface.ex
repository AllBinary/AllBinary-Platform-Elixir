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
# package org.allbinary.canvas

defmodule FullScreenInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_isFullScreenMode(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isFullScreenMode")})
    end)
  end


  def jm_setFullScreenMode(this, p_mode) when is_boolean(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "setFullScreenMode")})
    end)
  end


  def jm_stopWaiting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "stopWaiting")})
    end)
  end


  def jm_waitOnNotify(this, p_wait) when is_integer(p_wait) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :wait, p_wait)
      throw({:jexception, JR.exception("AbstractMethodError", "waitOnNotify")})
    end)
  end
end


