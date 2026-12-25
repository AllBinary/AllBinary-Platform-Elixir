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
# package org.allbinary.data.tree.dom

defmodule ModDomHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createTextNode, 3), do: true
  def jstatic_method?(:jm_createValueNode, 2), do: true
  def jstatic_method?(:jm_createNameNode, 2), do: true
  def jstatic_method?(:jm_createIndexNode, 2), do: true
  def jstatic_method?(:jm_createNameValueNodes, 4), do: true
  def jstatic_method?(:jm_createNameValueNodes, 3), do: true
  def jstatic_method?(:jm_createNameValueIndexNodes, 4), do: true
  def jstatic_method?(:jm_createNodeWithValueNodes, 3), do: true
  def jstatic_method?(_, _), do: false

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


  def jm_createTextNode(p_document, p_name, p_text) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = nil
        l_newValueNode = JR.call(p_document, :jm_createElement, [p_name])
        l_newValueTextNode = JR.call(p_document, :jm_createTextNode, [p_text])
        JR.call(l_newValueNode, :jm_appendChild, [l_newValueTextNode])
        throw({:jreturn, l_newValueNode})
    end)
  end


  def jm_createValueNode(p_document, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    ModDomHelper.jm_createTextNode(p_document, DomData.jstatic_VALUE(), p_text)
  end


  def jm_createNameNode(p_document, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    ModDomHelper.jm_createTextNode(p_document, DomData.jstatic_NAME(), p_text)
  end


  def jm_createIndexNode(p_document, p_index) when is_integer(p_index) do
    ModDomHelper.jm_createTextNode(p_document, DomData.jstatic_INDEX(), JR.call(p_index, :jm_toString, []))
  end


  def jm_createNameValueNodes(p_document, p_elementName, p_nameText, p_valueText) when (is_binary(p_elementName) or is_nil(p_elementName)) and (is_binary(p_nameText) or is_nil(p_nameText)) and (is_binary(p_valueText) or is_nil(p_valueText)) do
    JR.method(fn ->
      _ = nil
        l_newNode = JR.call(p_document, :jm_createElement, [p_elementName])
        JR.call(l_newNode, :jm_appendChild, [ModDomHelper.jm_createNameNode(p_document, p_nameText)])
        JR.call(l_newNode, :jm_appendChild, [ModDomHelper.jm_createValueNode(p_document, p_valueText)])
        throw({:jreturn, l_newNode})
    end)
  end

  def jm_createNameValueNodes(p_document, p_rootNodeName, p_duplicateNodeName, p_valueVector) when (is_binary(p_rootNodeName) or is_nil(p_rootNodeName)) and (is_binary(p_duplicateNodeName) or is_nil(p_duplicateNodeName)) do
    JR.method(fn ->
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_node = JR.call(p_document, :jm_createElement, [p_rootNodeName])
        l_size = JR.call(p_valueVector, :jm_size, [])
        (jloop_n71732 = fn jloop_n71732, l_i ->
          if (l_i < l_size) do
            l_value = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_valueVector, :jm_get, [l_i])])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, p_duplicateNodeName, l_value)])
            jloop_n71732.(jloop_n71732, JR.int32(l_i + 1))
          end
        end
        jloop_n71732.(jloop_n71732, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_createNameValueNodes(p_document, p_elementNameAndNameText, p_valueText) when (is_binary(p_elementNameAndNameText) or is_nil(p_elementNameAndNameText)) and (is_binary(p_valueText) or is_nil(p_valueText)) do
    JR.method(fn ->
      _ = nil
        l_newNode = ModDomHelper.jm_createNameValueNodes(p_document, p_elementNameAndNameText, p_elementNameAndNameText, p_valueText)
        throw({:jreturn, l_newNode})
    end)
  end

  def jm_createNameValueNodes(p_document, p_rootNode, p_hashMap) when (is_binary(p_rootNode) or is_nil(p_rootNode)) do
    JR.method(fn ->
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [p_rootNode])
        throw({:jreturn, ModDomHelper.jm_createNameValueNodes(p_document, l_node, p_hashMap)})
    end)
  end

  def jm_createNameValueNodes(p_document, p_node, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_stringUtil = StringUtil.jm_getInstance()
        l_keySet = JR.call(p_hashMap, :jm_keySet, [])
        l_keyArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        (jloop_n70753 = fn jloop_n70753, l_i ->
          if (l_i < l_size) do
            l_objectKey = JR.aget(l_keyArray, l_i)
            l_name = l_objectKey
            l_anyType = JR.call(p_hashMap, :jm_get, [l_objectKey])
            if (l_anyType == nil) do
                JR.lset(f, :value, JR.get(l_stringUtil, :EMPTY_STRING))
                JR.call(p_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            else
                if JR.instance_of(l_anyType, String) do
                JR.lset(f, :value, JR.call(l_stringUtil, :jm_getNonNull, [l_anyType]))
                JR.call(p_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            else
                if JR.instance_of(l_anyType, J.HashMap) do
                JR.call(p_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, p_hashMap)])
            else
                throw({:jexception, JR.exception("Exception", "HashMap value is the wrong instance and is: " <> JR.str(ClassUtil.jm_viewAll(l_anyType, JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))))})
            end
            end
            end
            jloop_n70753.(jloop_n70753, JR.int32(l_i + 1))
          end
        end
        jloop_n70753.(jloop_n70753, 0))
        throw({:jreturn, p_node})
    end)
  end


  def jm_createNameValueIndexNodes(p_document, p_elementNameAndNameText, p_index, p_valueText) when (is_binary(p_elementNameAndNameText) or is_nil(p_elementNameAndNameText)) and is_integer(p_index) and (is_binary(p_valueText) or is_nil(p_valueText)) do
    JR.method(fn ->
      _ = nil
        l_newNode = ModDomHelper.jm_createNameValueNodes(p_document, p_elementNameAndNameText, p_valueText)
        JR.call(l_newNode, :jm_appendChild, [ModDomHelper.jm_createIndexNode(p_document, p_index)])
        throw({:jreturn, l_newNode})
    end)
  end

  def jm_createNameValueIndexNodes(p_document, p_rootNodeName, p_duplicateNodeName, p_valueVector) when (is_binary(p_rootNodeName) or is_nil(p_rootNodeName)) and (is_binary(p_duplicateNodeName) or is_nil(p_duplicateNodeName)) do
    JR.method(fn ->
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_node = JR.call(p_document, :jm_createElement, [p_rootNodeName])
        l_size = JR.call(p_valueVector, :jm_size, [])
        (jloop_n72225 = fn jloop_n72225, l_index ->
          if (l_index < l_size) do
            l_value = JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_valueVector, :jm_get, [l_index])])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueIndexNodes(p_document, p_duplicateNodeName, l_index, l_value)])
            jloop_n72225.(jloop_n72225, JR.int32(l_index + 1))
          end
        end
        jloop_n72225.(jloop_n72225, 0))
        throw({:jreturn, l_node})
    end)
  end






  def jm_createNodeWithValueNodes(p_document, p_rootNode, p_hashMap) when (is_binary(p_rootNode) or is_nil(p_rootNode)) do
    JR.method(fn ->
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [p_rootNode])
        throw({:jreturn, ModDomHelper.jm_createNodeWithValueNodes(p_document, l_node, p_hashMap)})
    end)
  end

  def jm_createNodeWithValueNodes(p_document, p_node, p_hashMap) do
    JR.method(fn ->
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_keySet = JR.call(p_hashMap, :jm_keySet, [])
        l_keyArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        (jloop_n72963 = fn jloop_n72963, l_i ->
          if (l_i < l_size) do
            l_name = JR.aget(l_keyArray, l_i)
            l_anyType = JR.call(p_hashMap, :jm_get, [l_name])
            l_value = JR.call(l_stringUtil, :jm_getNonNull, [l_anyType])
            JR.call(p_node, :jm_appendChild, [ModDomHelper.jm_createTextNode(p_document, l_name, l_value)])
            jloop_n72963.(jloop_n72963, JR.int32(l_i + 1))
          end
        end
        jloop_n72963.(jloop_n72963, 0))
        throw({:jreturn, p_node})
    end)
  end

end


