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
# package org.allbinary.business.category.properties.root.store

defmodule RootStoreCategoryProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RootCategoryPropertiesInterface, CategoryPropertiesInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPath), do: AbPath
  def jparam_type(:jm_setRootFilePath), do: AbPath
  def jparam_type(:jm_getPath), do: CategoryHierarchyInterface
  def jparam_type(:jm_setValue), do: String
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :pathData, nil)
    JR.put(this, :fileAbPath, nil)
    JR.put(this, :abPath, nil)
    JR.put(this, :category, nil)
    JR.put(this, :isRealRoot, false)
    JR.put(this, :webAppAbPath, nil)
    JR.put(this, :transformInfoInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :pathData, AbPathData.jm_getInstance())
        
        
        
        
        
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :abPath, AbPath.jm_createAbPath())
        JR.rput(this, :category, JR.get(CategoryData.jm_getInstance(), :ROOTCATEGORY))
        JR.put(this, :isRealRoot, true)
        JR.call(this, :jm_initPath, [])
        JR.call(this, :jm_log, [])
    end)
  end


  def jnew(p_transformInfoInterface, p_categoryAbPath) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_categoryAbPath)
    this
  end

  def jinit(this, p_transformInfoInterface, p_categoryAbPath) do
    cond do
      JR.instance_of(p_categoryAbPath, AbPath) -> jctor_N74746(this, p_transformInfoInterface, p_categoryAbPath)
      JR.instance_of(p_categoryAbPath, Node) -> jctor_N75095(this, p_transformInfoInterface, p_categoryAbPath)
      true -> jctor_N75532(this, p_transformInfoInterface, p_categoryAbPath)
    end
  end
  def jctors_2(), do: [{:jctor_N74746, [TransformInfoInterface, AbPath]}, {:jctor_N75095, [TransformInfoInterface, Node]}, {:jctor_N75532, [TransformInfoInterface, J.HashMap]}]


  def jctor_N74746(this, p_transformInfoInterface, p_categoryAbPath) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :abPath, p_categoryAbPath)
        JR.rput(this, :category, JR.call(JR.get(this, :pathData), :jm_getNameFromPath, [JR.call(p_categoryAbPath, :jm_toString, [])]))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :category)]) do
            JR.put(this, :isRealRoot, true)
            JR.rput(this, :category, JR.get(CategoryData.jm_getInstance(), :ROOTCATEGORY))
        end
        JR.call(this, :jm_initPath, [])
        JR.call(this, :jm_log, [])
    end)
  end

  def jctor_N75095(this, p_transformInfoInterface, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        l_categoryPath = CategoryUtil.jm_getNameFromNode(p_node)
        JR.rput(this, :abPath, AbPath.jnew(l_categoryPath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.rput(this, :category, JR.call(JR.get(this, :pathData), :jm_getNameFromPath, [l_categoryPath]))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :category)]) do
            JR.put(this, :isRealRoot, true)
            JR.rput(this, :category, JR.get(CategoryData.jm_getInstance(), :ROOTCATEGORY))
        end
        JR.call(this, :jm_initPath, [])
        JR.call(this, :jm_log, [])
    end)
  end

  def jctor_N75532(this, p_transformInfoInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        l_categoryPath = JR.new_string(JR.call(p_categoryPropertiesHashMap, :jm_get, [JR.get(CategoryData.jm_getInstance(), :NAME)]))
        JR.rput(this, :abPath, AbPath.jnew(l_categoryPath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.rput(this, :category, JR.call(JR.get(this, :pathData), :jm_getNameFromPath, [l_categoryPath]))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :category)]) do
            JR.put(this, :isRealRoot, true)
            JR.rput(this, :category, JR.get(CategoryData.jm_getInstance(), :ROOTCATEGORY))
        end
        JR.call(this, :jm_initPath, [])
        JR.call(this, :jm_log, [])
    end)
  end




  def jm_initPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_transformInfoHttpStoreInterface = JR.get(this, :transformInfoInterface)
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(l_transformInfoHttpStoreInterface, :jm_getStoreName, []))
        l_postPath = JR.str(JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])) <> JR.str(JR.call(l_storeFrontInterface, :jm_getCategoryPath, []))
        l_httpServletRequest = JR.call(JR.call(l_transformInfoHttpStoreInterface, :jm_getPageContext, []), :jm_getRequest, [])
        JR.rput(this, :webAppAbPath, AbPath.jnew(JR.str(JR.call(l_httpServletRequest, :jm_getContextPath, [])) <> JR.str(l_postPath), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.call(this, :jm_setRootFilePath, [AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(l_postPath), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))])
    end)
  end


  def jm_isRealRoot(this) do
    _ = this
    JR.get(this, :isRealRoot)
  end


  def jm_isRoot(this) do
    _ = this
    true
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getValue, [])
  end


  def jm_setPath(this, p_path) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :abPath, p_path)
    end)
  end


  def jm_setRootFilePath(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fileAbPath, p_value)
    end)
  end


  def jm_getRootFilePath(this) do
    _ = this
    JR.get(this, :fileAbPath)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :category)
  end


  def jm_getWebAppPath(this) do
    _ = this
    JR.get(this, :webAppAbPath)
  end


  def jm_getPath(this, p_categoryHierarchyInterface) do
    _ = this
    JR.get(this, :abPath)
  end


  def jm_getFileName(this) do
    _ = this
    JR.str(JR.call(this, :jm_getValue, [])) <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> JR.str(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION))
  end


  def jm_setValue(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :category, p_value)
    end)
  end


  def jm_isValid(this) do
    _ = this
    true
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_categoryHashMap, :jm_put, [JR.get(CategoryData.jm_getInstance(), :NAME), JR.call(this, :jm_getValue, [])])
        throw({:jreturn, l_categoryHashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryVector = BasicArrayListD.jnew()
        JR.call(l_categoryVector, :jm_add, [JR.call(this, :jm_getValue, [])])
        throw({:jreturn, l_categoryVector})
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


  def jm_validationInfo(this) do
    _ = this
    nil
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["filePath = "]), :jm_append, [JR.call(JR.get(this, :fileAbPath), :jm_toString, [])]), :jm_append, ["\npath = "]), :jm_append, [JR.call(JR.get(this, :abPath), :jm_toString, [])]), :jm_append, ["\ncategory = "]), :jm_append, [JR.get(this, :category)]), :jm_toString, []), this, "log()"])
        end
    end)
  end
end


