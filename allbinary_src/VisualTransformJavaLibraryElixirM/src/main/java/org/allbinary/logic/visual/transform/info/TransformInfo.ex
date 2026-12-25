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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_override), do: J.HashMap
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setObject), do: JObject
  def jparam_type(:jm_setObjectFile), do: String
  def jparam_type(:jm_setTemplate), do: String
  def jparam_type(:jm_setTemplateFile), do: String
  def jparam_type(:jm_setObjectConfigFileName), do: String
  def jparam_type(:jm_setObjectConfigFile), do: String
  def jparam_type(:jm_setObjectConfig), do: String
  def jparam_type(:jm_setDataFile), do: String
  def jparam_type(:jm_setData), do: String
  def jparam_type(:jm_setObjectConfigInterface), do: TransformInfoObjectConfigInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :isChild, false)
    JR.put(this, :name, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :objectFileName, nil)
    JR.put(this, :anyType, nil)
    JR.put(this, :objectConfigFileName, nil)
    JR.put(this, :objectConfigInterface, nil)
    JR.put(this, :template, nil)
    JR.put(this, :templateFileName, nil)
    JR.put(this, :dataFileName, nil)
    JR.put(this, :data, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        JR.put(this, :isChild, false)
        
        
        
        
        
        
        
        
        
        JR.rput(this, :data, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
    end)
  end


  def jnew(p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) and (is_binary(p_dataFileName) or is_nil(p_dataFileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName)
    this
  end

  def jinit(this, p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) and (is_binary(p_dataFileName) or is_nil(p_dataFileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.call(this, :jm_setObjectFile, [p_objectFileName])
        JR.call(this, :jm_setObjectConfigFile, [p_objectConfigFileName])
        JR.call(this, :jm_setTemplateFile, [p_templateFileName])
        JR.call(this, :jm_setDataFile, [p_dataFileName])
    end)
  end


  def jm_override(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_aName = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :NAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aName]) do
            JR.rput(this, :name, l_aName)
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["TransformInfo properties overridden for: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getName, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\n properties: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_hashMap, :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "override(HashMap hashMap)"])
        end
        l_aStoreName = JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aStoreName]) do
            JR.rput(this, :storeName, l_aStoreName)
        end
        l_aObjectFileName = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTFILENAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aObjectFileName]) do
            JR.rput(this, :objectFileName, l_aObjectFileName)
        end
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :storeName)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        l_fileAbPath = AbPath.jnew(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_aObject = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECT)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aObject]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfo override view Object for: " <> JR.str(JR.call(this, :jm_getName, [])), this, "override(HashMap hashMap)"])
            end
            JR.lset(f, :fileDataString, JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [AbPath.jnew(JR.call(l_fileAbPath, :jm_toString, []), l_aObject)]))
            if (JR.lget(f, :fileDataString) != nil) do
                JR.rput(this, :anyType, JR.lget(f, :fileDataString))
            end
        end
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIG)])]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfo override ObjectConfig for: " <> JR.str(JR.call(this, :jm_getName, [])), this, "override(HashMap hashMap)"])
            end
            JR.call(this, :jm_setObjectConfig, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIG)])])
        end
        l_objectConfigFileName = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_objectConfigFileName]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfo override ObjectConfig File for: " <> JR.str(JR.call(this, :jm_getName, [])), this, "override(HashMap hashMap)"])
            end
            JR.call(this, :jm_setObjectConfigFile, [l_objectConfigFileName])
        end
        l_type = JR.call(p_hashMap, :jm_get, [JR.get(OutputTypeData.jm_getInstance(), :NAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_type]) do
            if (JR.call(this, :jm_getObjectConfigInterface, []) == nil) do
                JR.call(this, :jm_setObjectConfigInterface, [TransformInfoObjectConfig.jnew(this)])
            end
            JR.call(JR.call(this, :jm_getObjectConfigInterface, []), :jm_setOutputTypeName, [l_type])
        end
        l_aTemplateFileName = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :TEMPLATEFILENAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aTemplateFileName]) do
            JR.rput(this, :templateFileName, l_aTemplateFileName)
        end
        l_aTemplate = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :TEMPLATE)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aTemplate]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfo override Template for: " <> JR.str(JR.call(this, :jm_getName, [])), this, "override(HashMap hashMap)"])
            end
            JR.lset(f, :fileDataString, JR.call(CryptFileReader.jnew(JR.get(TransformInfoTemplateData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoTemplateData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [AbPath.jnew(JR.call(l_fileAbPath, :jm_toString, []), l_aTemplate)]))
            if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :fileDataString)]) do
                JR.rput(this, :template, JR.lget(f, :fileDataString))
            end
        end
        l_aDataFileName = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :DATAFILENAME)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aDataFileName]) do
            JR.rput(this, :dataFileName, l_aDataFileName)
        end
        l_aData = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :DATA)])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_aData]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfo override Data for: " <> JR.str(JR.call(this, :jm_getName, [])), this, "override(HashMap hashMap)"])
            end
            JR.lset(f, :fileDataString, JR.call(CryptFileReader.jnew(JR.get(TransformInfoDataData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoDataData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [AbPath.jnew(JR.call(l_fileAbPath, :jm_toString, []), l_aData)]))
            if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :fileDataString)]) do
                JR.rput(this, :data, JR.lget(f, :fileDataString))
            end
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Name: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_aName])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nTemp Object File: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_aObject])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nTemp Object Config File: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(this, :jm_getObjectConfigFilePath, []), :jm_toString, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nTemp Template File: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_aTemplate])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nTemp Data File: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_aData])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nStore Name: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_aStoreName])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nObjectFile: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getObjectFile, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["->TransformInfo"])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "TransformInfoInterface(HashMap)"])
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_log, []), this, "override"])
        end
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Name: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :name)])
        JR.call(l_stringBuffer, :jm_append, ["\nObject File: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :objectFileName)])
        JR.call(l_stringBuffer, :jm_append, ["\nObject Config File Path: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getObjectConfigFile, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nTemplate File: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :templateFileName)])
        JR.call(l_stringBuffer, :jm_append, ["\nData File: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :dataFileName)])
        JR.call(l_stringBuffer, :jm_append, ["\nStore Name: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :storeName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getObjectFile, [])])
        JR.call(l_stringBuffer, :jm_append, ["->TransformInfo"])
        JR.call(l_stringBuffer, :jm_append, ["TransformInfoInterface(HashMap)"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
    end)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_setObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :anyType, p_anyType)
    end)
  end


  def jm_setObjectFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectFileName, p_value)
    end)
  end


  def jm_setTemplate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :template, p_value)
    end)
  end


  def jm_setTemplateFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :templateFileName, p_value)
    end)
  end


  def jm_setObjectConfigFileName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfigFileName, p_value)
    end)
  end


  def jm_setObjectConfigFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfigFileName, p_value)
        JR.call(this, :jm_setObjectConfigInterface, [JR.call(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), this, JR.call(this, :jm_getObjectConfigFilePath, [])])])
    end)
  end


  def jm_setObjectConfig(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = DomDocumentHelper.jm_create(p_value)
        JR.call(this, :jm_setObjectConfigInterface, [JR.call(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), this, l_document])])
    end)
  end


  def jm_setDataFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :dataFileName, p_value)
    end)
  end


  def jm_setData(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :data, p_value)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getObject(this) do
    _ = this
    JR.get(this, :anyType)
  end


  def jm_getObjectFile(this) do
    _ = this
    JR.get(this, :objectFileName)
  end


  def jm_getTemplate(this) do
    _ = this
    JR.get(this, :template)
  end


  def jm_getTemplateFile(this) do
    _ = this
    JR.get(this, :templateFileName)
  end


  def jm_getTemplateFilePath(this) do
    _ = this
    AbFilePath.jnew(JR.call(this, :jm_getTemplateFile, []))
  end


  def jm_getObjectConfigFilePath(this) do
    _ = this
    AbFilePath.jnew(JR.call(this, :jm_getObjectConfigFile, []))
  end


  def jm_getDataFilePath(this) do
    _ = this
    AbFilePath.jnew(JR.call(this, :jm_getDataFile, []))
  end


  def jm_getObjectConfigFile(this) do
    _ = this
    JR.get(this, :objectConfigFileName)
  end


  def jm_getData(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_dataFileString = JR.call(this, :jm_getDataFile, [])
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [l_dataFileString]) do
            try do
                l_fileData = JR.call(CryptFileReader.jnew(JR.get(TransformInfoDataData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoDataData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [JR.call(this, :jm_getDataFilePath, [])])
                if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.get(this, :data)]) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Data File overriding existing data: " <> JR.str(JR.call(this, :jm_getDataFilePath, [])), this, "getData()"])
                    end
                end
                JR.rput(this, :data, l_fileData)
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Could Not Load Data from: " <> JR.str(JR.call(this, :jm_getDataFile, [])), this, "getData()", JR.lget(f, :e)])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
        end
        try do
            if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.get(this, :data)]) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Data: " <> JR.str(XmlDocumentHelper.jm_toString(DomDocumentHelper.jm_create(JR.get(this, :data)))), this, "getData()"])
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["Name: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(this, :name)])
                    JR.call(l_stringBuffer, :jm_append, ["\nEmpty Data For: "])
                    JR.call(l_stringBuffer, :jm_append, [l_dataFileString])
                    JR.call(l_stringBuffer, :jm_append, ["\nPath: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getDataFilePath, []), :jm_toFileSystemString, [])])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getData()"])
                    end
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Could Not Preview Data: " <> JR.str(JR.get(this, :data)), this, "getData()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.get(this, :data)})
    end)
  end


  def jm_getDataDocument(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_localData = __MODULE__.jm_getData(this)
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [l_localData]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["No Data So Creating New Document", this, "getDataDocument()"])
            end
            throw({:jreturn, DomDocumentHelper.jm_create()})
        else
            l_document = DomDocumentHelper.jm_create(l_localData)
            throw({:jreturn, l_document})
        end
    end)
  end


  def jm_getDataFile(this) do
    _ = this
    JR.get(this, :dataFileName)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :NAME), JR.get(this, :name)])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :OBJECTFILENAME), JR.get(this, :objectFileName)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :OBJECT), JR.get(this, :anyType)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME), JR.call(this, :jm_getObjectConfigFile, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :OBJECTCONFIG), Encoder.jm_encode(JR.call(JR.call(JR.call(this, :jm_getObjectConfigInterface, []), :jm_toString, []), :jm_getBytes, []))])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :TEMPLATEFILENAME), JR.get(this, :templateFileName)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :TEMPLATE), JR.get(this, :template)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :DATAFILENAME), JR.get(this, :dataFileName)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :DATA), Encoder.jm_encode(JR.call(JR.get(this, :data), :jm_getBytes, []))])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.get(this, :name)])
        JR.call(l_vector, :jm_add, [JR.get(this, :storeName)])
        JR.call(l_vector, :jm_add, [JR.get(this, :objectFileName)])
        JR.call(l_vector, :jm_add, [JR.get(this, :anyType)])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getObjectConfigFile, [])])
        JR.call(l_vector, :jm_add, [Encoder.jm_encode(JR.call(JR.call(JR.call(this, :jm_getObjectConfigInterface, []), :jm_toString, []), :jm_getBytes, []))])
        JR.call(l_vector, :jm_add, [JR.get(this, :templateFileName)])
        JR.call(l_vector, :jm_add, [JR.get(this, :template)])
        JR.call(l_vector, :jm_add, [JR.get(this, :dataFileName)])
        JR.call(l_vector, :jm_add, [Encoder.jm_encode(JR.call(JR.get(this, :data), :jm_getBytes, []))])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_vector, :jm_add, [l_time])
        JR.call(l_vector, :jm_add, [l_time])
        throw({:jreturn, l_vector})
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_setChild(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isChild, true)
    end)
  end


  def jm_isChild(this) do
    _ = this
    JR.get(this, :isChild)
  end


  def jm_getObjectConfigInterface(this) do
    _ = this
    JR.get(this, :objectConfigInterface)
  end


  def jm_setObjectConfigInterface(this, p_objectConfigInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfigInterface, p_objectConfigInterface)
    end)
  end
end


