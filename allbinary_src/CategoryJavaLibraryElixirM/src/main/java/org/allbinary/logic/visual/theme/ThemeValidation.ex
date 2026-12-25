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
# package org.allbinary.logic.visual.theme

defmodule ThemeValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ThemeInterface, ValidationInterface, DomNodeInterface, CompositeTransformInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: StoreThemeCategoryInterface
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :transformInfoInterface, nil)
    JR.put(this, :styleValidationInterface, nil)
    JR.put(this, :themeName, nil)
    JR.put(this, :themePreviewImageName, nil)
    JR.put(this, :webAppAbPath, nil)
    JR.put(this, :categoryAbPath, nil)
    JR.put(this, :fileAbPath, nil)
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


  def jnew(p_transformInfoInterface, p_cssStyleValidation, p_categoryThemePath) when (is_binary(p_categoryThemePath) or is_nil(p_categoryThemePath)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_cssStyleValidation, p_categoryThemePath)
    this
  end

  def jinit(this, p_transformInfoInterface, p_cssStyleValidation, p_categoryThemePath) when (is_binary(p_categoryThemePath) or is_nil(p_categoryThemePath)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        l_pathData = AbPathData.jm_getInstance()
        l_pathUtil = PathUtil.jm_getInstance()
        JR.rput(this, :categoryAbPath, JR.call(l_pathUtil, :jm_removeNameFromPath, [p_categoryThemePath]))
        JR.rput(this, :themeName, JR.call(l_pathData, :jm_getNameFromPath, [p_categoryThemePath]))
        JR.rput(this, :styleValidationInterface, p_cssStyleValidation)
        __MODULE__.jm_init(this)
    end)
  end


  def jnew(p_transformInfoInterface, p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_hashMap)
    this
  end

  def jinit(this, p_transformInfoInterface, p_hashMap) do
    cond do
      JR.instance_of(p_transformInfoInterface, TransformInfoInterface) and JR.instance_of(p_hashMap, J.HashMap) -> jctor_N75305(this, p_transformInfoInterface, p_hashMap)
      true -> jctor_N76099(this, p_transformInfoInterface, p_hashMap)
    end
  end
  def jctors_2(), do: [{:jctor_N75305, [TransformInfoInterface, J.HashMap]}, {:jctor_N76099, [StoreThemeCategoryInterface, Node]}]


  def jctor_N75305(this, p_transformInfoInterface, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        l_categoryThemeAbPath = AbPath.jnew(JR.call(p_hashMap, :jm_get, [JR.get(ThemeData.jm_getInstance(), :PATH)]), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_pathData = AbPathData.jm_getInstance()
        l_pathUtil = PathUtil.jm_getInstance()
        JR.rput(this, :categoryAbPath, JR.call(l_pathUtil, :jm_removeNameFromPath, [JR.call(l_categoryThemeAbPath, :jm_toString, [])]))
        JR.rput(this, :themeName, JR.call(l_pathData, :jm_getNameFromPath, [JR.call(l_categoryThemeAbPath, :jm_toString, [])]))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["CategoryThemePath: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_categoryThemeAbPath, :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [" & CategoryPath: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :categoryAbPath), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [" & ThemeName: "])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :themeName)])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Http Request Constructor", this, JR.call(l_stringBuffer, :jm_toString, [])])
        end
        __MODULE__.jm_init(this)
    end)
  end

  def jctor_N76099(this, p_storeThemeCategoryInterface, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, JR.call(p_storeThemeCategoryInterface, :jm_getTransformInfoInterface, []))
        JR.rput(this, :categoryAbPath, JR.call(p_storeThemeCategoryInterface, :jm_getPath, []))
        l_themeNameNode = DomSearchHelper.jm_getNode(JR.get(ThemeData.jm_getInstance(), :NAME), JR.call(p_node, :jm_getChildNodes, []))
        l_valueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(l_themeNameNode, :jm_getChildNodes, []))
        JR.rput(this, :themeName, DomNodeHelper.jm_getTextNodeValue(l_valueNode))
        l_previewImageNameNode = DomSearchHelper.jm_getNode(JR.get(ThemeData.jm_getInstance(), :PREVIEW_IMAGE_NAME), JR.call(p_node, :jm_getChildNodes, []))
        l_previewImageNameValueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(l_previewImageNameNode, :jm_getChildNodes, []))
        JR.rput(this, :themePreviewImageName, DomNodeHelper.jm_getTextNodeValue(l_previewImageNameValueNode))
        JR.rput(this, :webAppAbPath, JR.call(p_storeThemeCategoryInterface, :jm_getWebAppPath, []))
        __MODULE__.jm_init(this, p_storeThemeCategoryInterface)
    end)
  end



  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryFactoryInterface = StoreThemeCategoryFactory.jnew(JR.call(this, :jm_getTransformInfoInterface, []))
        l_categoryLoaderInterface = CategoryLoaderFactory.jm_getInstance(l_categoryFactoryInterface)
        l_rootStoreThemeCategoryInterface = JR.call(l_categoryFactoryInterface, :jm_getRootInstance, [])
        __MODULE__.jm_init(this, l_rootStoreThemeCategoryInterface)
    end)
  end


  def jm_init(this, p_storeThemeCategoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fileAbPath, AbPath.jnew(JR.str(JR.call(JR.call(p_storeThemeCategoryInterface, :jm_getRootFilePath, []), :jm_toString, [])) <> JR.str(JR.call(JR.get(this, :categoryAbPath), :jm_toString, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.rput(this, :webAppAbPath, JR.call(p_storeThemeCategoryInterface, :jm_getWebAppPath, []))
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :themeName)
  end


  def jm_getPreviewImageName(this) do
    _ = this
    JR.get(this, :themePreviewImageName)
  end


  def jm_getPreviewImagePath(this) do
    _ = this
    JR.str(JR.call(JR.get(this, :webAppAbPath), :jm_toString, [])) <> JR.str(JR.call(JR.get(this, :categoryAbPath), :jm_toString, []))
  end


  def jm_getPath(this) do
    _ = this
    JR.call(JR.get(this, :categoryAbPath), :jm_toString, [])
  end


  def jm_getCssStyleValidation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :styleValidationInterface) == nil) do
            l_cssStyleFileAbPath = AbPath.jnew(JR.call(JR.get(this, :fileAbPath), :jm_toString, []), JR.str(JR.get(this, :themeName)) <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> JR.str(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION)))
            l_cryptFileReader = CryptFileReader.jnew(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(CategoryData.jm_getInstance(), :ENCRYPTED_EXTENSION))
            l_document = DomDocumentHelper.jm_create(JR.call(l_cryptFileReader, :jm_get, [l_cssStyleFileAbPath]))
            JR.rput(this, :styleValidationInterface, CssStyleValidation.jnew(l_document))
        end
        throw({:jreturn, JR.get(this, :styleValidationInterface)})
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
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.call(JR.get(this, :categoryAbPath), :jm_toString, []), AbSqlData.jstatic_MINSTRING(), AbSqlData.jstatic_MAXSTRING()]) do
                JR.lset(f, :isValid, false)
            end
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :themeName), AbSqlData.jstatic_MINSTRING(), AbSqlData.jstatic_MAXSTRING()]) do
                JR.lset(f, :isValid, false)
            end
            if !JR.call(JR.call(JR.call(this, :jm_getCssStyleValidation, []), :jm_isValid, []), :jm_booleanValue, []) do
                JR.lset(f, :isValid, false)
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["End: " <> JR.str(JR.lget(f, :isValid)), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, JR.lget(f, :isValid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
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
            JR.call(l_stringBuffer, :jm_append, ["Theme Validation Error"])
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
            throw({:jreturn, "Error Validating Form"})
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


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getName, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getPath, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getPreviewImageName, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getPreviewImagePath, [])])
        throw({:jreturn, l_vector})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_themeData = ThemeData.jm_getInstance()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(l_themeData, :NAME), JR.call(this, :jm_getName, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_themeData, :PATH), JR.call(this, :jm_getPath, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_themeData, :PREVIEW_IMAGE_NAME), JR.call(this, :jm_getPreviewImageName, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_themeData, :PREVIEW_IMAGE_PATH), JR.call(this, :jm_getPreviewImagePath, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ThemeData.jm_getInstance(), :NAME), JR.call(this, :jm_toHashMap, []))
        l_domNodeInterface = JR.call(this, :jm_getCssStyleValidation, [])
        JR.call(l_node, :jm_appendChild, [JR.call(l_domNodeInterface, :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


