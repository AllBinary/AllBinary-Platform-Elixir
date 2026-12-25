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
# package org.allbinary.business.category.properties.root.store.theme

defmodule RootStoreThemeCategoryProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RootStoreCategoryProperties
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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RootStoreCategoryProperties.jinit(this, p_transformInfoInterface)
        RootStoreThemeCategoryProperties.jinitfields(this)
    end)
  end


  def jnew(p_transformInfoInterface, p_abPath) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_abPath)
    this
  end

  def jinit(this, p_transformInfoInterface, p_abPath) do
    cond do
      JR.instance_of(p_abPath, AbPath) -> jctor_N71281(this, p_transformInfoInterface, p_abPath)
      JR.instance_of(p_abPath, Node) -> jctor_N71375(this, p_transformInfoInterface, p_abPath)
      true -> jctor_N71469(this, p_transformInfoInterface, p_abPath)
    end
  end
  def jctors_2(), do: [{:jctor_N71281, [TransformInfoInterface, AbPath]}, {:jctor_N71375, [TransformInfoInterface, Node]}, {:jctor_N71469, [TransformInfoInterface, J.HashMap]}]


  def jctor_N71281(this, p_transformInfoInterface, p_abPath) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RootStoreCategoryProperties.jinit(this, p_transformInfoInterface, p_abPath)
        RootStoreThemeCategoryProperties.jinitfields(this)
    end)
  end

  def jctor_N71375(this, p_transformInfoInterface, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RootStoreCategoryProperties.jinit(this, p_transformInfoInterface, p_node)
        RootStoreThemeCategoryProperties.jinitfields(this)
    end)
  end

  def jctor_N71469(this, p_transformInfoInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RootStoreCategoryProperties.jinit(this, p_transformInfoInterface, p_categoryPropertiesHashMap)
        RootStoreThemeCategoryProperties.jinitfields(this)
    end)
  end




  def jm_initPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_transformInfoHttpStoreInterface = JR.get(this, :transformInfoInterface)
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(l_transformInfoHttpStoreInterface, :jm_getStoreName, []))
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFrontInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :THEMEPATH)])
        l_abPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_httpServletRequest = JR.call(JR.call(l_transformInfoHttpStoreInterface, :jm_getPageContext, []), :jm_getRequest, [])
        JR.rput(this, :webAppAbPath, AbPath.jnew(JR.str(JR.call(l_httpServletRequest, :jm_getContextPath, [])) <> JR.str(JR.call(l_abPath, :jm_toString, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.call(this, :jm_setRootFilePath, [AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.call(l_abPath, :jm_toString, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))])
    end)
  end
end


