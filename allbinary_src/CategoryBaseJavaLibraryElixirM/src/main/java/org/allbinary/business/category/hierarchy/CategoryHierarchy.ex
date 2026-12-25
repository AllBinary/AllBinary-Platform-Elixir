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
# package org.allbinary.business.category.hierarchy

defmodule CategoryHierarchy do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CategoryHierarchyInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setParent), do: CategoryInterface
  def jparam_type(:jm_setRoot), do: CategoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rootCategoryInterface, nil)
    JR.put(this, :parentCategoryInterface, nil)
    JR.put(this, :level, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_rootCategoryInterface, p_parentCategoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rootCategoryInterface, p_parentCategoryInterface)
    this
  end

  def jinit(this, p_rootCategoryInterface, p_parentCategoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :level, 0)
        JR.call(this, :jm_setRoot, [p_rootCategoryInterface])
        JR.call(this, :jm_setParent, [p_parentCategoryInterface])
    end)
  end


  def jnew(p_rootCategoryInterface, p_parentCategoryInterface, p_level) when is_integer(p_level) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_level)
    this
  end

  def jnew(p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap)
    this
  end

  def jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :level, p_level)
        JR.call(this, :jm_setRoot, [p_rootCategoryInterface])
        JR.call(this, :jm_setParent, [p_parentCategoryInterface])
    end)
  end

  def jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_levelString = JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.call(p_categoryPropertiesHashMap, :jm_get, [JR.get(CategoryData.jm_getInstance(), :LEVEL)])])
        JR.put(this, :level, JR.call(l_levelString, :jm_intValue, []))
        JR.call(this, :jm_setRoot, [p_rootCategoryInterface])
        JR.call(this, :jm_setParent, [p_parentCategoryInterface])
    end)
  end
  def jctors_3(), do: [{:jctor_N67565, [CategoryInterface, CategoryInterface, nil]}, {:jctor_N67717, [CategoryInterface, CategoryInterface, J.HashMap]}]


  def jctor_N67565(this, p_rootCategoryInterface, p_parentCategoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :level, p_level)
        JR.call(this, :jm_setRoot, [p_rootCategoryInterface])
        JR.call(this, :jm_setParent, [p_parentCategoryInterface])
    end)
  end

  def jctor_N67717(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_levelString = JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.call(p_categoryPropertiesHashMap, :jm_get, [JR.get(CategoryData.jm_getInstance(), :LEVEL)])])
        JR.put(this, :level, JR.call(l_levelString, :jm_intValue, []))
        JR.call(this, :jm_setRoot, [p_rootCategoryInterface])
        JR.call(this, :jm_setParent, [p_parentCategoryInterface])
    end)
  end



  def jm_getLevel(this) do
    _ = this
    JR.get(this, :level)
  end


  def jm_getLevelString(this) do
    _ = this
    JR.str(JR.get(this, :level))
  end


  def jm_setLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :level, p_level)
    end)
  end


  def jm_setParent(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :parentCategoryInterface, p_categoryInterface)
    end)
  end


  def jm_setRoot(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rootCategoryInterface, p_categoryInterface)
    end)
  end


  def jm_getRoot(this) do
    _ = this
    JR.get(this, :rootCategoryInterface)
  end


  def jm_getParent(this) do
    _ = this
    JR.get(this, :parentCategoryInterface)
  end
end


