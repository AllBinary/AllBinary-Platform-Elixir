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
# package org.allbinary.data.tree.dom

defmodule DirectoryDataModel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface, TransformInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTransformDocumentInterface), do: TransformDocumentInterface
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :fileBasicArrayList, nil)
    JR.put(this, :transformDocumentInterface, nil)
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


  def jnew(p_file) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_file)
    this
  end

  def jinit(this, p_file) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileBasicArrayList, JR.call(Directory.jm_getInstance(), :jm_search, [p_file]))
        JR.rput(this, :transformDocumentInterface, TransformDocumentFactory.jm_getInstance())
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    JR.get(this, :NO_TYPE)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    nil
  end


  def jm_setTransformDocumentInterface(this, p_transformDocumentInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :transformDocumentInterface, p_transformDocumentInterface)
    end)
  end


  def jm_getTransformDocumentInterface(this) do
    _ = this
    JR.get(this, :transformDocumentInterface)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_dirNode = JR.call(p_document, :jm_createElement, ["dir"])
        l_size = JR.call(JR.get(this, :fileBasicArrayList), :jm_size, [])
        JR.lset(f, :nextFile, nil)
        JR.lset(f, :fileNode, nil)
        (jloop_n71052 = fn jloop_n71052, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextFile, JR.call(JR.get(this, :fileBasicArrayList), :jm_get, [l_index]))
            JR.lset(f, :fileNode, JR.call(FileDomDataModel.jnew(JR.lget(f, :nextFile)), :jm_toXmlNode, [p_document]))
            JR.call(l_dirNode, :jm_appendChild, [JR.lget(f, :fileNode)])
            jloop_n71052.(jloop_n71052, JR.int32(l_index + 1))
          end
        end
        jloop_n71052.(jloop_n71052, 0))
        throw({:jreturn, l_dirNode})
    end)
  end


  def jm_toXmlDoc(this) do
    _ = this
    JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, [])
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(this, :jm_toXmlNode, [JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, [])])
        JR.call(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getBaseNode, []), :jm_appendChild, [l_node])
        throw({:jreturn, XmlDocumentHelper.jm_toString(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, []))})
    end)
  end
end


