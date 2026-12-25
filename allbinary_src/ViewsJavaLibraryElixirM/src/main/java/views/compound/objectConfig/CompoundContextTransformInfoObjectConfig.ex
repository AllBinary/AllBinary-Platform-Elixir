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
# package views.compound.objectConfig

defmodule CompoundContextTransformInfoObjectConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GenericStoreTransformInfoObjectConfig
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


  def jnew(p_abeClientInformation, p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface)
        CompoundContextTransformInfoObjectConfig.jinitfields(this)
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
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface, p_document)
        CompoundContextTransformInfoObjectConfig.jinitfields(this)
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
        GenericStoreTransformInfoObjectConfig.jinit(this, p_abeClientInformation, p_transformInfoInterface, p_name, p_type)
        CompoundContextTransformInfoObjectConfig.jinitfields(this)
        JR.call(this, :jm_setDocument, [JR.call(this, :jm_generate, [JR.call(this, :jm_toXmlDoc, [])])])
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_storeName = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])
        l_httpTransformInfoInterface = JR.call(this, :jm_getTransformInfoInterface, [])
        l_templateNameOverride = JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :PARTIAL)])])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [l_storeName])
        JR.call(l_stringBuffer, :jm_append, [l_templateNameOverride])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [RootTransformInfoData.jstatic_NAME()])
        l_rootComponentInterface = JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(l_stringBuffer, :jm_toString, []), JR.call(this, :jm_getTransformInfoInterface, [])])
        l_viewVector = JR.call(this, :jm_getTransformDomNodes, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Root View Called with: " <> JR.str(JR.call(l_viewVector, :jm_size, [])), this, "get(transformInfoInterface)"])
        end
        JR.lset(f, :rootView, JR.call(l_rootComponentInterface, :jm_view, []))
        l_startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA["
        l_endXMLHeader = "]]></xsl:text>"
        l_size = JR.call(l_viewVector, :jm_size, [])
        (jloop_n75162 = fn jloop_n75162, l_index ->
          if (l_index < l_size) do
            l_objectConfigTransformInfoDomNode = JR.call(l_viewVector, :jm_get, [l_index])
            l_templateKey = JR.call(l_objectConfigTransformInfoDomNode, :jm_getReplaceKey, [])
            l_componentInterface = JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(JR.call(l_objectConfigTransformInfoDomNode, :jm_getTransformInfoInterface, []), :jm_getName, []), JR.call(this, :jm_getTransformInfoInterface, [])])
            JR.lset(f, :replacementViewString, JR.call(l_componentInterface, :jm_view, []))
            JR.lset(f, :replacementViewString, DocumentToNode.jm_convertDocumentToNodeString(JR.lget(f, :replacementViewString)))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_startXMLHeader])
            JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :replacementViewString)])
            JR.call(l_stringBuffer, :jm_append, [l_endXMLHeader])
            l_templateValue = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Replacing: "])
                JR.call(l_stringBuffer, :jm_append, [l_templateKey])
                JR.call(l_stringBuffer, :jm_append, [" with "])
                JR.call(l_stringBuffer, :jm_append, [l_templateValue])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "get()"])
            end
            l_replace = Replace.jnew(l_templateKey, l_templateValue)
            JR.lset(f, :rootView, JR.call(l_replace, :jm_all, [JR.lget(f, :rootView)]))
            jloop_n75162.(jloop_n75162, JR.int32(l_index + 1))
          end
        end
        jloop_n75162.(jloop_n75162, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["End: Result of a compound view: " <> JR.str(JR.lget(f, :rootView)), this, "get()"])
        end
        throw({:jreturn, JR.lget(f, :rootView)})
    end)
  end


  def jm_createInputStream(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_completeTemplateViewBytes = JR.call(JR.call(this, :jm_get, []), :jm_getBytes, [])
        l_bais = ByteArrayInputStream.jnew(l_completeTemplateViewBytes)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Template: " <> JR.str(JR.new_string(l_completeTemplateViewBytes)), this, "createInputStream()"])
        end
        throw({:jreturn, l_bais})
    end)
  end
end


