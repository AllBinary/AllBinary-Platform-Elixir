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
# package org.allbinary.logic.control.contraints.display.browser

defmodule DisplayInBrowserContraintsInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMountedLink), do: String
  def jparam_type(_), do: nil



  def jm_isMountable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isMountable")})
    end)
  end


  def jm_isFrameable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isFrameable")})
    end)
  end


  def jm_isQuickFrameable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isQuickFrameable")})
    end)
  end


  def jm_setMountable(this, p_canBeMounted) when is_boolean(p_canBeMounted) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMountable")})
    end)
  end


  def jm_setFrameable(this, p_canBeFramed) when is_boolean(p_canBeFramed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFrameable")})
    end)
  end


  def jm_setQuickFrameable(this, p_canBeQuickFramed) when is_boolean(p_canBeQuickFramed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setQuickFrameable")})
    end)
  end


  def jm_setMountedLink(this, p_mountedLink) when (is_binary(p_mountedLink) or is_nil(p_mountedLink)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMountedLink")})
    end)
  end


  def jm_getMountedLink(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMountedLink")})
    end)
  end
end


