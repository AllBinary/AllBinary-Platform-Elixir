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
# package org.allbinary.business.context.configuration

defmodule ContextConfigurationDomDocumentMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomDocumentMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :contextConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_contextConfigurationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_contextConfigurationInterface)
    this
  end

  def jinit(this, p_contextConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :contextConfigurationInterface, p_contextConfigurationInterface)
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = DomDocumentHelper.jm_create()
        l_node = JR.call(ContextConfigurationView.jnew(JR.get(this, :contextConfigurationInterface)), :jm_toXmlNode, [l_document])
        JR.call(l_document, :jm_appendChild, [l_node])
        throw({:jreturn, l_document})
    end)
  end


  def jm_toDomDocumentString(this) do
    _ = this
    XmlDocumentHelper.jm_toString(JR.call(this, :jm_toXmlDoc, []))
  end
end


