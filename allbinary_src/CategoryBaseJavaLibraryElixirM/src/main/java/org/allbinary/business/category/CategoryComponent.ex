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
# package org.allbinary.business.category

defmodule CategoryComponent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CategoryView
  def jinterfaces(), do: [TransformInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTransformDocumentInterface), do: TransformDocumentInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :NO_TYPE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :NO_TYPE, 0)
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
        CategoryComponent.jinitfields(this)
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    JR.get(this, :NO_TYPE)
  end


  def jm_getTransformDocumentInterface(this) do
    _ = this
    nil
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    nil
  end


  def jm_setTransformDocumentInterface(this, p_viewDocumentInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = DomDocumentHelper.jm_create()
        JR.call(l_document, :jm_appendChild, [JR.call(CategoryView.jnew(JR.call(this, :jm_getCategoryInterface, [])), :jm_toXmlNode, [l_document])])
        throw({:jreturn, l_document})
    end)
  end


  def jm_view(this) do
    _ = this
    nil
  end
end


