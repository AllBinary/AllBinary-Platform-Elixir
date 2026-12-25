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

defmodule StoreThemeCategoriesView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :categoryInterface, nil)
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryInterface, p_categoryInterface)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(StoreThemeCategoryView.jnew(JR.get(this, :categoryInterface)), :jm_toXmlNode, [p_document])
        l_childArray = JR.call(JR.call(JR.get(this, :categoryInterface), :jm_getChildNodes, []), :jm_toArray, [])
        l_size = JR.alength(l_childArray)
        (jloop_n69336 = fn jloop_n69336, l_i ->
          if (l_i < l_size) do
            l_childCategoryInterface = JR.aget(l_childArray, l_i)
            l_childCategoryNode = JR.call(StoreThemeCategoriesView.jnew(l_childCategoryInterface), :jm_toXmlNode, [p_document])
            JR.call(l_node, :jm_appendChild, [l_childCategoryNode])
            jloop_n69336.(jloop_n69336, JR.int32(l_i + 1))
          end
        end
        jloop_n69336.(jloop_n69336, 0))
        throw({:jreturn, l_node})
    end)
  end
end


