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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule BasicProfileActionScriptInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptProcessor
  def jinterfaces(), do: [ProfileActionScriptInputInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setInputRobotInterface), do: InputRobotInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :inputRobotInterface, nil)
    JR.put(this, :time, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_node)
    this
  end

  def jinit(this, p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptProcessor.jinit(this, p_label, p_node)
        BasicProfileActionScriptInput.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :START)) <> JR.str(p_label), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_actionNode = DomSearchHelper.jm_getNode(GenericProfileActionScriptInputData.jstatic_TYPE(), JR.call(p_node, :jm_getChildNodes, []))
        l_inputTypeString = DomNodeHelper.jm_getTextNodeValue(l_actionNode)
        l_timeNode = DomSearchHelper.jm_getNodeNoThrow(GenericProfileActionScriptInputData.jstatic_DELAY(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_timeNode != nil) do
            l_delayString = DomNodeHelper.jm_getTextNodeValue(l_timeNode)
            JR.call(this, :jm_setTime, [JR.call(l_delayString, :jm_intValue, [])])
        else
            JR.call(this, :jm_setTime, [0])
        end
        JR.call(this, :jm_setInputRobotInterface, [JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [l_inputTypeString])])
    end)
  end


  def jnew(p_label) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label)
    this
  end

  def jinit(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptProcessor.jinit(this, p_label)
        BasicProfileActionScriptInput.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :START)) <> JR.str(p_label), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_inputRobotFactory = InputRobotFactory.jm_getInstance()
        l_hashtable = JR.call(l_inputRobotFactory, :jm_get, [])
        l_set = JR.call(l_hashtable, :jm_keySet, [])
        l_iterator = JR.call(l_set, :jm_iterator, [])
        JR.call(this, :jm_setInputRobotInterface, [JR.call(l_inputRobotFactory, :jm_get, [JR.call(l_iterator, :jm_next, [])])])
        JR.call(this, :jm_setTime, [0])
    end)
  end


  def jm_getTime(this) do
    _ = this
    JR.get(this, :time)
  end


  def jm_setTime(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :time, p_time)
    end)
  end

  def jm_setTime(this, a1), do: JR.scall(BasicProfileActionScriptProcessor, :jm_setTime, [this, a1])


  def jm_BasicProfileActionScriptInput_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [GenericProfileActionScriptInputData.jstatic_TYPE(), JR.call(JR.call(this, :jm_getInputRobotInterface, []), :jm_getName, [])])
        JR.call(l_hashMap, :jm_put, [GenericProfileActionScriptInputData.jstatic_DELAY(), JR.str(JR.call(this, :jm_getTime, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createNodeWithValueNodes(p_document, GenericProfileActionScriptInputData.jstatic_NAME(), JR.call(this, :jm_BasicProfileActionScriptInput_toHashMap, []))
        throw({:jreturn, l_node})
    end)
  end


  def jm_setInputRobotInterface(this, p_inputRobotInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputRobotInterface, p_inputRobotInterface)
    end)
  end


  def jm_getInputRobotInterface(this) do
    _ = this
    JR.get(this, :inputRobotInterface)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(BasicProfileActionScriptProcessor, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [" Input Type: "])
        if (JR.call(this, :jm_getInputRobotInterface, []) != nil) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getInputRobotInterface, []), :jm_getName, [])])
        else
            JR.call(l_stringBuffer, :jm_append, [JR.get(StringUtil.jm_getInstance(), :NULL_STRING)])
        end
        JR.call(l_stringBuffer, :jm_append, [" Time: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.call(this, :jm_getTime, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


