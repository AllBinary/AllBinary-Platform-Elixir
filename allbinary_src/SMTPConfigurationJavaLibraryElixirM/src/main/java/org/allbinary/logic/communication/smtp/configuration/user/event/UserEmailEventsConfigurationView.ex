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

defmodule UserEmailEventsConfigurationView do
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
    JR.put(this, :userEmailEventsConfigurationInterface, nil)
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
      JR.instance_of(p_node, Node) -> jctor_N71071(this, p_node)
      true -> jctor_N71559(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N71071, [Node]}, {:jctor_N71559, [UserEmailEventsConfigurationInterface]}]


  def jctor_N71071(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userEmailEventsConfigurationInterface, UserEmailEventsConfiguration.jnew())
        l_childNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_emailEventConfigurationNodeVector = DomSearchHelper.jm_getAllNodesNoThrow(UserEmailEventConfigurationData.jstatic_NAME(), l_childNodeList)
        l_size = JR.call(l_emailEventConfigurationNodeVector, :jm_size, [])
        (jloop_n71282 = fn jloop_n71282, l_index ->
          if (l_index < l_size) do
            l_userEmailConfigurationNode = JR.call(l_emailEventConfigurationNodeVector, :jm_get, [l_index])
            l_userEmailEventConfigurationView = UserEmailEventConfigurationView.jnew(l_userEmailConfigurationNode)
            JR.call(JR.get(this, :userEmailEventsConfigurationInterface), :jm_addUserEmailEventConfiguration, [JR.call(l_userEmailEventConfigurationView, :jm_getUserEmailEventConfigurationInterface, [])])
            jloop_n71282.(jloop_n71282, JR.int32(l_index + 1))
          end
        end
        jloop_n71282.(jloop_n71282, 0))
    end)
  end

  def jctor_N71559(this, p_userEmailEventsConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userEmailEventsConfigurationInterface, p_userEmailEventsConfigurationInterface)
    end)
  end



  def jm_getUserEmailEventsConfigurationInterface(this) do
    _ = this
    JR.get(this, :userEmailEventsConfigurationInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_userEmailConfigurationMapping = UserEmailEventsConfigurationMapping.jnew(JR.get(this, :userEmailEventsConfigurationInterface))
        l_node = JR.call(p_document, :jm_createElement, [UserEmailEventsConfigurationData.jstatic_NAME()])
        l_emailEventHashMap = JR.call(JR.call(this, :jm_getUserEmailEventsConfigurationInterface, []), :jm_getEventConfigurationHashMap, [])
        l_set = JR.call(l_emailEventHashMap, :jm_keySet, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Email Events Specified in file: " <> JR.str(JR.call(l_set, :jm_size, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        l_eventNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_eventNameArray)
        (jloop_n72126 = fn jloop_n72126, l_index ->
          if (l_index < l_size) do
            l_eventName = JR.aget(l_eventNameArray, l_index)
            l_userEmailEventsConfigurationInterface = JR.call(l_emailEventHashMap, :jm_get, [l_eventName])
            l_userEmailEventConfigurationView = UserEmailEventConfigurationView.jnew(l_userEmailEventsConfigurationInterface)
            JR.call(l_node, :jm_appendChild, [JR.call(l_userEmailEventConfigurationView, :jm_toXmlNode, [p_document])])
            jloop_n72126.(jloop_n72126, JR.int32(l_index + 1))
          end
        end
        jloop_n72126.(jloop_n72126, 0))
        throw({:jreturn, l_node})
    end)
  end
end


