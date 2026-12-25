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
# package org.allbinary.input.automation.actions.script.condition

defmodule AlwaysActionScriptCondition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptCondition
  def jinterfaces(), do: [AlwaysActionScriptConditionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_shouldProcess), do: J.Long
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Always On/Off"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :alwaysActionScriptConditionJPanel, nil)
    JR.put(this, :isOn, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptCondition.jinit(this, AlwaysActionScriptCondition.jstatic_NAME(), p_node)
        AlwaysActionScriptCondition.jinitfields(this)
        l_actionNode = DomSearchHelper.jm_getNode(AlwaysActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            (jloop_n71755 = fn jloop_n71755, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [AlwaysActionScriptConditionData.jstatic_IS_ON()]) == 0) do
                    l_booleanString = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.call(this, :jm_setIsOn, [JR.call(l_booleanString, :jm_booleanValue, [])])
                else
                    throw({:jexception, JR.exception("Exception", "Action Script Condition Unknown Node")})
                end
                jloop_n71755.(jloop_n71755, JR.int32(l_index + 1))
              end
            end
            jloop_n71755.(jloop_n71755, 0))
        else
            throw({:jexception, JR.exception("Exception", "Action Script Condition Node Null")})
        end
        __MODULE__.jm_init(this)
    end)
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
        BasicProfileActionScriptCondition.jinit(this, AlwaysActionScriptCondition.jstatic_NAME())
        AlwaysActionScriptCondition.jinitfields(this)
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :alwaysActionScriptConditionJPanel, AlwaysActionScriptConditionJPanel.jnew(this))
    end)
  end


  def jm_isIsOn(this) do
    _ = this
    JR.get(this, :isOn)
  end


  def jm_setIsOn(this, p_isOn) when is_boolean(p_isOn) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isOn, p_isOn)
    end)
  end

  def jm_setIsOn(this, a1), do: JR.scall(BasicProfileActionScriptCondition, :jm_setIsOn, [this, a1])


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :alwaysActionScriptConditionJPanel), :jm_getAlwaysActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [AlwaysActionScriptConditionData.jstatic_IS_ON(), JR.str(JR.call(this, :jm_isIsOn, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptCondition, :jm_toXmlNode, [this, p_document])
        JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNodeWithValueNodes(p_document, AlwaysActionScriptConditionData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))])
        throw({:jreturn, l_node})
    end)
  end


  def jm_shouldProcess(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isIsOn, []) do
            throw({:jreturn, JR.scall(BasicProfileActionScriptCondition, :jm_shouldProcess, [this, p_frame])})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Is On: " <> JR.str(JR.call(this, :jm_isIsOn, [])), this, "log"])
    end)
  end
end


