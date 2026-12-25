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
# package views.business.context.modules.storefront.customizer.template

#Sets Template Type
defmodule InsertCustomizerValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :viewName, nil)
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
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        InsertCustomizerValidationView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        l_requestHashMap = JR.call(RequestParams.jnew(JR.call(this, :jm_getPageContext, [])), :jm_toHashMap, [])
        JR.rput(this, :viewName, JR.call(l_requestHashMap, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :NAME)]))
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Started Validation", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            JR.lset(f, :isValid, true)
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :viewName)]) do
                JR.lset(f, :isValid, false)
            else
                l_objectConfig = NoTemplateTransformInfoObjectConfig.jnew(JR.call(this, :jm_getTransformInfoInterface, []), JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toXmlDoc, []))
                l_componentVector = JR.call(l_objectConfig, :jm_getGroupTransforms, [])
                l_size = JR.call(l_componentVector, :jm_size, [])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Pointing "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(l_componentVector, :jm_size, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Components"])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                (jloop_n74865 = fn jloop_n74865, l_index ->
                  if (l_index < l_size) do
                    l_transformInfo = JR.call(l_componentVector, :jm_get, [l_index])
                    l_transformInfoName = JR.call(l_transformInfo, :jm_getName, [])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting Template Component with ViewName: " <> JR.str(l_transformInfoName), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    l_componentInterface = JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_transformInfoName, JR.call(this, :jm_getTransformInfoInterface, [])])
                    l_templateViewObjectConfig = InsertTemplateCustomizerTransformInfoObjectConfig.jnew(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), JR.call(JR.call(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toXmlDoc, []))
                    l_storeName = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])
                    l_endIndex = JR.int32(JR.index_of(JR.get(this, :viewName), l_storeName) + JR.string_length(l_storeName))
                    l_storePrepend = JR.substring(JR.get(this, :viewName), 0, l_endIndex)
                    l_viewNamePostfix = JR.substring(JR.get(this, :viewName), l_endIndex, JR.string_length(JR.get(this, :viewName)))
                    l_newViewNameStringBuffer = StringMaker.jnew()
                    JR.call(l_newViewNameStringBuffer, :jm_append, [l_storePrepend])
                    l_commonSeps = CommonSeps.jm_getInstance()
                    l_transformInfosData = TransformInfosData.jm_getInstance()
                    if (JR.index_of(l_transformInfoName, JR.get(l_transformInfosData, :SMALL_PREVIEW)) >= 0) do
                        JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
                        JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_transformInfosData, :SMALL_PREVIEW)])
                    else
                        if (JR.index_of(l_transformInfoName, JR.get(l_transformInfosData, :PREVIEW)) >= 0) do
                        JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
                        JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_transformInfosData, :PREVIEW)])
                    end
                    end
                    JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
                    JR.call(l_newViewNameStringBuffer, :jm_append, [l_viewNamePostfix])
                    if (JR.index_of(l_transformInfoName, GeneratorTransformInfoData.jstatic_NAME()) >= 0) do
                        JR.call(l_newViewNameStringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
                        JR.call(l_newViewNameStringBuffer, :jm_append, [GeneratorTransformInfoData.jstatic_NAME()])
                    end
                    l_newViewName = JR.call(l_newViewNameStringBuffer, :jm_toString, [])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Template Component: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_transformInfoName])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\n Now Pointing To View Name: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_newViewName])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    JR.call(l_templateViewObjectConfig, :jm_set, [l_newViewName])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Template Component: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_transformInfoName])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\n with ObjectConfig: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_templateViewObjectConfig, :jm_toString, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    JR.call(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), :jm_setObjectConfigInterface, [l_templateViewObjectConfig])
                    l_updatedTransformInfoHashMap = JR.call(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), :jm_toHashMap, [])
                    JR.call(TransformInfoEntityBuilder.jm_getInstance(), :jm_update, [l_updatedTransformInfoHashMap])
                    jloop_n74865.(jloop_n74865, JR.int32(l_index + 1))
                  end
                end
                jloop_n74865.(jloop_n74865, 0))
            end
            throw({:jreturn, JR.lget(f, :isValid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Error: Template Name Is Empty."])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Getting Validation Info"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    JR.call(ValidationOnlyTempUtil.jm_getInstance(), :jm_view, [this])
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(HttpStoreComponentView, :jm_getTransformInfoInterface, [this])
  end
end


