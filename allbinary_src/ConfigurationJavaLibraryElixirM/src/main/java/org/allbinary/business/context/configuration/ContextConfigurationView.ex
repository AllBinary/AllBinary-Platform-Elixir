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
# package org.allbinary.business.context.configuration

defmodule ContextConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :contextConfigurationInterface, nil)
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
      JR.instance_of(p_node, Node) -> jctor_N69049(this, p_node)
      true -> jctor_N69351(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N69049, [Node]}, {:jctor_N69351, [ContextConfigurationInterface]}]


  def jctor_N69049(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        JR.rput(this, :contextConfigurationInterface, ContextConfiguration.jnew())
        l_emailConfigurationNode = DomSearchHelper.jm_getNode(EmailServerConfigurationData.jstatic_NAME(), l_childNodeList)
        l_emailServerConfigurationView = EmailServerConfigurationView.jnew(l_emailConfigurationNode)
        JR.call(JR.get(this, :contextConfigurationInterface), :jm_setEmailServerConfigurationInterface, [JR.call(l_emailServerConfigurationView, :jm_getEmailConfigurationInterface, [])])
    end)
  end

  def jctor_N69351(this, p_contextConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :contextConfigurationInterface, p_contextConfigurationInterface)
    end)
  end



  def jm_getContextConfigurationInterface(this) do
    _ = this
    JR.get(this, :contextConfigurationInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [JR.get(ContextConfigurationData.jm_getInstance(), :NAME)])
        l_emailServerConfigurationView = EmailServerConfigurationView.jnew(JR.call(JR.call(this, :jm_getContextConfigurationInterface, []), :jm_getEmailServerConfigurationInterface, []))
        JR.call(l_node, :jm_appendChild, [JR.call(l_emailServerConfigurationView, :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


