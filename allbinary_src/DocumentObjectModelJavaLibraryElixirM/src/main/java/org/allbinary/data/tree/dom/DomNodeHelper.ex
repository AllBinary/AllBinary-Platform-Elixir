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

defmodule DomNodeHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getFirstChildElement, 1), do: true
  def jstatic_method?(:jm_getTextNodeValue, 1), do: true
  def jstatic_method?(:jm_getTextNodeValue, 2), do: true
  def jstatic_method?(:jm_getTextNodesValue, 1), do: true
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


  def jm_getFirstChildElement(p_parentNode) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :node, JR.call(p_parentNode, :jm_getFirstChild, []))
        if ((JR.lget(f, :node) != nil) && (JR.call(JR.lget(f, :node), :jm_getNodeType, []) != Node.jstatic_ELEMENT_NODE())) do
            l_nodeList = JR.call(p_parentNode, :jm_getChildNodes, [])
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.call(l_nodeList, :jm_getLength, [])) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                JR.lset(f, :node, JR.call(l_nodeList, :jm_item, [JR.lget(f, :index)]))
                if (JR.call(JR.lget(f, :node), :jm_getNodeType, []) == 1) do
                    throw(:jbreak)
                end
            end)
        end
        throw({:jreturn, JR.lget(f, :node)})
    end)
  end


  def jm_getTextNodeValue(p_node) do
    JR.method(fn ->
      _ = nil
        l_nodeTextNode = JR.call(p_node, :jm_getFirstChild, [])
        if (l_nodeTextNode != nil) do
            throw({:jreturn, JR.call(l_nodeTextNode, :jm_getNodeValue, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end


  def jm_getTextNodeValue(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_node = DomSearchHelper.jm_getNode(p_nodeName, p_nodeList)
        throw({:jreturn, DomNodeHelper.jm_getTextNodeValue(l_node)})
    end)
  end


  def jm_getTextNodesValue(p_node) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        (jloop_n69092 = fn jloop_n69092, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_nodeTextNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(l_nodeTextNode, :jm_getNodeType, []) == Node.jstatic_TEXT_NODE()) do
                if (l_nodeTextNode != nil) do
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_nodeTextNode, :jm_getNodeValue, [])])
                end
            end
            jloop_n69092.(jloop_n69092, JR.int32(l_index + 1))
          end
        end
        jloop_n69092.(jloop_n69092, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


