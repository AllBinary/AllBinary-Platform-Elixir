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
# package views.business.context.modules.storefront.customizer.generic.page

defmodule PageValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PageView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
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
        PageView.jinit(this, p_transformInfoInterface)
        PageValidationView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "PageViewValidation()"])
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :isValid, true)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
            l_pageObjectConfigInterface = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, [])
            l_allViewsToBeModifiedVector = JR.call(l_pageObjectConfigInterface, :jm_getGroupTransforms, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Views To Be Modified: " <> JR.str(JR.call(l_allViewsToBeModifiedVector, :jm_size, [])), this, "get(transformInfoInterface)"])
            end
            l_size = JR.call(l_allViewsToBeModifiedVector, :jm_size, [])
            (jloop_n77230 = fn jloop_n77230, l_index ->
              if (l_index < l_size) do
                l_transformInfoInterface = JR.call(l_allViewsToBeModifiedVector, :jm_get, [l_index])
                l_viewNameOfViewToBeModified = JR.call(l_transformInfoInterface, :jm_getName, [])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" is modifying view: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_viewNameOfViewToBeModified])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "insert()"])
                end
                l_httpTransformInfoInterface = JR.call(this, :jm_getTransformInfoInterface, [])
                l_specifiedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewNameOfViewToBeModified, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" is adding data to view: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_viewNameOfViewToBeModified])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "insert()"])
                end
                l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
                l_title = JR.call(JR.call(l_specifiedTransformInfoInterface, :jm_getName, []), :jm_substring, [JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, []), :jm_length, [])])
                if (JR.call(l_title, :jm_compareTo, ["index"]) == 0) do
                    JR.call(l_hashMap, :jm_put, [JR.get(TitleData.jm_getInstance(), :TEXT), JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])) <> " - Home Page"])
                else
                    JR.call(l_hashMap, :jm_put, [JR.get(TitleData.jm_getInstance(), :TEXT), JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])) <> " -" <> JR.str(l_title)])
                end
                l_pageValidation = PageValidation.jnew(l_hashMap)
                if (JR.call(l_pageValidation, :jm_isValid, []) == false) do
                    JR.lset(f, :isValid, false)
                end
                if (JR.lget(f, :isValid) == true) do
                    l_document = DomDocumentHelper.jm_create()
                    JR.call(l_document, :jm_appendChild, [JR.call(l_pageValidation, :jm_toXmlNode, [l_document])])
                    l_documentString = XmlDocumentHelper.jm_toString(l_document)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_viewNameOfViewToBeModified])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" is changing data in "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(l_specifiedTransformInfoInterface, :jm_getDataFilePath, []), :jm_toString, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to the following data:\n"])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_documentString])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    JR.call(CustomizerUtil.jm_getInstance(), :jm_write, [l_specifiedTransformInfoInterface, l_documentString])
                end
                jloop_n77230.(jloop_n77230, JR.int32(l_index + 1))
              end
            end
            jloop_n77230.(jloop_n77230, 0))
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
            l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
            l_objectConfig = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, [])
            l_httpTransformInfoInterface = JR.call(this, :jm_getTransformInfoInterface, [])
            l_allViewsToBeModifiedVector = JR.call(l_objectConfig, :jm_getGroupTransforms, [])
            l_size = JR.call(l_allViewsToBeModifiedVector, :jm_size, [])
            (jloop_n79588 = fn jloop_n79588, l_index ->
              if (l_index < l_size) do
                l_transformInfoInterface = JR.call(l_allViewsToBeModifiedVector, :jm_get, [l_index])
                l_viewNameOfViewToBeModified = JR.call(l_transformInfoInterface, :jm_getName, [])
                l_specifiedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewNameOfViewToBeModified, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
                l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
                l_title = JR.call(JR.call(l_specifiedTransformInfoInterface, :jm_getName, []), :jm_substring, [JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, []), :jm_length, [])])
                if (JR.call(l_title, :jm_compareTo, ["index"]) == 0) do
                    JR.call(l_hashMap, :jm_put, [JR.get(TitleData.jm_getInstance(), :TEXT), JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])) <> " - Home Page"])
                else
                    JR.call(l_hashMap, :jm_put, [JR.get(TitleData.jm_getInstance(), :TEXT), JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])) <> " -" <> JR.str(l_title)])
                end
                l_pageValidation = PageValidation.jnew(l_hashMap)
                if (JR.call(l_pageValidation, :jm_isValid, []) == false) do
                    JR.call(l_stringBuffer, :jm_append, ["TransformInfo Name for PageValidation:" <> JR.str(JR.call(l_specifiedTransformInfoInterface, :jm_getName, []))])
                    JR.call(l_stringBuffer, :jm_append, ["PageValidation:" <> JR.str(l_hashMap)])
                    JR.call(l_stringBuffer, :jm_append, ["PageValidation Info:" <> JR.str(JR.call(l_pageValidation, :jm_validationInfo, []))])
                end
                jloop_n79588.(jloop_n79588, JR.int32(l_index + 1))
              end
            end
            jloop_n79588.(jloop_n79588, 0))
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
            throw({:jreturn, "An auto generated page name was invalid."})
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


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(PageView, :jm_getTransformInfoInterface, [this])
  end
end


