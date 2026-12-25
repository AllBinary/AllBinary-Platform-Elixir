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
# package views.business.context.modules.storefront.customizer

defmodule CustomizerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getTransformInfoObjectConfigComponentNodes), do: TransformInfoInterface
  def jparam_type(:jm_getTransformInfoObjectConfigGroupComponentNodes), do: TransformInfoInterface
  def jparam_type(:jm_getViewDataForComponentsInObjectConfig), do: TransformInfoInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CustomizerUtil.jnew()) end)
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
    CustomizerUtil.jstatic_instance()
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


  def jm_getTransformInfoInterfaceToCustomize(this, p_customizerTransformInfoInterface, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_customizerTransformInfoInterface, :jm_getName, [])), this, "getTransformInfoInterfaceToCustomize()"])
        end
        l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
        l_viewName = JR.call(p_transformInfoInterface, :jm_getName, [])
        l_httpTransformInfoInterface = p_customizerTransformInfoInterface
        l_customizedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewName, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
        throw({:jreturn, l_customizedTransformInfoInterface})
    end)
  end


  def jm_getTransformInfoObjectConfigComponentNodesToCustomize(this, p_customizerTransformInfoInterface, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_customizerTransformInfoInterface, :jm_getName, [])), this, "getTransformInfoObjectConfigComponentNodesToCustomize()"])
        end
        l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
        l_viewName = JR.call(p_transformInfoInterface, :jm_getName, [])
        l_httpTransformInfoInterface = p_customizerTransformInfoInterface
        l_customizedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewName, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
        throw({:jreturn, JR.call(this, :jm_getTransformInfoObjectConfigComponentNodes, [l_customizedTransformInfoInterface])})
    end)
  end


  def jm_getTransformInfoObjectConfigComponentNodes(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "getTransformInfoObjectConfigComponentNodes()"])
        end
        l_transformInfoObjectConfigInterface = JR.call(p_transformInfoInterface, :jm_getObjectConfigInterface, [])
        throw({:jreturn, JR.call(l_transformInfoObjectConfigInterface, :jm_getTransforms, [])})
    end)
  end


  def jm_getTransformInfoObjectConfigGroupComponentNodes(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "getTransformInfoObjectConfigComponentNodes()"])
        end
        l_transformInfoObjectConfigInterface = JR.call(p_transformInfoInterface, :jm_getObjectConfigInterface, [])
        throw({:jreturn, JR.call(l_transformInfoObjectConfigInterface, :jm_getGroupTransforms, [])})
    end)
  end


  def jm_insert(this, p_transformInfoInterface, p_domNodeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "insert()"])
        end
        l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
        l_allViewsToBeModified = JR.call(this, :jm_getTransformInfoObjectConfigGroupComponentNodes, [p_transformInfoInterface])
        l_document = DomDocumentHelper.jm_create()
        JR.call(l_document, :jm_appendChild, [JR.call(p_domNodeInterface, :jm_toXmlNode, [l_document])])
        l_documentString = XmlDocumentHelper.jm_toString(l_document)
        l_stringBuffer = StringMaker.jnew()
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(l_stringBuffer, :jm_append, ["Total Views For Modification: "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_allViewsToBeModified, :jm_size, [])])
            JR.call(l_stringBuffer, :jm_append, [" New Xml/Data: "])
            JR.call(l_stringBuffer, :jm_append, [l_documentString])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "insert()"])
        end
        JR.call(p_transformInfoInterface, :jm_setData, [l_documentString])
        l_size = JR.call(l_allViewsToBeModified, :jm_size, [])
        (jloop_n76756 = fn jloop_n76756, l_index ->
          if (l_index < l_size) do
            l_transformInfo = JR.call(l_allViewsToBeModified, :jm_get, [l_index])
            l_viewNameOfViewToBeModified = JR.call(l_transformInfo, :jm_getName, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_transformInfoInterface, :jm_getName, [])])
                JR.call(l_stringBuffer, :jm_append, [" is modifying view: "])
                JR.call(l_stringBuffer, :jm_append, [l_viewNameOfViewToBeModified])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "insert()"])
            end
            l_httpTransformInfoInterface = p_transformInfoInterface
            l_specifiedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewNameOfViewToBeModified, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
            if (l_specifiedTransformInfoInterface == nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(p_transformInfoInterface, :jm_getName, [])])
                    JR.call(l_stringBuffer, :jm_append, [" is unable to add data to view: "])
                    JR.call(l_stringBuffer, :jm_append, [l_viewNameOfViewToBeModified])
                    JR.call(l_stringBuffer, :jm_append, [" since it does not exist"])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "insert()"])
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])) <> " is adding data to view: " <> JR.str(l_viewNameOfViewToBeModified), this, "insert()"])
                end
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, [l_viewNameOfViewToBeModified])
                    JR.call(l_stringBuffer, :jm_append, [" is changing data in "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(l_specifiedTransformInfoInterface, :jm_getDataFilePath, []), :jm_toString, [])])
                    JR.call(l_stringBuffer, :jm_append, [" to the following data:\n"])
                    JR.call(l_stringBuffer, :jm_append, [l_documentString])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "insert()"])
                end
                JR.call(this, :jm_write, [l_specifiedTransformInfoInterface, l_documentString])
            end
            jloop_n76756.(jloop_n76756, JR.int32(l_index + 1))
          end
        end
        jloop_n76756.(jloop_n76756, 0))
    end)
  end


  def jm_write(this, p_specifiedTransformInfoInterface, p_documentString) when (is_binary(p_documentString) or is_nil(p_documentString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_specifiedTransformInfoInterface, :jm_getName, [])), this, "write()"])
        end
        l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
        JR.call(p_specifiedTransformInfoInterface, :jm_setData, [p_documentString])
        JR.call(l_transformInfoEntityInterface, :jm_update, [JR.call(p_specifiedTransformInfoInterface, :jm_toHashMap, [])])
    end)
  end


  def jm_getViewDataForComponentsInObjectConfig(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "getViewDataForComponentsInObjectConfig()"])
        end
        l_transformInfoObjectConfigInterface = JR.call(p_transformInfoInterface, :jm_getObjectConfigInterface, [])
        l_allViewsToBeModified = JR.call(l_transformInfoObjectConfigInterface, :jm_getGroupTransforms, [])
        l_transformInfoEntityInterface = TransformInfoEntityBuilder.jm_getInstance()
        l_size = JR.call(l_allViewsToBeModified, :jm_size, [])
        (jloop_n78813 = fn jloop_n78813, l_index ->
          if (l_index < l_size) do
            l_nextTransformInfoInterface = JR.call(l_allViewsToBeModified, :jm_get, [l_index])
            l_viewNameOfViewToBeModified = JR.call(l_nextTransformInfoInterface, :jm_getName, [])
            l_httpTransformInfoInterface = p_transformInfoInterface
            l_specifiedTransformInfoInterface = JR.call(l_transformInfoEntityInterface, :jm_get, [l_viewNameOfViewToBeModified, JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])])
            throw({:jreturn, JR.call(l_specifiedTransformInfoInterface, :jm_getDataDocument, [])})
            jloop_n78813.(jloop_n78813, JR.int32(l_index + 1))
          end
        end
        jloop_n78813.(jloop_n78813, 0))
        throw({:jexception, JR.exception("Exception", "No Components Specified in ObjectConfig")})
    end)
  end
end


