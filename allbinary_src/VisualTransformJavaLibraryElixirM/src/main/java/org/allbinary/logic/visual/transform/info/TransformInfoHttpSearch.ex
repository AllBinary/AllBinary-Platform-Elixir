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

defmodule TransformInfoHttpSearch do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoHttp
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_searchRequest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_searchRequest)
    this
  end

  def jinit(this, p_searchRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttp.jinit(this, JR.call(p_searchRequest, :jm_getPropertiesHashMap, []), JR.call(p_searchRequest, :jm_getPageContext, []))
        TransformInfoHttpSearch.jinitfields(this)
        if (JR.call(JR.call(p_searchRequest, :jm_getStoreFront, []), :jm_getName, []) != nil) do
            JR.call(this, :jm_setStoreName, [JR.call(JR.call(p_searchRequest, :jm_getStoreFront, []), :jm_getName, [])])
        else
            JR.call(this, :jm_setStoreName, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        end
        l_dataFileName = JR.call(p_searchRequest, :jm_getXslFile, [])
        JR.call(this, :jm_setTemplateFile, [l_dataFileName])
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
end


