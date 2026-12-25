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
# package org.allbinary.dom

defmodule DomHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createDocument), do: J.File
  def jparam_type(:jm_toString), do: Document
  def jparam_type(:jm_getWithoutTextNodes), do: NodeList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DomHelper.jnew()) end)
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
    DomHelper.jstatic_instance()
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


  def jm_createDocument(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_factory = DocumentBuilderFactory.jm_newInstance()
            l_builder = JR.call(l_factory, :jm_newDocumentBuilder, [])
            l_document = JR.call(l_builder, :jm_newDocument, [])
            throw({:jreturn, l_document})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createDocument(this, p_xmlFile) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_factory = DocumentBuilderFactory.jm_newInstance()
            l_builder = JR.call(l_factory, :jm_newDocumentBuilder, [])
            l_document = JR.call(l_builder, :jm_parse, [p_xmlFile])
            throw({:jreturn, l_document})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toString(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_domSource = DOMSource.jnew(p_document)
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_streamResult = StreamResult.jnew(l_byteArrayOutputStream)
            l_copyTransformerFactory = TransformerFactory.jm_newInstance()
            l_copyTransformer = JR.call(l_copyTransformerFactory, :jm_newTransformer, [])
            JR.call(l_copyTransformer, :jm_transform, [l_domSource, l_streamResult])
            throw({:jreturn, JR.call(l_byteArrayOutputStream, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_save(this, p_file, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_copyTransformerFactory = TransformerFactory.jm_newInstance()
            l_copyTransformer = JR.call(l_copyTransformerFactory, :jm_newTransformer, [])
            l_domSource = DOMSource.jnew(p_document)
            JR.call(p_file, :jm_createNewFile, [])
            l_streamResult = StreamResult.jnew(p_file)
            JR.call(l_copyTransformer, :jm_transform, [l_domSource, l_streamResult])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getChildNodeList(this, p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numberOfNodes = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n71546 = fn jloop_n71546, l_index ->
          if (l_index < l_numberOfNodes) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [p_nodeName]) == 0) do
                throw({:jreturn, JR.call(l_node, :jm_getChildNodes, [])})
            end
            jloop_n71546.(jloop_n71546, JR.int32(l_index + 1))
          end
        end
        jloop_n71546.(jloop_n71546, 0))
        throw({:jexception, JR.exception("Exception", JR.str(p_nodeName) <> " Node Not Found")})
    end)
  end


  def jm_getChildrenWithoutTextNodes(this, p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = BasicArrayListD.jnew()
        l_childNodeList = JR.call(this, :jm_getChildNodeList, [p_nodeName, p_nodeList])
        l_numberOfChildren = JR.call(l_childNodeList, :jm_getLength, [])
        (jloop_n71998 = fn jloop_n71998, l_index ->
          if (l_index < l_numberOfChildren) do
            l_node = JR.call(l_childNodeList, :jm_item, [l_index])
            if (JR.call(l_node, :jm_getNodeType, []) != Node.jstatic_TEXT_NODE()) do
                JR.call(l_list, :jm_add, [l_node])
            end
            jloop_n71998.(jloop_n71998, JR.int32(l_index + 1))
          end
        end
        jloop_n71998.(jloop_n71998, 0))
        throw({:jreturn, l_list})
    end)
  end


  def jm_getWithoutTextNodes(this, p_nodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = BasicArrayListD.jnew()
        l_numberOfChildren = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n72373 = fn jloop_n72373, l_index ->
          if (l_index < l_numberOfChildren) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            if (JR.call(l_node, :jm_getNodeType, []) != Node.jstatic_TEXT_NODE()) do
                JR.call(l_list, :jm_add, [l_node])
            end
            jloop_n72373.(jloop_n72373, JR.int32(l_index + 1))
          end
        end
        jloop_n72373.(jloop_n72373, 0))
        throw({:jreturn, l_list})
    end)
  end


  def jm_searchNodeList(this, p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    cond do
      JR.instance_of(p_nodeList, NodeList) -> jm_searchNodeList__LString_2LNodeList_2(this, p_nodeName, p_nodeList)
      true -> jm_searchNodeList__LString_2LBasicArrayList_2(this, p_nodeName, p_nodeList)
    end
  end

  # Java overload searchNodeList(String nodeName, BasicArrayList nodeList) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_searchNodeList__LString_2LNodeList_2(this, p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numberOfNodes = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n72692 = fn jloop_n72692, l_index ->
          if (l_index < l_numberOfNodes) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NodeName: " <> JR.str(JR.call(l_node, :jm_getNodeName, [])), this, "searchNodeList"])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [p_nodeName]) == 0) do
                throw({:jreturn, l_node})
            end
            jloop_n72692.(jloop_n72692, JR.int32(l_index + 1))
          end
        end
        jloop_n72692.(jloop_n72692, 0))
        throw({:jexception, JR.exception("Exception", JR.str(p_nodeName) <> " Node Not Found in search")})
    end)
  end

  def jm_searchNodeList__LString_2LBasicArrayList_2(this, p_nodeName, p_nodeList) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numberOfNodes = JR.call(p_nodeList, :jm_size, [])
        (jloop_n73098 = fn jloop_n73098, l_index ->
          if (l_index < l_numberOfNodes) do
            l_node = JR.call(p_nodeList, :jm_get, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NodeName: " <> JR.str(JR.call(l_node, :jm_getNodeName, [])), this, "searchNodeList"])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [p_nodeName]) == 0) do
                throw({:jreturn, l_node})
            end
            jloop_n73098.(jloop_n73098, JR.int32(l_index + 1))
          end
        end
        jloop_n73098.(jloop_n73098, 0))
        throw({:jexception, JR.exception("Exception", JR.str(p_nodeName) <> " Node Not Found in search")})
    end)
  end

end


