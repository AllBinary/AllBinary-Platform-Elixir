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
# package org.allbinary.logic.communication.log.config

defmodule LogConfig do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setDescription), do: String
  def jparam_type(:jm_setPath), do: String
  def jparam_type(:jm_setFileName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :isEnabled, false)
    JR.put(this, :name, nil)
    JR.put(this, :description, nil)
    JR.put(this, :path, nil)
    JR.put(this, :fileName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_aName, p_aDescription, p_aPath, p_aFileName) when (is_binary(p_aName) or is_nil(p_aName)) and (is_binary(p_aDescription) or is_nil(p_aDescription)) and (is_binary(p_aPath) or is_nil(p_aPath)) and (is_binary(p_aFileName) or is_nil(p_aFileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aName, p_aDescription, p_aPath, p_aFileName)
    this
  end

  def jinit(this, p_aName, p_aDescription, p_aPath, p_aFileName) when (is_binary(p_aName) or is_nil(p_aName)) and (is_binary(p_aDescription) or is_nil(p_aDescription)) and (is_binary(p_aPath) or is_nil(p_aPath)) and (is_binary(p_aFileName) or is_nil(p_aFileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :isEnabled, false)
        JR.rput(this, :name, p_aName)
        JR.rput(this, :description, p_aDescription)
        JR.rput(this, :path, p_aPath)
        JR.rput(this, :fileName, p_aFileName)
    end)
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_enabledValueNode = DomSearchHelper.jm_getNode(JR.get(EntryData.jm_getInstance(), :ENABLE), JR.call(p_node, :jm_getChildNodes, []))
        l_isEnabledString = DomNodeHelper.jm_getTextNodeValue(l_enabledValueNode)
        JR.put(this, :isEnabled, JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [l_isEnabledString]))
        l_logConfigData = LogConfigData.jm_getInstance()
        l_nameValueNode = DomSearchHelper.jm_getNode(JR.get(l_logConfigData, :NAME), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :name, DomNodeHelper.jm_getTextNodeValue(l_nameValueNode))
        l_descriptionValueNode = DomSearchHelper.jm_getNode(JR.get(l_logConfigData, :DESCRIPTION), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :description, DomNodeHelper.jm_getTextNodeValue(l_descriptionValueNode))
        l_fileValueNode = DomSearchHelper.jm_getNode(JR.get(l_logConfigData, :FILE), JR.call(p_node, :jm_getChildNodes, []))
        JR.rput(this, :fileName, DomNodeHelper.jm_getTextNodeValue(l_fileValueNode))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_isEnabled(this) do
    _ = this
    JR.get(this, :isEnabled)
  end


  def jm_enable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isEnabled, true)
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isEnabled, false)
    end)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
  end


  def jm_getFileName(this) do
    _ = this
    JR.get(this, :fileName)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end


  def jm_setDescription(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :description, p_value)
    end)
  end


  def jm_setPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :path, p_value)
    end)
  end


  def jm_setFileName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fileName, p_value)
    end)
  end


  def jm_getDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getFileName, [])])
        l_file = AbFile.jm_createAbFile(JR.call(l_stringBuffer, :jm_toString, []))
        l_document = DomDocumentHelper.jm_create(AbFileLocalInputStream.jnew(l_file))
        throw({:jreturn, l_document})
    end)
  end


  def jm_getTypeVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logKeyVector = BasicArrayListD.jnew()
        l_document = __MODULE__.jm_getDoc(this)
        l_logConfigTypesNodeList = JR.call(l_document, :jm_getElementsByTagName, [JR.get(LogConfigTypesData.jm_getInstance(), :NAME)])
        l_logConfigTypesNode = JR.call(l_logConfigTypesNodeList, :jm_item, [0])
        l_logConfigTypeNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(LogConfigTypeData.jm_getInstance(), :NAME), JR.call(l_logConfigTypesNode, :jm_getChildNodes, []))
        l_size = JR.call(l_logConfigTypeNodeVector, :jm_size, [])
        (jloop_n74428 = fn jloop_n74428, l_i ->
          if (l_i < l_size) do
            l_node = JR.call(l_logConfigTypeNodeVector, :jm_get, [l_i])
            l_logType = LogConfigTypes.jm_getInstance(l_node)
            JR.call(l_logKeyVector, :jm_add, [l_logType])
            jloop_n74428.(jloop_n74428, JR.int32(l_i + 1))
          end
        end
        jloop_n74428.(jloop_n74428, 0))
        throw({:jreturn, l_logKeyVector})
    end)
  end
end


