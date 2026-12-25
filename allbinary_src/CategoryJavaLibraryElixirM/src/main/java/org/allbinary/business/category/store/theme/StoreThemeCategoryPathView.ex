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

defmodule StoreThemeCategoryPathView do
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
        StoreThemeCategoryPathView.jinitfields(this)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(CategoryView, :jm_toXmlNode, [this, p_document])
        l_storeThemeCategoryInterface = JR.call(this, :jm_getCategoryInterface, [])
        l_themeArray = JR.call(JR.call(l_storeThemeCategoryInterface, :jm_getThemes, []), :jm_toArray, [])
        l_size = JR.alength(l_themeArray)
        (jloop_n69979 = fn jloop_n69979, l_i ->
          if (l_i < l_size) do
            l_themeValidation = JR.aget(l_themeArray, l_i)
            l_domNodeInterface = ThemePropertiesView.jnew(l_themeValidation)
            JR.call(l_node, :jm_appendChild, [JR.call(l_domNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n69979.(jloop_n69979, JR.int32(l_i + 1))
          end
        end
        jloop_n69979.(jloop_n69979, 0))
        throw({:jreturn, l_node})
    end)
  end
end


