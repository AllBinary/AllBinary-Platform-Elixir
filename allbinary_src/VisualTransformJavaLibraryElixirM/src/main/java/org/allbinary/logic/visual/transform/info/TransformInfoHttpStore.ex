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

defmodule TransformInfoHttpStore do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoHttp
  def jinterfaces(), do: [TransformInfoHttpStoreInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStoreName), do: String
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


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttp.jinit(this, p_propertiesHashMap, p_pageContext, true)
        TransformInfoHttpStore.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jnew(p_databaseHashMap, p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext) do
    cond do
      JR.instance_of(p_databaseHashMap, J.HashMap) -> jctor_N71107(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext)
      true -> jctor_N71585(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext)
    end
  end
  def jctors_3(), do: [{:jctor_N71107, [J.HashMap, J.HashMap, PageContext]}, {:jctor_N71585, [StoreFrontInterface, J.HashMap, PageContext]}]


  def jctor_N71107(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttp.jinit(this, p_databaseHashMap, p_propertiesHashMap, p_pageContext)
        TransformInfoHttpStore.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Database HashMap: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_databaseHashMap, :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nProperties HashMap: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_propertiesHashMap, :jm_toString, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "Constructor(HashMap, HashMap , PageContext)"])
        end
        JR.call(this, :jm_setStoreName, [JR.call(p_databaseHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])])
    end)
  end

  def jctor_N71585(this, p_storeFrontInterface, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttp.jinit(this, p_propertiesHashMap, p_pageContext)
        TransformInfoHttpStore.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties HashMap: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.call(this, :jm_setStoreName, [JR.call(p_storeFrontInterface, :jm_getName, [])])
    end)
  end



  def jm_getPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getStoreName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getTemplateFilePath(this) do
    _ = this
    AbPath.jnew(__MODULE__.jm_getPath(this), JR.call(this, :jm_getTemplateFile, []))
  end


  def jm_getObjectConfigFilePath(this) do
    _ = this
    AbPath.jnew(__MODULE__.jm_getPath(this), JR.call(this, :jm_getObjectConfigFile, []))
  end


  def jm_getDataFilePath(this) do
    _ = this
    AbPath.jnew(__MODULE__.jm_getPath(this), JR.call(this, :jm_getDataFile, []))
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(TransformInfoHttp, :jm_setStoreName, [this, p_value])
    end)
  end

  def jm_setStoreName(this, a1), do: JR.scall(TransformInfoHttp, :jm_setStoreName, [this, a1])


  def jm_getStoreName(this) do
    _ = this
    JR.scall(TransformInfoHttp, :jm_getStoreName, [this])
  end
end


