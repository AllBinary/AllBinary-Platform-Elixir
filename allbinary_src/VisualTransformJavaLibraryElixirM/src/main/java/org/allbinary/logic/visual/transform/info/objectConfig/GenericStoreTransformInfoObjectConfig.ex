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

defmodule GenericStoreTransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoObjectConfig
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_generate), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface)
        GenericStoreTransformInfoObjectConfig.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
    end)
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface, p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_document)
        GenericStoreTransformInfoObjectConfig.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_name, p_type)
        GenericStoreTransformInfoObjectConfig.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jm_generate(this, p_objectConfigDocument) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["TransformInfo: "])
            if (JR.call(this, :jm_getTransformInfoInterface, []) != nil) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])])
            else
                JR.call(l_stringBuffer, :jm_append, ["No Owner!?\#@"])
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "generate()"])
        end
        l_transformInfoHttpStoreInterface = JR.call(this, :jm_getTransformInfoInterface, [])
        l_objectConfigDocumentString = XmlDocumentHelper.jm_toString(p_objectConfigDocument)
        l_replaceHashMap = __MODULE__.jm_createReplaceHashMap(this, l_transformInfoHttpStoreInterface, l_objectConfigDocumentString)
        throw({:jreturn, __MODULE__.jm_generate(this, l_objectConfigDocumentString, l_replaceHashMap)})
    end)
  end


  def jm_createReplaceHashMap(this, p_transformInfoHttpStoreInterface, p_objectConfigDocumentString) when (is_binary(p_objectConfigDocumentString) or is_nil(p_objectConfigDocumentString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeName = JR.call(p_transformInfoHttpStoreInterface, :jm_getStoreName, [])
        l_hashMap = __MODULE__.jm_createHashMap(this, p_transformInfoHttpStoreInterface, p_objectConfigDocumentString)
        l_transformInfoObjectConfigData = TransformInfoObjectConfigData.jm_getInstance()
        JR.call(l_hashMap, :jm_put, [JR.str(JR.get(l_transformInfoObjectConfigData, :VARKEY)) <> JR.str(JR.get(StoreFrontData.jm_getInstance(), :NAME)), l_storeName])
        l_pageName = JR.call(TransformTemplateCustomizerUtil.jm_getInstance(), :jm_getPageNameHack, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []), l_storeName])
        JR.call(l_hashMap, :jm_put, [JR.str(JR.get(l_transformInfoObjectConfigData, :VARKEY)) <> JR.str(JR.get(TransformInfoData.jm_getInstance(), :PARTIAL)), l_pageName])
        throw({:jreturn, l_hashMap})
    end)
  end

  def jm_createReplaceHashMap(this, a1, a2), do: JR.scall(TransformInfoObjectConfig, :jm_createReplaceHashMap, [this, a1, a2])


  def jm_createHashMap(this, p_transformInfoHttpStoreInterface, p_objectConfigDocumentString) when (is_binary(p_objectConfigDocumentString) or is_nil(p_objectConfigDocumentString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_storeName = JR.call(p_transformInfoHttpStoreInterface, :jm_getStoreName, [])
        l_propertiesHashMap = JR.call(p_transformInfoHttpStoreInterface, :jm_getPropertiesHashMap, [])
        l_templateNameOverride = JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.call(l_propertiesHashMap, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :PARTIAL)])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["TemplateNameOverride: " <> JR.str(l_templateNameOverride), this, "generate()"])
        end
        l_templateNameStringBuffer = StringMaker.jnew()
        JR.call(l_templateNameStringBuffer, :jm_append, [l_storeName])
        JR.call(l_templateNameStringBuffer, :jm_append, [l_templateNameOverride])
        JR.call(l_templateNameStringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_templateNameStringBuffer, :jm_append, [RootTransformInfoData.jstatic_NAME()])
        l_templateNameKey = JR.str(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :VARKEY)) <> JR.str(JR.get(TransformInfoData.jm_getInstance(), :OWNER))
        if (JR.index_of(p_objectConfigDocumentString, l_templateNameKey) != -1) do
            l_templateInterface = JR.call(TransformTemplateFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(l_templateNameStringBuffer, :jm_toString, []), JR.call(p_transformInfoHttpStoreInterface, :jm_getPropertiesHashMap, []), JR.call(p_transformInfoHttpStoreInterface, :jm_getPageContext, [])])
            l_selectedTemplate = JR.call(l_templateInterface, :jm_getName, [])
            JR.call(l_hashMap, :jm_put, [l_templateNameKey, l_selectedTemplate])
        end
        throw({:jreturn, l_hashMap})
    end)
  end

  def jm_createHashMap(this, a1, a2), do: JR.scall(TransformInfoObjectConfig, :jm_createHashMap, [this, a1, a2])


  def jm_generate(this, p_objectConfigDocumentString, p_hashMap) when (is_binary(p_objectConfigDocumentString) or is_nil(p_objectConfigDocumentString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_replace = Replace.jnew(p_hashMap)
        l_newObjectConfigDocument = DomDocumentHelper.jm_create(JR.call(l_replace, :jm_all, [p_objectConfigDocumentString]))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Final ObjectConfig: " <> JR.str(XmlDocumentHelper.jm_toString(l_newObjectConfigDocument)), this, "generate()"])
        end
        throw({:jreturn, l_newObjectConfigDocument})
    end)
  end

  def jm_generate(this, a1, a2), do: JR.scall(TransformInfoObjectConfig, :jm_generate, [this, a1, a2])
end


