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

defmodule DomSearchHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getNodeNoThrow, 2), do: true
  def jstatic_method?(:jm_getNode, 2), do: true
  def jstatic_method?(:jm_getChildNodeList, 2), do: true
  def jstatic_method?(:jm_getAllNodes, 2), do: true
  def jstatic_method?(:jm_getAllNodesNoThrow, 2), do: true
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


  def jm_getNodeNoThrow(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_numberOfNodes = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n68279 = fn jloop_n68279, l_index ->
          if (l_index < l_numberOfNodes) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [p_nodeName]) == 0) do
                throw({:jreturn, l_node})
            end
            jloop_n68279.(jloop_n68279, JR.int32(l_index + 1))
          end
        end
        jloop_n68279.(jloop_n68279, 0))
        throw({:jreturn, nil})
    end)
  end


  def jm_getNode(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_node = DomSearchHelper.jm_getNodeNoThrow(p_nodeName, p_nodeList)
        if (l_node != nil) do
            throw({:jreturn, l_node})
        else
            throw({:jexception, JR.exception("Exception", JR.str(p_nodeName) <> " Node Not Found in search")})
        end
    end)
  end


  def jm_getChildNodeList(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_node = DomSearchHelper.jm_getNode(p_nodeName, p_nodeList)
        throw({:jreturn, JR.call(l_node, :jm_getChildNodes, [])})
    end)
  end


  def jm_getAllNodes(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_vector = DomSearchHelper.jm_getAllNodesNoThrow(p_nodeName, p_nodeList)
        if (l_vector == nil) do
            throw({:jexception, JR.exception("Exception", JR.str(p_nodeName) <> " Node Not Found in search")})
        else
            throw({:jreturn, l_vector})
        end
    end)
  end


  def jm_getAllNodesNoThrow(p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = nil
        l_nodeVector = BasicArrayListD.jnew()
        l_numberOfNodes = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n69265 = fn jloop_n69265, l_index ->
          if (l_index < l_numberOfNodes) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [p_nodeName]) == 0) do
                JR.call(l_nodeVector, :jm_add, [l_node])
            end
            jloop_n69265.(jloop_n69265, JR.int32(l_index + 1))
          end
        end
        jloop_n69265.(jloop_n69265, 0))
        throw({:jreturn, l_nodeVector})
    end)
  end
end


