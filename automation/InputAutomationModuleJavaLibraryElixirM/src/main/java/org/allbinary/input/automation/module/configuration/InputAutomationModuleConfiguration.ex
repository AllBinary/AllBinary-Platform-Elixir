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
# package org.allbinary.input.automation.module.configuration

defmodule InputAutomationModuleConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: AbeClientInformationInterface
  def jparam_type(:jm_toDomNode), do: Document
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setClassName), do: String
  def jparam_type(:jm_setInputAutomationModuleInterface), do: InputAutomationModuleFactoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :className, nil)
    JR.put(this, :name, nil)
    JR.put(this, :inputAutomationModuleInterface, nil)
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


  def jnew(p_abeClientInformation, p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_node)
    this
  end

  def jinit(this, p_abeClientInformation, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_init, [p_abeClientInformation, p_node])
    end)
  end


  def jnew(p_abeClientInformation, p_name, p_className) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_className) or is_nil(p_className)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_name, p_className)
    this
  end

  def jinit(this, p_abeClientInformation, p_name, p_className) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.call(this, :jm_setClassName, [p_className])
        JR.call(this, :jm_init, [p_abeClientInformation])
    end)
  end


  def jnew(p_inputAutomationModuleInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationModuleInterface)
    this
  end

  def jinit(this, p_inputAutomationModuleInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setInputAutomationModuleInterface, [p_inputAutomationModuleInterface])
        JR.call(this, :jm_setClassName, [JR.class_name(JR.get(this, :inputAutomationModuleInterface))])
    end)
  end


  def jm_init(this, p_abeClientInformation, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        if (l_nodeList != nil) do
            l_classNameNode = DomSearchHelper.jm_getNode(DynamicObjectData.jstatic_NAME(), l_nodeList)
            if (l_classNameNode != nil) do
                JR.call(this, :jm_setClassName, [DomNodeHelper.jm_getTextNodeValue(l_classNameNode)])
                JR.call(this, :jm_init, [p_abeClientInformation])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Class Node Null", this, JR.get(JR.get(this, :commonStrings), :INIT)])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(InputAutomationData.jstatic_NAME()) <> " Node Has No Children", this, "Contructor"])
        end
    end)
  end


  def jm_init(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(JR.implicit(this, __MODULE__, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :INIT)])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["ClassName: " <> JR.str(JR.get(this, :className)), this, JR.get(JR.get(this, :commonStrings), :INIT)])
            JR.call(this, :jm_setInputAutomationModuleInterface, [JR.call(JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, []), :jm_getInstance, [p_abeClientInformation, JR.implicit(this, __MODULE__, :jm_getClassName, [])])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toDomNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [InputAutomationModuleData.jstatic_NAME()])
        l_classNameNode = ModDomHelper.jm_createTextNode(p_document, DynamicObjectData.jstatic_NAME(), JR.call(this, :jm_getClassName, []))
        JR.call(l_node, :jm_appendChild, [l_classNameNode])
        throw({:jreturn, l_node})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(p_name), this, "setName"])
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getClassName(this) do
    _ = this
    JR.get(this, :className)
  end


  def jm_setClassName(this, p_className) when (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["ClassName : " <> JR.str(p_className), this, "setClassName"])
        JR.rput(this, :className, p_className)
    end)
  end


  def jm_getInputAutomationModuleInterface(this) do
    _ = this
    JR.get(this, :inputAutomationModuleInterface)
  end


  def jm_setInputAutomationModuleInterface(this, p_inputAutomationModuleInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["InputAutomationModuleFactoryInterface : " <> JR.str(p_inputAutomationModuleInterface), this, "setInputAutomationModuleInterface"])
        JR.rput(this, :inputAutomationModuleInterface, p_inputAutomationModuleInterface)
        JR.call(this, :jm_setName, [JR.call(JR.get(this, :inputAutomationModuleInterface), :jm_getName, [])])
    end)
  end
end


