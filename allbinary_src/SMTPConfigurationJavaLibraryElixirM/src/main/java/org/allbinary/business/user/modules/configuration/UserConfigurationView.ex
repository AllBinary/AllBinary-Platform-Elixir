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

defmodule UserConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :userConfigurationInterface, nil)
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
      JR.instance_of(p_node, Node) -> jctor_N69399(this, p_node)
      true -> jctor_N70092(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N69399, [Node]}, {:jctor_N70092, [UserConfigurationInterface]}]


  def jctor_N69399(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userConfigurationInterface, UserConfiguration.jnew())
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_emailConfigurationNode = DomSearchHelper.jm_getNode(UserEmailConfigurationData.jstatic_NAME(), l_childNodeList)
        l_userEmailConfigurationView = UserEmailConfigurationView.jnew(l_emailConfigurationNode)
        l_userEmailConfigurationInterface = JR.call(l_userEmailConfigurationView, :jm_getEmailConfigurationInterface, [])
        JR.call(JR.get(this, :userConfigurationInterface), :jm_setUserEmailConfigurationInterface, [l_userEmailConfigurationInterface])
        l_timeCreatedNode = DomSearchHelper.jm_getNode(JR.get(EntryData.jm_getInstance(), :TIMECREATED), l_childNodeList)
        l_timeCreatedView = TimeCreatedView.jnew(l_timeCreatedNode)
        JR.call(JR.get(this, :userConfigurationInterface), :jm_setTimeCreated, [JR.call(l_timeCreatedView, :jm_getTimeCreated, [])])
        l_timeLastModifiedNode = DomSearchHelper.jm_getNode(JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_childNodeList)
        l_timeLastModifiedView = TimeLastModifiedView.jnew(l_timeLastModifiedNode)
        JR.call(JR.get(this, :userConfigurationInterface), :jm_setTimeLastModified, [JR.call(l_timeLastModifiedView, :jm_getTimeLastModified, [])])
    end)
  end

  def jctor_N70092(this, p_userConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userConfigurationInterface, p_userConfigurationInterface)
    end)
  end



  def jm_getUserConfigurationInterface(this) do
    _ = this
    JR.get(this, :userConfigurationInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [UserConfigurationData.jstatic_NAME()])
        l_userEmailConfigurationView = UserEmailConfigurationView.jnew(JR.call(JR.get(this, :userConfigurationInterface), :jm_getUserEmailConfigurationInterface, []))
        JR.call(l_node, :jm_appendChild, [JR.call(l_userEmailConfigurationView, :jm_toXmlNode, [p_document])])
        l_timeCreatedView = TimeCreatedView.jnew(JR.call(JR.get(this, :userConfigurationInterface), :jm_getTimeCreated, []))
        JR.call(l_node, :jm_appendChild, [JR.call(l_timeCreatedView, :jm_toXmlNode, [p_document])])
        l_timeLastModifiedView = TimeLastModifiedView.jnew(JR.call(JR.get(this, :userConfigurationInterface), :jm_getTimeLastModified, []))
        JR.call(l_node, :jm_appendChild, [JR.call(l_timeLastModifiedView, :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


