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
# package org.allbinary.business.user.modules.configuration

defmodule UserConfigurationInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserEmailConfigurationInterface), do: UserEmailConfigurationInterface
  def jparam_type(:jm_setTimeCreated), do: TimeCreated
  def jparam_type(:jm_setTimeLastModified), do: TimeLastModified
  def jparam_type(_), do: nil



  def jm_getUserEmailConfigurationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUserEmailConfigurationInterface")})
    end)
  end


  def jm_setUserEmailConfigurationInterface(this, p_userEmailConfigurationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setUserEmailConfigurationInterface")})
    end)
  end


  def jm_getTimeCreated(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTimeCreated")})
    end)
  end


  def jm_getTimeLastModified(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTimeLastModified")})
    end)
  end


  def jm_setTimeCreated(this, p_timeCreated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTimeCreated")})
    end)
  end


  def jm_setTimeLastModified(this, p_timeLastModified) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTimeLastModified")})
    end)
  end
end


