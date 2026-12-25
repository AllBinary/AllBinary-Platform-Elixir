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

defmodule TransformInfoHttp do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfo
  def jinterfaces(), do: [TransformInfoHttpInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abContext, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_propertiesHashMap, p_pageContext, p_crud) when is_boolean(p_crud) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext, p_crud)
    this
  end

  def jnew(p_request, p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext, p_crud) when is_boolean(p_crud) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(p_propertiesHashMap, p_pageContext))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "Constructor(HashMap, PageContext, boolean)"])
        end
        JR.call(this, :jm_override, [p_propertiesHashMap])
    end)
  end

  def jinit(this, p_request, p_propertiesHashMap, p_pageContext) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N71871(this, p_request, p_propertiesHashMap, p_pageContext)
      true -> jctor_N72220(this, p_request, p_propertiesHashMap, p_pageContext)
    end
  end
  def jctors_3(), do: [{:jctor_N71583, [J.HashMap, PageContext, nil]}, {:jctor_N71871, [HttpServletRequest, J.HashMap, PageContext]}, {:jctor_N72220, [J.HashMap, J.HashMap, PageContext]}]


  def jctor_N71583(this, p_propertiesHashMap, p_pageContext, p_crud) when is_boolean(p_crud) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(p_propertiesHashMap, p_pageContext))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "Constructor(HashMap, PageContext, boolean)"])
        end
        JR.call(this, :jm_override, [p_propertiesHashMap])
    end)
  end

  def jctor_N71871(this, p_request, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(p_propertiesHashMap, p_pageContext))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "Constructor(HttpServletRequest, HashMap, PageContext)"])
        end
        __MODULE__.jm_set(this, JR.call(RequestParams.jnew(p_request), :jm_toHashMap, []))
        JR.call(this, :jm_override, [p_propertiesHashMap])
    end)
  end

  def jctor_N72220(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(p_propertiesHashMap, p_pageContext))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "Constructor(HashMap, HashMap, PageContext)"])
        end
        __MODULE__.jm_set(this, p_databaseHashMap)
    end)
  end




  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(p_propertiesHashMap, p_pageContext))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "Constructor(HashMap, PageContext)"])
        end
        __MODULE__.jm_set(this, p_propertiesHashMap)
    end)
  end


  def jnew(p_parentViewOfThisTransformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parentViewOfThisTransformInfoInterface)
    this
  end

  def jinit(this, p_parentViewOfThisTransformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfo.jinit(this)
        TransformInfoHttp.jinitfields(this)
        JR.rput(this, :abContext, AbContext.jnew(JR.call(p_parentViewOfThisTransformInfoInterface, :jm_getPropertiesHashMap, []), JR.call(p_parentViewOfThisTransformInfoInterface, :jm_getPageContext, [])))
    end)
  end


  def jm_set(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_hashMap, :jm_toString, [])), this, "set()"])
        end
        l_transformInfoData = TransformInfoData.jm_getInstance()
        JR.call(this, :jm_setName, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :NAME)])])
        JR.call(this, :jm_setStoreName, [JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])])
        JR.call(this, :jm_setObjectFile, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTFILENAME)])])
        JR.call(this, :jm_setObject, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECT)])])
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_objectConfigString = JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIG)])
        if JR.call(l_stringValidationUtil, :jm_isValidRequired, [l_objectConfigString, 10, AbSqlData.jstatic_MAXBLOB()]) do
            JR.call(this, :jm_setObjectConfig, [l_objectConfigString])
        else
            JR.call(this, :jm_setObjectConfig, [JR.call(TransformInfoObjectConfig.jnew(this), :jm_toString, [])])
        end
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME)])]) do
            JR.call(this, :jm_setObjectConfigFile, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME)])])
        end
        JR.call(this, :jm_setTemplateFile, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :TEMPLATEFILENAME)])])
        JR.call(this, :jm_setTemplate, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :TEMPLATE)])])
        JR.call(this, :jm_setDataFile, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :DATAFILENAME)])])
        JR.call(this, :jm_setData, [JR.call(p_hashMap, :jm_get, [JR.get(l_transformInfoData, :DATA)])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_log, []), this, "set()"])
        end
    end)
  end


  def jm_getWeblisketSession(this) do
    _ = this
    JR.call(JR.get(this, :abContext), :jm_getWeblisketSession, [])
  end


  def jm_getPageContext(this) do
    _ = this
    JR.call(JR.get(this, :abContext), :jm_getPageContext, [])
  end


  def jm_getPropertiesHashMap(this) do
    _ = this
    JR.call(JR.get(this, :abContext), :jm_getPropertiesHashMap, [])
  end


  def jm_getTemplateFilePath(this) do
    _ = this
    AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)), JR.call(this, :jm_getTemplateFile, []))
  end


  def jm_getObjectConfigFilePath(this) do
    _ = this
    AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)), JR.call(this, :jm_getObjectConfigFile, []))
  end


  def jm_getDataFilePath(this) do
    _ = this
    AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)), JR.call(this, :jm_getDataFile, []))
  end
end


