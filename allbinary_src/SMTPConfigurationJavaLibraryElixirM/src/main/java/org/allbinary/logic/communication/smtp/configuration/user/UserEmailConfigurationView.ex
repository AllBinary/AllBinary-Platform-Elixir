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
# package org.allbinary.logic.communication.smtp.configuration.user

defmodule UserEmailConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :userEmailConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N70924(this, p_node)
      true -> jctor_N71355(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N70924, [Node]}, {:jctor_N71355, [UserEmailConfigurationInterface]}]


  def jctor_N70924(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.rput(this, :userEmailConfigurationInterface, UserEmailConfiguration.jnew())
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_userEmailEventsConfigurationNode = DomSearchHelper.jm_getNodeNoThrow(UserEmailEventsConfigurationData.jstatic_NAME(), l_childNodeList)
        l_userEmailEventsConfigurationView = UserEmailEventsConfigurationView.jnew(l_userEmailEventsConfigurationNode)
        JR.call(JR.get(this, :userEmailConfigurationInterface), :jm_setUserEmailEventsConfigurationInterface, [JR.call(l_userEmailEventsConfigurationView, :jm_getUserEmailEventsConfigurationInterface, [])])
    end)
  end

  def jctor_N71355(this, p_userEmailConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userEmailConfigurationInterface, p_userEmailConfigurationInterface)
    end)
  end



  def jm_getEmailConfigurationInterface(this) do
    _ = this
    JR.get(this, :userEmailConfigurationInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_emailConfigurationMapping = UserEmailConfigurationMapping.jnew(JR.get(this, :userEmailConfigurationInterface))
        l_hashMap = JR.call(l_emailConfigurationMapping, :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, UserEmailConfigurationData.jstatic_NAME(), l_hashMap)
        l_userEmailConfigurationInterface = JR.call(this, :jm_getEmailConfigurationInterface, [])
        l_userEmailEventsConfigurationInterface = JR.call(l_userEmailConfigurationInterface, :jm_getUserEmailEventsConfigurationInterface, [])
        l_userEmailEventsConfigurationView = UserEmailEventsConfigurationView.jnew(l_userEmailEventsConfigurationInterface)
        JR.call(l_node, :jm_appendChild, [JR.call(l_userEmailEventsConfigurationView, :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


