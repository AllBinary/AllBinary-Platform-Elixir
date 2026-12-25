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
# package org.allbinary.business.init

defmodule InitInfoInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTesting), do: String
  def jparam_type(:jm_setTestHtmlPath), do: AbPath
  def jparam_type(:jm_setMainPath), do: AbPath
  def jparam_type(:jm_isTestingValid), do: String
  def jparam_type(:jm_isTestHtmlPathValid), do: AbPath
  def jparam_type(:jm_isMainPathValid), do: AbPath
  def jparam_type(_), do: nil



  def jm_isTesting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isTesting")})
    end)
  end


  def jm_getTesting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTesting")})
    end)
  end


  def jm_getTestHtmlPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTestHtmlPath")})
    end)
  end


  def jm_getMainPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMainPath")})
    end)
  end


  def jm_setTesting(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTesting")})
    end)
  end


  def jm_setTestHtmlPath(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTestHtmlPath")})
    end)
  end


  def jm_setMainPath(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMainPath")})
    end)
  end


  def jm_isTestingValid(this, p_testing) when (is_binary(p_testing) or is_nil(p_testing)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isTestingValid")})
    end)
  end


  def jm_isTestHtmlPathValid(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isTestHtmlPathValid")})
    end)
  end


  def jm_isMainPathValid(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isMainPathValid")})
    end)
  end
end


