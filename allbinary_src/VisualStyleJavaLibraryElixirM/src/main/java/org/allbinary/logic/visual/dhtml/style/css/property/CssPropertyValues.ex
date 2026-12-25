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

defmodule CssPropertyValues do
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
    JR.put(this, :propertyValueVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
        JR.rput(this, :propertyValueVector, BasicArrayListD.jnew())
    end)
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
      JObject.jinit(this)
      jinitfields(this)
        l_indexPropertyValueHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.rput(this, :propertyValueVector, BasicArrayListD.jnew())
        l_cssPropertyNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(CssPropertyValueData.jm_getInstance(), :NAME), JR.call(p_node, :jm_getChildNodes, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STYLE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Properties: " <> JR.str(JR.call(l_cssPropertyNodeVector, :jm_size, [])), this, "CssProperties()"])
        end
        l_size = JR.call(l_cssPropertyNodeVector, :jm_size, [])
        (jloop_n71996 = fn jloop_n71996, l_index ->
          if (l_index < l_size) do
            l_cssPropertyValueNode = JR.call(l_cssPropertyNodeVector, :jm_get, [l_index])
            l_valueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(l_cssPropertyValueNode, :jm_getChildNodes, []))
            JR.lset(f, :propertyValue, DomNodeHelper.jm_getTextNodeValue(l_valueNode))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STYLE)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Property Value: " <> JR.str(JR.lget(f, :propertyValue)), this, "CssProperties()"])
            end
            l_indexNode = DomSearchHelper.jm_getNode(DomData.jstatic_INDEX(), JR.call(l_cssPropertyValueNode, :jm_getChildNodes, []))
            l_indexValue = DomNodeHelper.jm_getTextNodeValue(l_indexNode)
            JR.call(l_indexPropertyValueHashMap, :jm_put, [l_indexValue, JR.lget(f, :propertyValue)])
            jloop_n71996.(jloop_n71996, JR.int32(l_index + 1))
          end
        end
        jloop_n71996.(jloop_n71996, 0))
        l_size2 = JR.call(JR.call(l_indexPropertyValueHashMap, :jm_keySet, []), :jm_size, [])
        (jloop_n72605 = fn jloop_n72605, l_index ->
          if (l_index < l_size2) do
            l_indexInt = l_index
            JR.lset(f, :propertyValue, JR.call(l_indexPropertyValueHashMap, :jm_get, [JR.call(l_indexInt, :jm_toString, [])]))
            JR.call(JR.get(this, :propertyValueVector), :jm_add, [JR.lget(f, :propertyValue)])
            jloop_n72605.(jloop_n72605, JR.int32(l_index + 1))
          end
        end
        jloop_n72605.(jloop_n72605, 0))
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_cssPropertyValueData = CssPropertyValueData.jm_getInstance()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_stringBuffer = StringMaker.jnew()
        l_size = JR.call(JR.get(this, :propertyValueVector), :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_value = JR.call(JR.get(this, :propertyValueVector), :jm_get, [JR.lget(f, :index)])
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_cssPropertyValueData, :NAME)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)])
            JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :index)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)])
            JR.call(l_hashMap, :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), l_value])
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_hashMap = JR.call(this, :jm_toHashMap, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["CssPropertyValues HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toXmlNode()"])
        end
        throw({:jreturn, ModDomHelper.jm_createNameValueIndexNodes(p_document, JR.get(CssPropertyData.jm_getInstance(), :VALUES), JR.get(CssPropertyValueData.jm_getInstance(), :NAME), JR.get(this, :propertyValueVector))})
    end)
  end
end


