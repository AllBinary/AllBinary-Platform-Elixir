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
# package org.allbinary.logic.communication.http.request

#containing string values and other hashmaps of the like
defmodule NameSpaceRequestParams do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RequestParams
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RequestParams.jinit(this)
        NameSpaceRequestParams.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Constructing empty", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jnew(p_httpServletRequest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_httpServletRequest)
    this
  end

  def jinit(this, p_httpServletRequest) do
    cond do
      JR.instance_of(p_httpServletRequest, HttpServletRequest) -> jctor_N72515(this, p_httpServletRequest)
      true -> jctor_N72687(this, p_httpServletRequest)
    end
  end
  def jctors_1(), do: [{:jctor_N72515, [HttpServletRequest]}, {:jctor_N72687, [PageContext]}]


  def jctor_N72515(this, p_httpServletRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RequestParams.jinit(this, p_httpServletRequest)
        NameSpaceRequestParams.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Constructing from HttpServletRequest", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end

  def jctor_N72687(this, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RequestParams.jinit(this, p_pageContext)
        NameSpaceRequestParams.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Constructing from PageContext", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end



  def jm_createPackageNode(this, p_document, p_packageName, p_packagePropertiesHashMap) when (is_binary(p_packageName) or is_nil(p_packageName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [p_packageName])
        l_propertyKeySet = JR.call(p_packagePropertiesHashMap, :jm_keySet, [])
        l_propertyKeySetArray = JR.call(l_propertyKeySet, :jm_toArray, [])
        l_size = JR.alength(l_propertyKeySetArray)
        (jloop_n73083 = fn jloop_n73083, l_index ->
          if (l_index < l_size) do
            l_propertyName = JR.aget(l_propertyKeySetArray, l_index)
            l_propertyValue = JR.call(p_packagePropertiesHashMap, :jm_get, [l_propertyName])
            l_propertyNode = ModDomHelper.jm_createTextNode(p_document, l_propertyName, l_propertyValue)
            JR.call(l_node, :jm_appendChild, [l_propertyNode])
            jloop_n73083.(jloop_n73083, JR.int32(l_index + 1))
          end
        end
        jloop_n73083.(jloop_n73083, 0))
        throw({:jreturn, l_node})
    end)
  end

  def jm_createPackageNode(this, a1, a2, a3), do: JR.scall(RequestParams, :jm_createPackageNode, [this, a1, a2, a3])


  def jm_createPackageMultiNode(this, p_document, p_nameSpaceRequestParam, p_packageName, p_packagePropertiesHashMap) when (is_binary(p_packageName) or is_nil(p_packageName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_beginIndex = JR.index_of(p_packageName, ?[)
        l_indexValue = JR.substring(p_packageName, JR.int32(l_beginIndex + 1), JR.int32(JR.string_length(p_packageName) - 1))
        l_multiElementPackage = JR.substring(p_packageName, 0, l_beginIndex)
        JR.lset(f, :selectedValue, JR.call(p_nameSpaceRequestParam, :jm_getValue, []))
        l_propertyValue = JR.call(p_packagePropertiesHashMap, :jm_get, [DomData.jstatic_VALUE()])
        if (JR.call(l_propertyValue, :jm_compareTo, [NameSpaceRequestParamData.jstatic_VALUE()]) != 0) do
            JR.lset(f, :selectedValue, l_propertyValue)
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppending Multinode Element: " <> JR.str(l_multiElementPackage) <> "[" <> JR.str(l_indexValue) <> "] " <> JR.str(JR.lget(f, :selectedValue)), this, "createPackageMultiNode"])
        end
        l_nextNode = ModDomHelper.jm_createNameValueNodes(p_document, l_multiElementPackage, JR.lget(f, :selectedValue))
        l_indexNode = ModDomHelper.jm_createTextNode(p_document, DomData.jstatic_INDEX(), l_indexValue)
        JR.call(l_nextNode, :jm_appendChild, [l_indexNode])
        throw({:jreturn, l_nextNode})
    end)
  end

  def jm_createPackageMultiNode(this, a1, a2, a3, a4), do: JR.scall(RequestParams, :jm_createPackageMultiNode, [this, a1, a2, a3, a4])


  def jm_getRootNode(this, p_rootElementPackage, p_packagePropertiesHashMap, p_document) when (is_binary(p_rootElementPackage) or is_nil(p_rootElementPackage)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rootNode = DomSearchHelper.jm_getNodeNoThrow(p_rootElementPackage, JR.call(p_document, :jm_getChildNodes, []))
        if (l_rootNode == nil) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppending Document Root: " <> "\nElementName: " <> JR.str(p_rootElementPackage) <> "\nProperties: " <> JR.str(JR.call(p_packagePropertiesHashMap, :jm_toString, [])), this, "getRootNode"])
            end
            l_node = __MODULE__.jm_createPackageNode(this, p_document, p_rootElementPackage, p_packagePropertiesHashMap)
            JR.call(p_document, :jm_appendChild, [l_node])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppended Document Created: " <> JR.str(XmlDocumentHelper.jm_toString(p_document)), this, "getRootNode"])
            end
            throw({:jreturn, l_node})
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["\nUsing Existing Root Node", this, "getRootNode"])
            end
            throw({:jreturn, l_rootNode})
        end
    end)
  end

  def jm_getRootNode(this, a1, a2, a3), do: JR.scall(RequestParams, :jm_getRootNode, [this, a1, a2, a3])


  def jm_addNewProperties(this, p_document, p_node, p_nextPackagePropertiesHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["\nAdding Any New Properties: "]), :jm_append, [JR.call(p_nextPackagePropertiesHashMap, :jm_toString, [])]), :jm_append, ["\nto node: "]), :jm_append, [JR.call(p_node, :jm_getNodeName, [])]), :jm_toString, []), this, "addNewProperties"])
        end
        l_propertyNameSet = JR.call(p_nextPackagePropertiesHashMap, :jm_keySet, [])
        l_propertyNameSetArray = JR.call(l_propertyNameSet, :jm_toArray, [])
        l_size = JR.alength(l_propertyNameSetArray)
        (jloop_n75404 = fn jloop_n75404, l_index ->
          if (l_index < l_size) do
            l_nextPropertyName = JR.aget(l_propertyNameSetArray, l_index)
            l_propertyValue = JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.call(p_nextPackagePropertiesHashMap, :jm_get, [l_nextPropertyName])])
            l_valueNode = DomSearchHelper.jm_getNodeNoThrow(l_nextPropertyName, JR.call(p_node, :jm_getChildNodes, []))
            if (l_valueNode != nil) do
                l_existingElementNodeTextNodeValue = DomNodeHelper.jm_getTextNodeValue(l_valueNode)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["\nIf property: \"" <> JR.str(l_nextPropertyName) <> " is the same as:\n" <> "Node: " <> JR.str(JR.call(p_node, :jm_getNodeName, [])) <> " then: " <> JR.str(l_propertyValue) <> "==" <> JR.str(l_existingElementNodeTextNodeValue), this, "addNewProperties"])
                end
                if (JR.call(l_propertyValue, :jm_compareTo, [l_existingElementNodeTextNodeValue]) != 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties"])
                    end
                    throw({:jexception, JR.exception("Exception", "Property Modifications Should Not Occur")})
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding a new Property: " <> JR.str(l_nextPropertyName) <> "=" <> JR.str(l_propertyValue), this, "addNewProperties"])
                end
                l_newPropertyNode = ModDomHelper.jm_createTextNode(p_document, l_nextPropertyName, l_propertyValue)
                JR.call(p_node, :jm_appendChild, [l_newPropertyNode])
            end
            jloop_n75404.(jloop_n75404, JR.int32(l_index + 1))
          end
        end
        jloop_n75404.(jloop_n75404, 0))
        throw({:jreturn, p_node})
    end)
  end


  def jm_isElementValueTextNodeEqual(this, p_nextPackagePropertiesHashMap, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nComparing the value property in: " <> JR.str(JR.call(p_nextPackagePropertiesHashMap, :jm_toString, [])) <> "\nto node child leaves of node: " <> JR.str(JR.call(p_node, :jm_getNodeName, [])), this, "isElementValueTextNodeEqual"])
        end
        l_propertyValue = JR.call(p_nextPackagePropertiesHashMap, :jm_get, [DomData.jstatic_VALUE()])
        l_valueNode = DomSearchHelper.jm_getNodeNoThrow(DomData.jstatic_VALUE(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_valueNode != nil) do
            l_existingElementNodeTextNodeValue = DomNodeHelper.jm_getTextNodeValue(l_valueNode)
            if (JR.call(l_propertyValue, :jm_compareTo, [l_existingElementNodeTextNodeValue]) == 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Value Node is the same", this, "isElementValueTextNodeEqual"])
                end
                throw({:jreturn, true})
            end
        else
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isElementValueTextNodeUnique(this, p_nextPackagePropertiesHashMap, p_elementNodeVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nComparing Properties of: " <> JR.str(JR.call(p_elementNodeVector, :jm_size, [])) <> " Nodes", this, "isElementValueTextNodeUnique"])
        end
        l_size = JR.call(p_elementNodeVector, :jm_size, [])
        (jloop_n77331 = fn jloop_n77331, l_index ->
          if (l_index < l_size) do
            l_existingElementNode = JR.call(p_elementNodeVector, :jm_get, [l_index])
            if __MODULE__.jm_isElementValueTextNodeEqual(this, p_nextPackagePropertiesHashMap, l_existingElementNode) do
                throw({:jreturn, l_index})
            end
            jloop_n77331.(jloop_n77331, JR.int32(l_index + 1))
          end
        end
        jloop_n77331.(jloop_n77331, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_addChildren(this, p_document, p_rootNode, p_nameSpaceRequestParam) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :node, p_rootNode)
        l_packageVector = JR.call(p_nameSpaceRequestParam, :jm_getPackages, [])
        l_size = JR.call(l_packageVector, :jm_size, [])
        (jloop_n77750 = fn jloop_n77750, l_index ->
          if (l_index < l_size) do
            l_nextPackageName = JR.call(l_packageVector, :jm_get, [l_index])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["\nTrying to Add Child to Node: "]), :jm_append, [JR.call(JR.lget(f, :node), :jm_getNodeName, [])]), :jm_append, ["\nwith new PackageName: "]), :jm_append, [l_nextPackageName]), :jm_toString, []), this, "addChildren"])
            end
            l_nextPackagePropertiesHashMap = JR.call(p_nameSpaceRequestParam, :jm_getPackageProperties, [l_index])
            l_elementNodeVector = DomSearchHelper.jm_getAllNodesNoThrow(l_nextPackageName, JR.call(JR.lget(f, :node), :jm_getChildNodes, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["\nDocument Contains " <> JR.str(JR.call(l_elementNodeVector, :jm_size, [])) <> " Node(s) With Same Name", this, "addChildren"])
            end
            l_isElementValueTextNodeUniqueIndex = __MODULE__.jm_isElementValueTextNodeUnique(this, l_nextPackagePropertiesHashMap, l_elementNodeVector)
            if ((((JR.call(l_elementNodeVector, :jm_size, []) == 0) || (l_isElementValueTextNodeUniqueIndex == -1))) && !String.ends_with?(l_nextPackageName, JR.get(CommonSeps.jm_getInstance(), :BRACKET_CLOSE))) do
                JR.lset(f, :nextNode, __MODULE__.jm_createPackageNode(this, p_document, l_nextPackageName, l_nextPackagePropertiesHashMap))
                JR.call(JR.lget(f, :node), :jm_appendChild, [JR.lget(f, :nextNode)])
                JR.lset(f, :node, JR.lget(f, :nextNode))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppended Package: " <> JR.str(JR.call(JR.lget(f, :node), :jm_getNodeName, [])), this, "addChildren"])
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppended Document Created: " <> JR.str(XmlDocumentHelper.jm_toString(p_document)), this, "addChildren"])
                end
            else
                if String.ends_with?(l_nextPackageName, JR.get(CommonSeps.jm_getInstance(), :BRACKET_CLOSE)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Package is MultiNode: just append", this, "addChildren"])
                end
                JR.lset(f, :nextNode, __MODULE__.jm_createPackageMultiNode(this, p_document, p_nameSpaceRequestParam, l_nextPackageName, l_nextPackagePropertiesHashMap))
                JR.call(JR.lget(f, :node), :jm_appendChild, [JR.lget(f, :nextNode)])
                JR.lset(f, :node, JR.lget(f, :nextNode))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["\nAppended Multinode Element: " <> JR.str(XmlDocumentHelper.jm_toString(p_document)), this, "addChildren"])
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren"])
                end
                l_nodeNameDuplicateNode = JR.call(l_elementNodeVector, :jm_get, [l_isElementValueTextNodeUniqueIndex])
                JR.lset(f, :node, __MODULE__.jm_addNewProperties(this, p_document, l_nodeNameDuplicateNode, l_nextPackagePropertiesHashMap))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["\nDuplicate Node Found: Moving to next child ^", this, "addChildre"])
                end
            end
            end
            jloop_n77750.(jloop_n77750, JR.int32(l_index + 1))
          end
        end
        jloop_n77750.(jloop_n77750, 1))
        throw({:jreturn, p_document})
    end)
  end


  def jm_addNameSpace(this, p_key, p_value, p_document) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["NameSpace key: "]), :jm_append, [p_key]), :jm_append, [" Value: "]), :jm_append, [p_value]), :jm_toString, []), this, "addNameSpace"])
        end
        l_nameSpaceRequestParam = NameSpaceRequestParam.jnew(p_key, p_value)
        l_packageVector = JR.call(l_nameSpaceRequestParam, :jm_getPackages, [])
        l_size = JR.call(l_packageVector, :jm_size, [])
        (jloop_n80031 = fn jloop_n80031, l_index ->
          if (l_index < l_size) do
            l_packageName = JR.call(l_packageVector, :jm_get, [l_index])
            l_packagePropertiesHashMap = JR.call(l_nameSpaceRequestParam, :jm_getPackageProperties, [JR.call(l_packageVector, :jm_indexOf, [l_packageName])])
            l_rootNode = __MODULE__.jm_getRootNode(this, l_packageName, l_packagePropertiesHashMap, p_document)
            if (l_index < JR.int32(l_size - 1)) do
                throw({:jreturn, __MODULE__.jm_addChildren(this, p_document, l_rootNode, l_nameSpaceRequestParam)})
            end
            jloop_n80031.(jloop_n80031, JR.int32(l_index + 1))
          end
        end
        jloop_n80031.(jloop_n80031, 0))
        throw({:jreturn, p_document})
    end)
  end

  def jm_addNameSpace(this, a1, a2, a3), do: JR.scall(RequestParams, :jm_addNameSpace, [this, a1, a2, a3])


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :document, DomDocumentHelper.jm_create())
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_keys = JR.call(JR.call(this, :jm_getMap, []), :jm_keySet, [])
        l_keyArray = JR.call(l_keys, :jm_toArray, [])
        l_keySize = JR.alength(l_keyArray)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NameSpace Request Size: " <> JR.str(JR.call(l_keys, :jm_size, [])), this, "toHashMap"])
        end
        (jloop_n80890 = fn jloop_n80890, l_i ->
          if (l_i < l_keySize) do
            l_key = JR.aget(l_keyArray, l_i)
            l_anyType = JR.call(JR.call(this, :jm_getMap, []), :jm_get, [l_key])
            l_className = JR.class_name(l_anyType)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Request Param Class: " <> JR.str(l_className), this, "toHashMap"])
            end
            if JR.instance_of(JR.call(JR.call(this, :jm_getMap, []), :jm_get, [l_key]), String) do
                l_value = JR.call(JR.call(this, :jm_getMap, []), :jm_get, [l_key])
                if (JR.index_of(l_key, NameSpaceRequestParamData.jstatic_NAME()) < 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Not NameSpace key: " <> JR.str(l_key) <> " Value: " <> JR.str(l_value), this, "toHashMap()"])
                    end
                    JR.call(l_hashMap, :jm_put, [JR.new_string(l_key), JR.new_string(l_value)])
                else
                    JR.lset(f, :document, __MODULE__.jm_addNameSpace(this, JR.new_string(l_key), JR.new_string(l_value), JR.lget(f, :document)))
                end
            else
                if JR.instance_of(JR.call(JR.call(this, :jm_getMap, []), :jm_get, [l_key]), JArray) do
                l_values = JR.call(JR.call(this, :jm_getMap, []), :jm_get, [l_key])
                if (JR.index_of(l_key, NameSpaceRequestParamData.jstatic_NAME()) < 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Not NameSpace key: " <> JR.str(l_key) <> " Value: " <> JR.str(JR.aget(l_values, 0)), this, "toHashMap()"])
                    end
                    JR.call(l_hashMap, :jm_put, [JR.new_string(l_key), JR.new_string(JR.aget(l_values, 0))])
                else
                    JR.lset(f, :document, __MODULE__.jm_addNameSpace(this, JR.new_string(l_key), JR.new_string(JR.aget(l_values, 0)), JR.lget(f, :document)))
                end
            end
            end
            jloop_n80890.(jloop_n80890, JR.int32(l_i + 1))
          end
        end
        jloop_n80890.(jloop_n80890, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["NameSpaceRequestParams: " <> JR.str(JR.call(JR.call(this, :jm_getMap, []), :jm_toString, [])) <> "\ntoHashMap(): " <> JR.str(JR.call(l_hashMap, :jm_toString, [])) <> "\nDocument Created: " <> JR.str(XmlDocumentHelper.jm_toString(JR.lget(f, :document))), this, "toHashMap()"])
        end
        JR.call(l_hashMap, :jm_put, [NameSpaceRequestParamData.jstatic_DOCUMENT(), JR.lget(f, :document)])
        throw({:jreturn, l_hashMap})
    end)
  end
end


