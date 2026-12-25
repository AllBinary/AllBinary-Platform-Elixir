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
# package org.allbinary.business.category.properties.root

defmodule RootCategoryPropertiesAbstract do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RootCategoryPropertiesInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setValue), do: String
  def jparam_type(:jm_getWebAppPath), do: CategoryHierarchyInterface
  def jparam_type(:jm_getPath), do: CategoryHierarchyInterface
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :category, nil)
    JR.put(this, :fileName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :category, JR.get(CategoryData.jm_getInstance(), :ROOTCATEGORY))
        JR.rput(this, :fileName, JR.str(JR.get(this, :category)) <> JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> JR.str(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION)))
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


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getValue, [])
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :category)
  end


  def jm_setValue(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "No Value Allowed")})
    end)
  end


  def jm_setRootFilePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "No Value Allowed")})
    end)
  end

  def jm_setRootFilePath(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end



  def jm_getRootFilePath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "No Value Allowed")})
    end)
  end


  def jm_isRealRoot(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "No A Real Root")})
    end)
  end


  def jm_isRoot(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "Root but not implemented")})
    end)
  end


  def jm_getWebAppPath(this, p_categoryHierarchyInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", "Not Root")})
    end)
  end


  def jm_getPath(this, p_categoryHierarchyInterface) do
    _ = this
    AbPath.jm_createAbPath()
  end


  def jm_getFileName(this) do
    _ = this
    JR.get(this, :fileName)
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
        JR.call(l_categoryHashMap, :jm_put, [JR.get(CategoryData.jm_getInstance(), :NAME), JR.get(this, :category)])
        throw({:jreturn, l_categoryHashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryVector = BasicArrayListD.jnew()
        JR.call(l_categoryVector, :jm_add, [JR.get(this, :category)])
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
end


