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
# package org.allbinary.input.automation.module.generic.configuration.profile

defmodule GenericProfile do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GenericProfileDataWorkerType
  def jparam_type(:jm_remove), do: GenericProfileDataWorkerType
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setGenericProfileActions), do: GenericProfileActions
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :vector, nil)
    JR.put(this, :genericProfileActions, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.rput(this, :vector, BasicArrayListD.jnew())
    end)
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [DomNodeHelper.jm_getTextNodeValue(p_node)])
        JR.rput(this, :vector, BasicArrayListD.jnew())
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(JR.call(this, :jm_getName, [])) <> " Child Nodes: " <> JR.str(JR.call(l_nodeList, :jm_getLength, [])), this, "Contructor"])
        (jloop_n72622 = fn jloop_n72622, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_profileNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_profileNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileDataWorkerData.jstatic_NAME()]) == 0) do
                l_genericProfileDataWorkerType = GenericProfileDataWorkerType.jm_getInstance(l_profileNode)
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding GenericProfileDataWorkerType: " <> JR.str(JR.call(l_genericProfileDataWorkerType, :jm_toString, [])), this, "Contructor"])
                JR.call(JR.get(this, :vector), :jm_add, [l_genericProfileDataWorkerType])
            end
            jloop_n72622.(jloop_n72622, JR.int32(l_index + 1))
          end
        end
        jloop_n72622.(jloop_n72622, 0))
    end)
  end
  def jctors_1(), do: [{:jctor_N72411, [Node]}, {:jctor_N73001, [String]}]


  def jctor_N72411(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [DomNodeHelper.jm_getTextNodeValue(p_node)])
        JR.rput(this, :vector, BasicArrayListD.jnew())
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Name: " <> JR.str(JR.call(this, :jm_getName, [])) <> " Child Nodes: " <> JR.str(JR.call(l_nodeList, :jm_getLength, [])), this, "Contructor"])
        (jloop_n72622 = fn jloop_n72622, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_profileNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_profileNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileDataWorkerData.jstatic_NAME()]) == 0) do
                l_genericProfileDataWorkerType = GenericProfileDataWorkerType.jm_getInstance(l_profileNode)
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding GenericProfileDataWorkerType: " <> JR.str(JR.call(l_genericProfileDataWorkerType, :jm_toString, [])), this, "Contructor"])
                JR.call(JR.get(this, :vector), :jm_add, [l_genericProfileDataWorkerType])
            end
            jloop_n72622.(jloop_n72622, JR.int32(l_index + 1))
          end
        end
        jloop_n72622.(jloop_n72622, 0))
    end)
  end

  def jctor_N73001(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.rput(this, :vector, BasicArrayListD.jnew())
    end)
  end



  def jm_getGenericProfileDataWorkerTypeVector(this) do
    _ = this
    JR.get(this, :vector)
  end


  def jm_add(this, p_genericProfileDataWorkerType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :vector), :jm_contains, [p_genericProfileDataWorkerType]) do
            JR.call(JR.get(this, :vector), :jm_add, [p_genericProfileDataWorkerType])
        end
    end)
  end


  def jm_remove(this, p_genericProfileDataWorkerType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :vector), :jm_remove, [p_genericProfileDataWorkerType])
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createTextNode(p_document, GenericProfileData.jstatic_NAME(), JR.get(this, :name))
        l_size = JR.call(JR.get(this, :vector), :jm_size, [])
        (jloop_n73481 = fn jloop_n73481, l_index ->
          if (l_index < l_size) do
            l_genericProfileDataWorkerType = JR.call(JR.get(this, :vector), :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_genericProfileDataWorkerType, :jm_toXmlNode, [p_document])])
            jloop_n73481.(jloop_n73481, JR.int32(l_index + 1))
          end
        end
        jloop_n73481.(jloop_n73481, 0))
        throw({:jreturn, l_node})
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


  def jm_getGenericProfileActions(this) do
    _ = this
    JR.get(this, :genericProfileActions)
  end


  def jm_setGenericProfileActions(this, p_genericProfileActions) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActions, p_genericProfileActions)
    end)
  end
end


