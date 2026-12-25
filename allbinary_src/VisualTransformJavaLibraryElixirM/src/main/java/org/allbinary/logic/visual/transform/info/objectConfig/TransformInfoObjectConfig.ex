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
# package org.allbinary.logic.visual.transform.info.objectConfig

defmodule TransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInfoObjectConfigInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDocument), do: Document
  def jparam_type(:jm_containsView), do: TransformInfoInterface
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_getNodeVector), do: String
  def jparam_type(:jm_getTransformDomNodes), do: String
  def jparam_type(:jm_getTransforms), do: String
  def jparam_type(:jm_getTransformsGroup), do: String
  def jparam_type(:jm_setOutputTypeName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :ownerTransformInfoInterface, nil)
    JR.put(this, :document, nil)
    JR.put(this, :outputTypeName, nil)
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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownerTransformInfoInterface, p_transformInfoInterface)
        __MODULE__.jm_createDocument(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["TransformInfo: "])
            if (JR.get(this, :ownerTransformInfoInterface) != nil) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :ownerTransformInfoInterface), :jm_getName, [])])
            else
                JR.call(l_stringBuffer, :jm_append, ["No Owner!?\#@"])
            end
            JR.call(l_stringBuffer, :jm_append, ["\nConstructed with document: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "Constructor(TransformInfoInterface)"])
        end
    end)
  end


  def jnew(p_transformInfoInterface, p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_document)
    this
  end

  def jinit(this, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownerTransformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :document, p_document)
        l_node = DomSearchHelper.jm_getNodeNoThrow(JR.get(OutputTypeData.jm_getInstance(), :NAME), JR.call(__MODULE__.jm_getRootNode(this), :jm_getChildNodes, []))
        if (l_node != nil) do
            JR.call(this, :jm_setOutputTypeName, [DomNodeHelper.jm_getTextNodeValue(l_node)])
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["TransformInfo: "])
            if (JR.get(this, :ownerTransformInfoInterface) != nil) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :ownerTransformInfoInterface), :jm_getName, [])])
            else
                JR.call(l_stringBuffer, :jm_append, ["No Owner!?\#@"])
            end
            JR.call(l_stringBuffer, :jm_append, ["\nConstructed with document: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "Constructor(TransformInfoInterface, Document)"])
        end
    end)
  end


  def jnew(p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_name, p_type)
    this
  end

  def jinit(this, p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownerTransformInfoInterface, p_transformInfoInterface)
        __MODULE__.jm_createDocument(this)
        l_configNameAttr = JR.call(JR.get(this, :document), :jm_createAttribute, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)])
        JR.call(l_configNameAttr, :jm_setValue, [p_name])
        l_objectConfigNode = JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
        JR.call(l_objectConfigNode, :jm_appendChild, [l_configNameAttr])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["TransformInfo: "])
            if (JR.get(this, :ownerTransformInfoInterface) != nil) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :ownerTransformInfoInterface), :jm_getName, [])])
            else
                JR.call(l_stringBuffer, :jm_append, ["No Owner!?\#@"])
            end
            JR.call(l_stringBuffer, :jm_append, ["\nConstructed with document: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "Constructor(TransformInfoInterface, name, type)"])
        end
    end)
  end


  def jm_createDocument(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :document, DomDocumentHelper.jm_create())
        l_objectConfigNode = JR.call(JR.get(this, :document), :jm_createElement, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)])
        JR.call(JR.get(this, :document), :jm_appendChild, [l_objectConfigNode])
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :ownerTransformInfoInterface)
  end


  def jm_toXmlDoc(this) do
    _ = this
    JR.get(this, :document)
  end


  def jm_setDocument(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :document, p_document)
    end)
  end


  def jm_containsView(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_objectConfigNode = JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
        l_viewNodeList = JR.call(l_objectConfigNode, :jm_getChildNodes, [])
        l_numberOfViews = JR.call(l_viewNodeList, :jm_getLength, [])
        (jloop_n74340 = fn jloop_n74340, l_index ->
          if (l_index < l_numberOfViews) do
            l_viewNode = JR.call(l_viewNodeList, :jm_item, [l_index])
            l_viewAttributes = JR.call(l_viewNode, :jm_getAttributes, [])
            l_attrNode = JR.call(l_viewAttributes, :jm_getNamedItem, [JR.get(TransformInfoData.jm_getInstance(), :NAME)])
            if (JR.call(JR.call(p_transformInfoInterface, :jm_getName, []), :jm_compareTo, [JR.call(l_attrNode, :jm_getValue, [])]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n74340.(jloop_n74340, JR.int32(l_index + 1))
          end
        end
        jloop_n74340.(jloop_n74340, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_getTemplateAttributes(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_componentNode = JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
        throw({:jreturn, JR.call(l_componentNode, :jm_getAttributes, [])})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_attrNode = JR.call(__MODULE__.jm_getTemplateAttributes(this), :jm_getNamedItem, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)])
        throw({:jreturn, JR.call(l_attrNode, :jm_getValue, [])})
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_attrNode = JR.call(__MODULE__.jm_getTemplateAttributes(this), :jm_getNamedItem, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)])
        JR.call(l_attrNode, :jm_setValue, [p_name])
    end)
  end


  def jm_getNodeVector(this, p_nodeName) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_componentsNodeList = JR.call(JR.get(this, :document), :jm_getElementsByTagName, [p_nodeName])
        if ((l_componentsNodeList != nil) && (JR.call(l_componentsNodeList, :jm_getLength, []) > 0)) do
            l_viewNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(TransformInfoData.jm_getInstance(), :NAME), JR.call(JR.call(l_componentsNodeList, :jm_item, [0]), :jm_getChildNodes, []))
            l_numberOfViews = JR.call(l_viewNodeVector, :jm_size, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Number Of "])
                JR.call(l_stringBuffer, :jm_append, [p_nodeName])
                JR.call(l_stringBuffer, :jm_append, [" Nodes: "])
                JR.call(l_stringBuffer, :jm_appendint, [l_numberOfViews])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getNodeVector(nodename)"])
            end
            throw({:jreturn, l_viewNodeVector})
        end
        throw({:jreturn, BasicArrayListD.jnew()})
    end)
  end


  def jm_getTransformDomNodes(this, p_nodeName) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewVector = BasicArrayListD.jnew()
        l_viewNodeVector = __MODULE__.jm_getNodeVector(this, p_nodeName)
        l_size = JR.call(l_viewNodeVector, :jm_size, [])
        (jloop_n75932 = fn jloop_n75932, l_index ->
          if (l_index < l_size) do
            l_viewNode = JR.call(l_viewNodeVector, :jm_get, [l_index])
            JR.call(l_viewVector, :jm_add, [TransformInfoDomNode.jnew(l_viewNode)])
            jloop_n75932.(jloop_n75932, JR.int32(l_index + 1))
          end
        end
        jloop_n75932.(jloop_n75932, 0))
        throw({:jreturn, l_viewVector})
    end)
  end


  def jm_getTransforms(this, p_nodeName) when (is_binary(p_nodeName) or is_nil(p_nodeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewVector = BasicArrayListD.jnew()
        l_viewNodeVector = __MODULE__.jm_getNodeVector(this, p_nodeName)
        l_size = JR.call(l_viewNodeVector, :jm_size, [])
        (jloop_n76329 = fn jloop_n76329, l_index ->
          if (l_index < l_size) do
            l_viewNode = JR.call(l_viewNodeVector, :jm_get, [l_index])
            JR.call(l_viewVector, :jm_add, [JR.call(TransformInfoDomNode.jnew(l_viewNode), :jm_getTransformInfoInterface, [])])
            jloop_n76329.(jloop_n76329, JR.int32(l_index + 1))
          end
        end
        jloop_n76329.(jloop_n76329, 0))
        throw({:jreturn, l_viewVector})
    end)
  end


  def jm_getTransformsGroup(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Started: " <> JR.str(p_group), this, "getTransformsGroup()"])
        end
        l_viewVector = BasicArrayListD.jnew()
        l_GROUP = JR.get(TransformInfosData.jm_getInstance(), :GROUP)
        l_componentsNodeList = JR.call(JR.get(this, :document), :jm_getElementsByTagName, [l_GROUP])
        if ((l_componentsNodeList != nil) && (JR.call(l_componentsNodeList, :jm_getLength, []) > 0)) do
            JR.lset(f, :componentsNode, JR.call(l_componentsNodeList, :jm_item, [0]))
            l_length = JR.call(l_componentsNodeList, :jm_getLength, [])
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < l_length) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                l_node = JR.call(l_componentsNodeList, :jm_item, [JR.lget(f, :index)])
                l_attributes = JR.call(l_node, :jm_getAttributes, [])
                l_attrNode = JR.call(l_attributes, :jm_getNamedItem, [l_GROUP])
                l_value = JR.call(l_attrNode, :jm_getValue, [])
                if (JR.call(l_value, :jm_compareTo, [p_group]) == 0) do
                    JR.lset(f, :componentsNode, l_node)
                    throw(:jbreak)
                end
            end)
            l_viewNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(TransformInfoData.jm_getInstance(), :NAME), JR.call(JR.lget(f, :componentsNode), :jm_getChildNodes, []))
            l_numberOfViews = JR.call(l_viewNodeVector, :jm_size, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Nodes: " <> JR.str(l_numberOfViews), this, "getTransformsGroup()"])
            end
            l_size = JR.call(l_viewNodeVector, :jm_size, [])
            (jloop_n77820 = fn jloop_n77820, l_index ->
              if (l_index < l_size) do
                l_viewNode = JR.call(l_viewNodeVector, :jm_get, [l_index])
                JR.call(l_viewVector, :jm_add, [TransformInfoDomNode.jnew(l_viewNode)])
                jloop_n77820.(jloop_n77820, JR.int32(l_index + 1))
              end
            end
            jloop_n77820.(jloop_n77820, 0))
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                if (l_componentsNodeList == nil) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Nodes: NULL", this, "getTransformsGroup()"])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Nodes: 0", this, "getTransformsGroup()"])
                end
            end
        end
        throw({:jreturn, l_viewVector})
    end)
  end


  def jm_getTransformDomNodes(this) do
    _ = this
    __MODULE__.jm_getTransformDomNodes(this, JR.get(TransformInfosData.jm_getInstance(), :GROUP))
  end


  def jm_getTransforms(this) do
    _ = this
    JR.call(this, :jm_getTransforms, [JR.get(TransformInfosData.jm_getInstance(), :NAME)])
  end


  def jm_getGroupTransforms(this) do
    _ = this
    JR.call(this, :jm_getTransforms, [JR.get(TransformInfosData.jm_getInstance(), :GROUP)])
  end


  def jm_getParentTransforms(this) do
    _ = this
    JR.call(this, :jm_getTransforms, [JR.get(TransformInfoData.jm_getInstance(), :PARENT)])
  end


  def jm_getRootNode(this) do
    _ = this
    JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
  end


  def jm_setOutputTypeName(this, p_outputTypeName) when (is_binary(p_outputTypeName) or is_nil(p_outputTypeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :outputTypeName, p_outputTypeName)
    end)
  end


  def jm_getOutputTypeName(this) do
    _ = this
    JR.get(this, :outputTypeName)
  end


  def jm_getInputOutputTypeName(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = DomSearchHelper.jm_getNode(JR.get(InputOutputTypeData.jm_getInstance(), :NAME), JR.call(__MODULE__.jm_getRootNode(this), :jm_getChildNodes, []))
        throw({:jreturn, DomNodeHelper.jm_getTextNodeValue(l_node)})
    end)
  end


  def jm_getInputOutputTypeFile(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = DomSearchHelper.jm_getNode(JR.get(InputOutputTypeData.jm_getInstance(), :FILE), JR.call(__MODULE__.jm_getRootNode(this), :jm_getChildNodes, []))
        throw({:jreturn, DomNodeHelper.jm_getTextNodeValue(l_node)})
    end)
  end


  def jm_getImportUriPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = DomSearchHelper.jm_getNode(JR.get(XslData.jm_getInstance(), :ROOT_IMPORT_URI), JR.call(__MODULE__.jm_getRootNode(this), :jm_getChildNodes, []))
        throw({:jreturn, DomNodeHelper.jm_getTextNodeValue(l_node)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :document) != nil) do
                throw({:jreturn, XmlDocumentHelper.jm_toString(JR.get(this, :document))})
            else
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["DOM Document error", this, JR.get(JR.get(this, :commonStrings), :TOSTRING)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


