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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

defmodule TitleView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "None"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :title, nil)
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
        JR.rput(this, :title, TitleView.jstatic_NAME())
    end)
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N71992(this, p_node)
      true -> jctor_N72456(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N71992, [Node]}, {:jctor_N72456, [J.HashMap]}]


  def jctor_N71992(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_titleTextNode = DomSearchHelper.jm_getNode(JR.get(TitleData.jm_getInstance(), :TEXT), JR.call(p_node, :jm_getChildNodes, []))
        l_valueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(l_titleTextNode, :jm_getChildNodes, []))
        JR.rput(this, :title, DomNodeHelper.jm_getTextNodeValue(l_valueNode))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :title)]) do
            JR.rput(this, :title, TitleView.jstatic_NAME())
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Title: " <> JR.str(JR.call(this, :jm_getTitle, [])), this, "Consructor()"])
        end
    end)
  end

  def jctor_N72456(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(p_hashMap, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.call(this, :jm_getFormData, [p_hashMap])
    end)
  end



  def jm_getTitle(this) do
    _ = this
    JR.get(this, :title)
  end


  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :title, JR.call(p_hashMap, :jm_get, [JR.get(TitleData.jm_getInstance(), :TEXT)]))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :title)]) do
            JR.rput(this, :title, TitleView.jstatic_NAME())
        end
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(TitleData.jm_getInstance(), :TEXT), JR.call(this, :jm_getTitle, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["TitleView HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toXmlNode()"])
        end
        throw({:jreturn, ModDomHelper.jm_createNameValueNodes(p_document, JR.get(TitleData.jm_getInstance(), :NAME), l_hashMap)})
    end)
  end
end


