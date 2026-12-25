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
# package org.allbinary.business.category.store.theme

defmodule StoreThemeCategory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Category
  def jinterfaces(), do: [StoreThemeCategoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addThemes), do: Node
  def jparam_type(:jm_addTheme), do: ThemeValidation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :transformInfoInterface, nil)
    JR.put(this, :themeVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_transformInfoInterface, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_categoryPropertiesFactoryInterface, p_level)
    this
  end

  def jinit(this, p_transformInfoInterface, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_categoryPropertiesFactoryInterface, p_level)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
    end)
  end


  def jnew(p_transformInfoInterface, p_node, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_node, p_categoryPropertiesFactoryInterface, p_level)
    this
  end

  def jnew(p_transformInfoInterface, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
    this
  end

  def jinit(this, p_transformInfoInterface, p_node, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_categoryPropertiesFactoryInterface, p_level)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
        JR.call(this, :jm_addThemes, [p_node])
    end)
  end

  def jinit(this, p_transformInfoInterface, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
    end)
  end
  def jctors_4(), do: [{:jctor_N71854, [TransformInfoInterface, CategoryInterface, CategoryInterface, CategoryPropertiesFactoryInterface]}, {:jctor_N72054, [TransformInfoInterface, Node, CategoryPropertiesFactoryInterface, nil]}]


  def jctor_N71854(this, p_transformInfoInterface, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
    end)
  end

  def jctor_N72054(this, p_transformInfoInterface, p_node, p_categoryPropertiesFactoryInterface, p_level) when is_integer(p_level) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_categoryPropertiesFactoryInterface, p_level)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
        JR.call(this, :jm_addThemes, [p_node])
    end)
  end



  def jnew(p_transformInfoInterface, p_node, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_node, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
    this
  end

  def jinit(this, p_transformInfoInterface, p_node, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Category.jinit(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesFactoryInterface)
        StoreThemeCategory.jinitfields(this)
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
        JR.call(this, :jm_addThemes, [p_node])
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_addThemes(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_themesNode = DomSearchHelper.jm_getNode(JR.get(ThemesData.jm_getInstance(), :NAME), JR.call(p_node, :jm_getChildNodes, []))
        l_nodeList = JR.call(l_themesNode, :jm_getChildNodes, [])
        (jloop_n72689 = fn jloop_n72689, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_themeNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_themeNode, :jm_getNodeName, []), :jm_compareTo, [JR.get(ThemeData.jm_getInstance(), :NAME)]) == 0) do
                JR.call(JR.get(this, :themeVector), :jm_add, [ThemeValidation.jnew(this, l_themeNode)])
            end
            jloop_n72689.(jloop_n72689, JR.int32(l_index + 1))
          end
        end
        jloop_n72689.(jloop_n72689, 0))
    end)
  end


  def jm_addTheme(this, p_themeValidation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :themeVector), :jm_add, [p_themeValidation])
    end)
  end


  def jm_getThemes(this) do
    _ = this
    JR.get(this, :themeVector)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.scall(Category, :jm_isValid, [this]), :jm_booleanValue, []) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryHashMap = JR.scall(Category, :jm_toHashMap, [this])
        JR.call(l_categoryHashMap, :jm_put, [JR.get(ThemesData.jm_getInstance(), :NAME), JR.get(this, :themeVector)])
        throw({:jreturn, l_categoryHashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryVector = JR.scall(Category, :jm_toVector, [this])
        throw({:jreturn, l_categoryVector})
    end)
  end
end


