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
# package views.business.context.modules.storefront.customizer.template.objectConfig

defmodule NoTemplateTransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoObjectConfig
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_generate), do: Document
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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface)
        NoTemplateTransformInfoObjectConfig.jinitfields(this)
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
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_document)
        NoTemplateTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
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
        TransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_name, p_type)
        NoTemplateTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jm_generate(this, p_objectConfigDocument) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_docString = XmlDocumentHelper.jm_toString(p_objectConfigDocument)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Initial ObjectConfig: " <> JR.str(l_docString), this, "generate()"])
        end
        l_storeName = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])
        l_viewName = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_VARKEY = JR.get(TransformInfoObjectConfigData.jm_getInstance(), :VARKEY)
        JR.call(l_hashMap, :jm_put, [JR.str(l_VARKEY) <> JR.str(JR.get(StoreFrontData.jm_getInstance(), :NAME)), l_storeName])
        JR.call(l_hashMap, :jm_put, [JR.str(l_VARKEY) <> JR.str(JR.get(TransformInfoData.jm_getInstance(), :OWNER)), l_viewName])
        l_pageName = JR.call(TransformTemplateCustomizerUtil.jm_getInstance(), :jm_getPageNameHack, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []), JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])])
        JR.call(l_hashMap, :jm_put, [JR.str(l_VARKEY) <> JR.str(JR.get(TransformInfoData.jm_getInstance(), :PARTIAL)), l_pageName])
        l_replace = Replace.jnew(l_hashMap)
        l_newObjectConfigDocument = DomDocumentHelper.jm_create(JR.call(l_replace, :jm_all, [l_docString]))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Final ObjectConfig: " <> JR.str(XmlDocumentHelper.jm_toString(l_newObjectConfigDocument)), this, "generate()"])
        end
        throw({:jreturn, l_newObjectConfigDocument})
    end)
  end
end


