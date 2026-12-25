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

defmodule UserConfigurationInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_configurationName(), do: "DefaultUserConfiguration"
  def jstatic_set_configurationName(value), do: JR.static_put(__MODULE__, :configurationName, value)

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


  def jm_getInstance(p_document) do
    cond do
      JR.instance_of(p_document, Document) -> jm_getInstance__LDocument_2(p_document)
      true -> jm_getInstance__LUserRole_2(p_document)
    end
  end

  # Java overload getInstance(UserRole userRole) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LDocument_2(p_document) do
    JR.method(fn ->
      _ = nil
        l_configurationNode = DomSearchHelper.jm_getNode(UserConfigurationData.jstatic_NAME(), JR.call(p_document, :jm_getChildNodes, []))
        throw({:jreturn, JR.call(UserConfigurationView.jnew(l_configurationNode), :jm_getUserConfigurationInterface, [])})
    end)
  end

  def jm_getInstance__LUserRole_2(p_userRole) do
    JR.method(fn ->
      _ = nil
        l_abPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :USERCONFIGURATIONPATH)), JR.str(UserConfigurationInterfaceFactory.jstatic_configurationName()) <> JR.str(JR.call(p_userRole, :jm_toString, [])) <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> JR.str(UserConfigurationData.jstatic_UNCRYPTED_EXTENSION()))
        l_documentString = JR.call(CryptFileReader.jnew(UserConfigurationData.jstatic_UNCRYPTED_EXTENSION(), UserConfigurationData.jstatic_ENCRYPTED_EXTENSION()), :jm_get, [l_abPath])
        l_document = DomDocumentHelper.jm_create(l_documentString)
        throw({:jreturn, UserConfigurationInterfaceFactory.jm_getInstance(l_document)})
    end)
  end



  def jm_getInstance() do
    UserConfiguration.jnew()
  end
end


