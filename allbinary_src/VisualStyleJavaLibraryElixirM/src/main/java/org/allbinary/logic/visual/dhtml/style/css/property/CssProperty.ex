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
# package org.allbinary.logic.visual.dhtml.style.css.property

defmodule CssProperty do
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
    JR.put(this, :propertyName, nil)
    JR.put(this, :cssPropertyValues, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :propertyName, p_name)
        JR.rput(this, :cssPropertyValues, CssPropertyValues.jnew())
    end)
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_propertyNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :propertyName, DomNodeHelper.jm_getTextNodeValue(l_propertyNode))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STYLE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(JR.call(this, :jm_getName, [])), this, "CssProperty()"])
        end
        l_propertyValuesNode = DomSearchHelper.jm_getNode(JR.get(CssPropertyData.jm_getInstance(), :VALUES), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :cssPropertyValues, CssPropertyValues.jnew(l_propertyValuesNode))
    end)
  end
  def jctors_1(), do: [{:jctor_N71297, [String]}, {:jctor_N71399, [Node]}]


  def jctor_N71297(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :propertyName, p_name)
        JR.rput(this, :cssPropertyValues, CssPropertyValues.jnew())
    end)
  end

  def jctor_N71399(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_propertyNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :propertyName, DomNodeHelper.jm_getTextNodeValue(l_propertyNode))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STYLE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(JR.call(this, :jm_getName, [])), this, "CssProperty()"])
        end
        l_propertyValuesNode = DomSearchHelper.jm_getNode(JR.get(CssPropertyData.jm_getInstance(), :VALUES), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :cssPropertyValues, CssPropertyValues.jnew(l_propertyValuesNode))
    end)
  end



  def jm_getName(this) do
    _ = this
    JR.get(this, :propertyName)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(CssPropertyData.jm_getInstance(), :NAME), JR.get(this, :propertyName)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["CssView HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toXmlNode()"])
        end
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(CssPropertyData.jm_getInstance(), :NAME), JR.get(this, :propertyName))
        JR.call(l_node, :jm_appendChild, [JR.call(JR.get(this, :cssPropertyValues), :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


