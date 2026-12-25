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
# package org.allbinary.logic.communication.smtp.configuration.user.event

defmodule UserEmailEventListenerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(p_abeClientInformation, p_userEmailEventConfigurationInterface, p_userInterface) do
    JR.method(fn ->
      _ = nil
        l_params = JR.anew(1, nil)
        l_classes = JR.anew(1, nil)
        JR.aset(l_classes, 0, "UserInterface")
        JR.aset(l_params, 0, p_userInterface)
        throw({:jreturn, JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, JR.call(p_userEmailEventConfigurationInterface, :jm_getEventListenerClassPath, []), l_classes, l_params])})
    end)
  end
end


