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

defmodule TransformInfoPropertiesFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: Node
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformInfoPropertiesFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TransformInfoPropertiesFactory.jstatic_instance()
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


  def jm_getInstance(this, p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_transformInfoChildNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_attributes = JR.call(p_node, :jm_getAttributes, [])
        l_attrNode = JR.call(l_attributes, :jm_getNamedItem, [JR.get(l_transformInfoData, :NAME)])
        l_name = JR.call(l_attrNode, :jm_getValue, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :NEXT)) <> " View Name: " <> JR.str(l_name), this, "toTransformInfoPropertiesHashMap()"])
        end
        l_labelNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(l_transformInfoData, :LABEL), l_transformInfoChildNodeList)
        JR.lset(f, :label, DomNodeHelper.jm_getTextNodesValue(l_labelNode))
        if (JR.lget(f, :label) == nil) do
            JR.lset(f, :label, l_name)
        end
        l_descriptionNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :DESCRIPTION), l_transformInfoChildNodeList)
        l_description = DomNodeHelper.jm_getTextNodesValue(l_descriptionNode)
        l_objectFileNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :OBJECTFILENAME), l_transformInfoChildNodeList)
        l_objectFileName = DomNodeHelper.jm_getTextNodeValue(l_objectFileNode)
        l_objectConfigFileNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME), l_transformInfoChildNodeList)
        l_objectConfigFileName = DomNodeHelper.jm_getTextNodeValue(l_objectConfigFileNode)
        l_templateFileNode = DomSearchHelper.jm_getNode(JR.get(l_transformInfoData, :TEMPLATEFILENAME), l_transformInfoChildNodeList)
        l_templateFileName = DomNodeHelper.jm_getTextNodeValue(l_templateFileNode)
        l_transformInfoProperties = TransformInfoProperties.jnew(l_name, JR.lget(f, :label), l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName)
        throw({:jreturn, l_transformInfoProperties})
    end)
  end
end


