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
# package org.allbinary.business.category.properties

defmodule CategoryPropertiesView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :categoryPropertiesInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_categoryPropertiesInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryPropertiesInterface)
    this
  end

  def jinit(this, p_categoryPropertiesInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, p_categoryPropertiesInterface)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_categoryNode = JR.call(p_document, :jm_createElement, [JR.get(CategoryData.jm_getInstance(), :NAME)])
        l_newCategoryNode = l_categoryNode
        JR.call(l_newCategoryNode, :jm_setAttribute, [JR.get(CategoryData.jm_getInstance(), :LABEL), JR.call(JR.get(this, :categoryPropertiesInterface), :jm_getValue, [])])
        throw({:jreturn, l_categoryNode})
    end)
  end
end


