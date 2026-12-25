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

defmodule InsertTemplateCustomizerTransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NoTemplateTransformInfoObjectConfig
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: String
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
        NoTemplateTransformInfoObjectConfig.jinit(this, p_transformInfoInterface)
        InsertTemplateCustomizerTransformInfoObjectConfig.jinitfields(this)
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
        NoTemplateTransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_document)
        InsertTemplateCustomizerTransformInfoObjectConfig.jinitfields(this)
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
        NoTemplateTransformInfoObjectConfig.jinit(this, p_transformInfoInterface, p_name, p_type)
        InsertTemplateCustomizerTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jm_set(this, p_aParentViewName) when (is_binary(p_aParentViewName) or is_nil(p_aParentViewName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting: " <> JR.str(p_aParentViewName), this, "set()"])
        end
        l_document = JR.call(this, :jm_toXmlDoc, [])
        l_parentComponentsNodeList = JR.call(l_document, :jm_getElementsByTagName, [JR.get(TransformInfosData.jm_getInstance(), :NAME)])
        if ((l_parentComponentsNodeList != nil) && (JR.call(l_parentComponentsNodeList, :jm_getLength, []) > 0)) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Replacing", this, "set()"])
            end
            l_componentNode = JR.call(JR.call(JR.call(l_parentComponentsNodeList, :jm_item, [0]), :jm_getChildNodes, []), :jm_item, [0])
            if (l_componentNode != nil) do
                JR.call(l_document, :jm_removeChild, [l_componentNode])
            end
            JR.call(JR.call(l_parentComponentsNodeList, :jm_item, [0]), :jm_appendChild, [JR.call(TransformInfoDomNodeView.jnew(p_aParentViewName), :jm_toXmlNode, [l_document])])
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting", this, "set()"])
            end
            l_objectConfigNode = JR.call(JR.call(l_document, :jm_getElementsByTagName, [JR.get(TransformInfoObjectConfigData.jm_getInstance(), :NAME)]), :jm_item, [0])
            l_parentComponentsNode = JR.call(l_document, :jm_createElement, [JR.get(TransformInfosData.jm_getInstance(), :NAME)])
            JR.call(l_objectConfigNode, :jm_appendChild, [l_parentComponentsNode])
            l_transformInfoDomNodeView = TransformInfoDomNodeView.jnew(p_aParentViewName)
            JR.call(l_parentComponentsNode, :jm_appendChild, [JR.call(l_transformInfoDomNodeView, :jm_toXmlNode, [l_document])])
        end
    end)
  end

  def jm_set(this, a1), do: JR.scall(NoTemplateTransformInfoObjectConfig, :jm_set, [this, a1])
end


