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

defmodule TransformInfoDomNodeView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoDomNode
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_mappedName)
    this
  end

  def jnew(p_transformInfoInterface, p_mapping) when (is_binary(p_mapping) or is_nil(p_mapping)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_mapping)
    this
  end

  def jinit(this, p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_name, p_mappedName)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end

  def jinit(this, p_transformInfoInterface, p_mapping) when (is_binary(p_mapping) or is_nil(p_mapping)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_transformInfoInterface, p_mapping)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end
  def jctors_2(), do: [{:jctor_N68916, [TransformInfoInterface, String]}, {:jctor_N69057, [String, String]}]


  def jctor_N68916(this, p_transformInfoInterface, p_mapping) when (is_binary(p_mapping) or is_nil(p_mapping)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_transformInfoInterface, p_mapping)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end

  def jctor_N69057(this, p_name, p_mappedName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_mappedName) or is_nil(p_mappedName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_name, p_mappedName)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_name, nil)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_transformInfoInterface)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end
  def jctors_1(), do: [{:jctor_N68999, [TransformInfoInterface]}, {:jctor_N69151, [String]}]


  def jctor_N68999(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_transformInfoInterface)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end

  def jctor_N69151(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoDomNode.jinit(this, p_name, nil)
        TransformInfoDomNodeView.jinitfields(this)
    end)
  end




  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_subViewNode = JR.call(p_document, :jm_createElement, [JR.get(l_transformInfoData, :NAME)])
        l_viewNameAttr = JR.call(p_document, :jm_createAttribute, [JR.get(l_transformInfoData, :NAME)])
        JR.call(l_viewNameAttr, :jm_setValue, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])])
        l_componentNodeAttributes = JR.call(l_subViewNode, :jm_getAttributes, [])
        JR.call(l_componentNodeAttributes, :jm_setNamedItem, [l_viewNameAttr])
        if (JR.call(this, :jm_getMappedName, []) != nil) do
            l_mappedNameAttr = JR.call(p_document, :jm_createAttribute, [JR.get(l_transformInfoData, :MAPPED)])
            JR.call(l_mappedNameAttr, :jm_setValue, [JR.call(this, :jm_getMappedName, [])])
            JR.call(l_componentNodeAttributes, :jm_setNamedItem, [l_mappedNameAttr])
        end
        throw({:jreturn, l_subViewNode})
    end)
  end
end


