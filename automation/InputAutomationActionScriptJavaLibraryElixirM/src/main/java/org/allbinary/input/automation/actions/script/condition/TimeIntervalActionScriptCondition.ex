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

defmodule TimeIntervalActionScriptCondition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptCondition
  def jinterfaces(), do: [TimeIntervalActionScriptConditionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setTimeDelayHelper), do: TimeDelayHelper
  def jparam_type(:jm_shouldProcess), do: J.Long
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Time Interval"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :timeIntervalActionScriptConditionJPanel, nil)
    JR.put(this, :timeHelper, nil)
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
        BasicProfileActionScriptCondition.jinit(this, TimeIntervalActionScriptCondition.jstatic_NAME(), p_node)
        TimeIntervalActionScriptCondition.jinitfields(this)
        l_actionNode = DomSearchHelper.jm_getNode(TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            (jloop_n71874 = fn jloop_n71874, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [TimeIntervalActionScriptConditionData.jstatic_TIME()]) == 0) do
                    l_interval = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.call(this, :jm_setTimeDelayHelper, [TimeDelayHelper.jnew(l_interval)])
                else
                    throw({:jexception, JR.exception("Exception", "Time Interval Action Script Condition Unknown Node")})
                end
                jloop_n71874.(jloop_n71874, JR.int32(l_index + 1))
              end
            end
            jloop_n71874.(jloop_n71874, 0))
        else
            throw({:jexception, JR.exception("Exception", "Time Interval Action Script Condition Node Null")})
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
        BasicProfileActionScriptCondition.jinit(this, TimeIntervalActionScriptCondition.jstatic_NAME())
        TimeIntervalActionScriptCondition.jinitfields(this)
        JR.call(this, :jm_setTimeDelayHelper, [TimeDelayHelper.jnew(0)])
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeIntervalActionScriptConditionJPanel, TimeIntervalActionScriptConditionJPanel.jnew(this))
    end)
  end


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :timeIntervalActionScriptConditionJPanel), :jm_getTimeIntervalActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [TimeIntervalActionScriptConditionData.jstatic_TIME(), JR.str(JR.get(JR.get(this, :timeHelper), :delay))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptCondition, :jm_toXmlNode, [this, p_document])
        JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNodeWithValueNodes(p_document, TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))])
        throw({:jreturn, l_node})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Time Interval: " <> JR.str(JR.get(JR.get(this, :timeHelper), :delay)), this, "log"])
    end)
  end


  def jm_getTimeDelayHelper(this) do
    _ = this
    JR.get(this, :timeHelper)
  end


  def jm_setTimeDelayHelper(this, p_timeHelper) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeHelper, p_timeHelper)
    end)
  end


  def jm_shouldProcess(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_timeHelper = JR.call(this, :jm_getTimeDelayHelper, [])
        if JR.call(l_timeHelper, :jm_isTimeTNT, []) do
            JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
            throw({:jreturn, JR.scall(BasicProfileActionScriptCondition, :jm_shouldProcess, [this, p_frame])})
        end
        throw({:jreturn, false})
    end)
  end
end


