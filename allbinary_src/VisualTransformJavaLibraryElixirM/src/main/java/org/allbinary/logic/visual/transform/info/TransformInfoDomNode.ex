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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfoDomNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :transformInfoInterface, nil)
    JR.put(this, :mappedName, nil)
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
    cond do
      JR.instance_of(p_node, Node) -> jctor_N71160(this, p_node)
      true -> jctor_N73049(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N71160, [Node]}, {:jctor_N73049, [TransformInfoInterface]}]


  def jctor_N71160(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Constructing TransformInfo From TransformInfoDomNode: " <> JR.str(JR.call(p_node, :jm_getNodeName, [])), this, "TransformInfoDomNode(Node node)"])
        end
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_attributes = JR.call(p_node, :jm_getAttributes, [])
        l_attrNode = JR.call(l_attributes, :jm_getNamedItem, [JR.get(l_transformInfoData, :NAME)])
        l_name = JR.call(l_attrNode, :jm_getValue, [])
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        if (JR.call(l_nodeList, :jm_getLength, []) > 1) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Constructing Complete TransformInfo Node For: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_name])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" with "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.call(l_nodeList, :jm_getLength, []))])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" children"])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "TransformInfoObjectConfigComponent(Node node)"])
            end
            l_objectFileNameNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :OBJECTFILENAME), l_nodeList)
            l_objectFileName = DomNodeHelper.jm_getTextNodeValue(l_objectFileNameNode)
            l_objectConfigFileNameNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME), l_nodeList)
            l_objectConfigFileName = DomNodeHelper.jm_getTextNodeValue(l_objectConfigFileNameNode)
            l_templateFileNameNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :TEMPLATEFILENAME), l_nodeList)
            l_templateFileName = DomNodeHelper.jm_getTextNodeValue(l_templateFileNameNode)
            l_dataFileNameNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :DATAFILENAME), l_nodeList)
            l_dataFileName = DomNodeHelper.jm_getTextNodeValue(l_dataFileNameNode)
            JR.rput(this, :transformInfoInterface, TransformInfo.jnew(l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName))
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Constructing Partial TransformInfo Node For: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_name])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" with "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.call(l_nodeList, :jm_getLength, []))])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" children"])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "TransformInfoObjectConfigComponent(Node node)"])
            end
            JR.rput(this, :transformInfoInterface, TransformInfo.jnew(l_name))
        end
        l_templateAttrNode = JR.call(l_attributes, :jm_getNamedItem, [JR.get(l_transformInfoData, :MAPPED)])
        if (l_templateAttrNode != nil) do
            JR.rput(this, :mappedName, JR.call(l_templateAttrNode, :jm_getValue, []))
        else
            JR.rput(this, :mappedName, JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []))
        end
    end)
  end

  def jctor_N73049(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :mappedName, JR.call(p_transformInfoInterface, :jm_getName, []))
    end)
  end



  def jnew(p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_mappedName)
    this
  end

  def jnew(p_transformInfoInterface, p_mappedName) when (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_mappedName)
    this
  end

  def jinit(this, p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, TransformInfo.jnew(p_name))
        JR.rput(this, :mappedName, p_mappedName)
    end)
  end

  def jinit(this, p_transformInfoInterface, p_mappedName) when (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :mappedName, p_mappedName)
    end)
  end
  def jctors_2(), do: [{:jctor_N73155, [TransformInfoInterface, String]}, {:jctor_N73270, [String, String]}]


  def jctor_N73155(this, p_transformInfoInterface, p_mappedName) when (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :mappedName, p_mappedName)
    end)
  end

  def jctor_N73270(this, p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, TransformInfo.jnew(p_name))
        JR.rput(this, :mappedName, p_mappedName)
    end)
  end



  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_getMappedName(this) do
    _ = this
    JR.get(this, :mappedName)
  end


  def jm_getReplaceKey(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["<transform:component name=\""])
        JR.call(l_stringBuffer, :jm_append, ["body"])
        JR.call(l_stringBuffer, :jm_append, ["\"/>"])
        l_key = JR.call(l_stringBuffer, :jm_toString, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Component Key: " <> JR.str(l_key), this, "getReplaceKey()"])
        end
        throw({:jreturn, l_key})
    end)
  end
end


