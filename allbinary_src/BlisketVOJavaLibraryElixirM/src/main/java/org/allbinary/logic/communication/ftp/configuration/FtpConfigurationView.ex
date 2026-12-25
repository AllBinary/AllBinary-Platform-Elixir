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
# package org.allbinary.logic.communication.ftp.configuration

defmodule FtpConfigurationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setFtpConfigurationInterface), do: FtpConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ftpConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N68731(this, p_node)
      true -> jctor_N69285(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N68731, [Node]}, {:jctor_N69285, [FtpConfigurationInterface]}]


  def jctor_N68731(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setFtpConfigurationInterface, [FtpConfiguration.jnew()])
        l_chileNodeList = JR.call(p_node, :jm_getChildNodes, [])
        l_server = DomNodeHelper.jm_getTextNodeValue(FtpConfigurationData.jstatic_SERVER(), l_chileNodeList)
        JR.call(JR.call(this, :jm_getFtpConfigurationInterface, []), :jm_setServer, [l_server])
        l_userName = DomNodeHelper.jm_getTextNodeValue(FtpConfigurationData.jstatic_USERNAME(), l_chileNodeList)
        JR.call(JR.call(this, :jm_getFtpConfigurationInterface, []), :jm_setUserName, [l_userName])
        l_password = DomNodeHelper.jm_getTextNodeValue(FtpConfigurationData.jstatic_PASSWORD(), l_chileNodeList)
        JR.call(JR.call(this, :jm_getFtpConfigurationInterface, []), :jm_setPassword, [l_password])
        l_path = DomNodeHelper.jm_getTextNodeValue(FtpConfigurationData.jstatic_PATH(), l_chileNodeList)
        JR.call(JR.call(this, :jm_getFtpConfigurationInterface, []), :jm_setPath, [l_path])
    end)
  end

  def jctor_N69285(this, p_ftpConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setFtpConfigurationInterface, [p_ftpConfigurationInterface])
    end)
  end



  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ftpConfigurationMapping = FtpConfigurationMapping.jnew(JR.call(this, :jm_getFtpConfigurationInterface, []))
        l_hashMap = JR.call(l_ftpConfigurationMapping, :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, FtpConfigurationData.jstatic_NAME(), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end


  def jm_getFtpConfigurationInterface(this) do
    _ = this
    JR.get(this, :ftpConfigurationInterface)
  end


  def jm_setFtpConfigurationInterface(this, p_ftpConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpConfigurationInterface, p_ftpConfigurationInterface)
    end)
  end
end


