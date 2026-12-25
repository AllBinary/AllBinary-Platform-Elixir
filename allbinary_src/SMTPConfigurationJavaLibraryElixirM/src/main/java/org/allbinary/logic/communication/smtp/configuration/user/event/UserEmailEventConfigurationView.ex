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

defmodule UserEmailEventConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setUserEmailEventConfigurationInterface), do: UserEmailEventConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :userEmailEventConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N69816(this, p_node)
      true -> jctor_N70250(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N69816, [Node]}, {:jctor_N70250, [UserEmailEventConfigurationInterface]}]


  def jctor_N69816(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_name = DomNodeHelper.jm_getTextNodeValue(UserEmailEventConfigurationData.jstatic_NAME(), l_childNodeList)
        JR.call(l_hashMap, :jm_put, [UserEmailEventConfigurationData.jstatic_NAME(), l_name])
        l_eventListenerClassPath = DomNodeHelper.jm_getTextNodeValue(UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH(), l_childNodeList)
        JR.call(l_hashMap, :jm_put, [UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH(), l_eventListenerClassPath])
        JR.call(this, :jm_setUserEmailEventConfigurationInterface, [UserEmailEventConfiguration.jnew(l_hashMap)])
    end)
  end

  def jctor_N70250(this, p_userEmailEventConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setUserEmailEventConfigurationInterface, [p_userEmailEventConfigurationInterface])
    end)
  end



  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_userEmailEventConfigurationMapping = UserEmailEventConfigurationMapping.jnew(JR.call(this, :jm_getUserEmailEventConfigurationInterface, []))
        l_hashMap = JR.call(l_userEmailEventConfigurationMapping, :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, UserEmailEventConfigurationData.jstatic_NAME(), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end


  def jm_getUserEmailEventConfigurationInterface(this) do
    _ = this
    JR.get(this, :userEmailEventConfigurationInterface)
  end


  def jm_setUserEmailEventConfigurationInterface(this, p_userEmailEventConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userEmailEventConfigurationInterface, p_userEmailEventConfigurationInterface)
    end)
  end
end


