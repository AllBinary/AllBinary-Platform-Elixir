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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

defmodule StoreFileGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoObjectConfigGenerator
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :output, nil)
    JR.put(this, :fileAbPath, nil)
    JR.put(this, :file, nil)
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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TransformInfoObjectConfigGenerator.jinit(this)
      jinitfields(this)
        l_httpTransformInfoInterface = p_transformInfoInterface
        l_weblisketSession = WeblisketSession.jnew(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(l_httpTransformInfoInterface, :jm_getPageContext, []))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [URLGLOBALS.jm_getWebappPath()])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_weblisketSession, :jm_getStoreName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.lset(f, :abPath, AbPath.jnew(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.lset(f, :fileName, JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_get, [JR.get(InputOutputTypeData.jm_getInstance(), :FILE)]))
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :fileName)]) do
            l_transformInfoHttpStoreInterface = p_transformInfoInterface
            JR.lset(f, :fileName, JR.call(JR.call(p_transformInfoInterface, :jm_getName, []), :jm_substring, [JR.int32(JR.call(JR.call(l_transformInfoHttpStoreInterface, :jm_getStoreName, []), :jm_length, []) + 1)]))
            l_outputMappingHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_outputMappingHashMap, :jm_put, [JR.get(TransformInfosData.jm_getInstance(), :PREVIEW), "Preview"])
            JR.call(l_outputMappingHashMap, :jm_put, [JR.get(TransformInfosData.jm_getInstance(), :SMALL_PREVIEW), "SmallPreview"])
            JR.call(l_outputMappingHashMap, :jm_put, [JR.get(CommonSeps.jm_getInstance(), :SPACE), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            l_replace = Replace.jnew(l_outputMappingHashMap)
            JR.lset(f, :fileName, JR.call(l_replace, :jm_all, [JR.lget(f, :fileName)]))
        end
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :fileName)]) do
            throw({:jexception, JR.exception("Exception", "TransformInfoObjectConfigGenerator FileName Not Specified")})
        end
        JR.lset(f, :tempOutput, JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_get, [JR.get(InputOutputTypeData.jm_getInstance(), :NAME)]))
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :tempOutput)]) do
            JR.lset(f, :tempOutput, JR.get(InputOutputTypeData.jm_getInstance(), :DEFAULT))
        end
        JR.rput(this, :output, JR.lget(f, :tempOutput))
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.get(this, :output)]) do
            throw({:jexception, JR.exception("Exception", "TransformInfoObjectConfigGenerator Output=extension Not Specified")})
        end
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :fileName)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :output)])
        JR.lset(f, :abPath, AbPath.jnew(JR.call(JR.lget(f, :abPath), :jm_toString, []), JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])))
        JR.rput(this, :fileAbPath, JR.lget(f, :abPath))
        JR.rput(this, :file, AbFile.jm_createAbFileFromAbPath(JR.get(this, :fileAbPath)))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["File: " <> JR.str(JR.call(JR.get(this, :fileAbPath), :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_process(this, p_input) when (is_binary(p_input) or is_nil(p_input)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        end
        if !JR.call(JR.get(this, :file), :jm_exists, []) do
            JR.call(JR.get(this, :file), :jm_createNewFile, [])
        end
        if JR.call(JR.get(this, :file), :jm_exists, []) do
            l_inputStream = ByteArrayInputStream.jnew(JR.call(p_input, :jm_getBytes, []))
            JR.call(FileUtil.jm_getInstance(), :jm_write, [l_inputStream, JR.get(this, :file)])
        else
            throw({:jexception, JR.exception("Exception", "Could Not Create: " <> JR.str(JR.call(JR.get(this, :fileAbPath), :jm_toString, [])))})
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Processed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end

  def jm_process(this, a1), do: JR.scall(TransformInfoObjectConfigGenerator, :jm_process, [this, a1])
end


