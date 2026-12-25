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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

defmodule GenericProfileAction do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setGenericProfileActionScript), do: GenericProfileActionScript
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :genericProfileActionScript, nil)
    JR.put(this, :genericProfileActionJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_genericProfileActionJPanel, p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionJPanel, p_node)
    this
  end

  def jinit(this, p_genericProfileActionJPanel, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_actionNameNode = DomSearchHelper.jm_getNode(GenericProfileActionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNameNode != nil) do
            JR.rput(this, :name, DomNodeHelper.jm_getTextNodeValue(l_actionNameNode))
        else
            throw({:jexception, JR.exception("Exception", "Profile Action Name Node Null")})
        end
        JR.call(this, :jm_setGenericProfileActionScript, [GenericProfileActionScript.jnew(JR.get(this, :genericProfileActionJPanel), p_node)])
    end)
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.call(this, :jm_setGenericProfileActionScript, [GenericProfileActionScript.jnew(JR.get(this, :genericProfileActionJPanel))])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [GenericProfileActionData.jstatic_NAME(), JR.get(this, :name)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createNodeWithValueNodes(p_document, GenericProfileActionData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))
        JR.call(l_node, :jm_appendChild, [JR.call(JR.implicit(this, __MODULE__, :jm_getGenericProfileActionScript, []), :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end


  def jm_getGenericProfileActionScript(this) do
    _ = this
    JR.get(this, :genericProfileActionScript)
  end


  def jm_setGenericProfileActionScript(this, p_genericProfileActionScript) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionScript, p_genericProfileActionScript)
    end)
  end
end


