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

defmodule StoreThemeCategoryView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CategoryView
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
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


  def jnew(p_categoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryInterface)
    this
  end

  def jinit(this, p_categoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CategoryView.jinit(this, p_categoryInterface)
        StoreThemeCategoryView.jinitfields(this)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(CategoryView, :jm_toXmlNode, [this, p_document])
        l_storeThemeCategoryInterface = JR.call(this, :jm_getCategoryInterface, [])
        l_themeValidationArray = JR.call(JR.call(l_storeThemeCategoryInterface, :jm_getThemes, []), :jm_toArray, [])
        Arrays.jm_sort(l_themeValidationArray, ThemeComparator.jnew())
        l_size = JR.alength(l_themeValidationArray)
        (jloop_n69975 = fn jloop_n69975, l_index ->
          if (l_index < l_size) do
            l_themeValidation = JR.aget(l_themeValidationArray, l_index)
            JR.call(l_node, :jm_appendChild, [JR.call(l_themeValidation, :jm_toXmlNode, [p_document])])
            jloop_n69975.(jloop_n69975, JR.int32(l_index + 1))
          end
        end
        jloop_n69975.(jloop_n69975, 0))
        throw({:jreturn, l_node})
    end)
  end
end


