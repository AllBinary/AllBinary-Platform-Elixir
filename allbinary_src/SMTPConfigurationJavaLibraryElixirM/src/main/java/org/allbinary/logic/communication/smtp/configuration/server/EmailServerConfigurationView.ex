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
# package org.allbinary.logic.communication.smtp.configuration.server

defmodule EmailServerConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :emailServerConfigurationInterface, nil)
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
      JR.instance_of(p_node, Node) -> jctor_N68858(this, p_node)
      true -> jctor_N69235(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N68858, [Node]}, {:jctor_N69235, [EmailServerConfigurationInterface]}]


  def jctor_N68858(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_server = DomNodeHelper.jm_getTextNodeValue(EmailServerConfigurationData.jstatic_SERVER(), l_childNodeList)
        l_accountName = DomNodeHelper.jm_getTextNodeValue(EmailServerConfigurationData.jstatic_ACCOUNT(), l_childNodeList)
        l_password = DomNodeHelper.jm_getTextNodeValue(EmailServerConfigurationData.jstatic_PASSWORD(), l_childNodeList)
        JR.rput(this, :emailServerConfigurationInterface, EmailServerConfiguration.jnew(l_accountName, l_password, l_server))
    end)
  end

  def jctor_N69235(this, p_emailServerConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :emailServerConfigurationInterface, p_emailServerConfigurationInterface)
    end)
  end



  def jm_getEmailConfigurationInterface(this) do
    _ = this
    JR.get(this, :emailServerConfigurationInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_emailConfigurationMapping = EmailServerConfigurationMapping.jnew(JR.get(this, :emailServerConfigurationInterface))
        l_hashMap = JR.call(l_emailConfigurationMapping, :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNodeWithValueNodes(p_document, EmailServerConfigurationData.jstatic_NAME(), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end
end


