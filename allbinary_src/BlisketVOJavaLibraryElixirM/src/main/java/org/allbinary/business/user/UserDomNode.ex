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
# package org.allbinary.business.user

defmodule UserDomNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dataMappingInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_dataMappingInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dataMappingInterface)
    this
  end

  def jinit(this, p_dataMappingInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :dataMappingInterface, p_dataMappingInterface)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        l_hashMap = JR.call(JR.get(this, :dataMappingInterface), :jm_toHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_EMPTY_STRING])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENCRYPTION), l_EMPTY_STRING])
        JR.call(l_hashMap, :jm_put, [UserData.jstatic_PASSWORD(), l_EMPTY_STRING])
        throw({:jreturn, ModDomHelper.jm_createNameValueNodes(p_document, UserData.jstatic_NAME(), l_hashMap)})
    end)
  end


  def jm_toXmlDoc(this) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    nil
  end
end


