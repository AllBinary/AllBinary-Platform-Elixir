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
# package org.allbinary.input.automation.module.configuration

defmodule InputAutomationModuleConfigurations do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: InputAutomationModuleConfiguration
  def jparam_type(:jm_remove), do: InputAutomationModuleConfiguration
  def jparam_type(:jm_setHashMap), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_abeClientInformation, p_file) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_file)
    this
  end

  def jinit(this, p_abeClientInformation, p_file) do
    cond do
      JR.instance_of(p_file, J.File) -> jctor_N70611(this, p_abeClientInformation, p_file)
      true -> jctor_N71520(this, p_abeClientInformation, p_file)
    end
  end
  def jctors_2(), do: [{:jctor_N70611, [AbeClientInformationInterface, J.File]}, {:jctor_N71520, [AbeClientInformationInterface, Document]}]


  def jctor_N70611(this, p_abeClientInformation, p_file) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHashMap, [J.HashMap.jnew()])
        l_bytes = JR.anew(100000, 0, "B")
        l_idFile = FileInputStream.jnew(p_file)
        l_length = JR.call(l_idFile, :jm_read, [l_bytes])
        l_data = JR.new_string(l_bytes)
        l_endIndex = JR.call(l_data, :jm_lastIndexOf, [?>])
        l_document = DomDocumentHelper.jm_create(JR.substring(l_data, 0, JR.int32(l_endIndex + 1)))
        l_nodeList = JR.call(l_document, :jm_getElementsByTagName, [NewInputAutomationModulesData.jstatic_NAME()])
        if (JR.call(l_nodeList, :jm_getLength, []) > 0) do
            l_nameNodeList = JR.call(l_document, :jm_getElementsByTagName, [InputAutomationModuleData.jstatic_NAME()])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Module(s) Specified: " <> JR.str(JR.call(l_nameNodeList, :jm_getLength, [])), this, "Contructor"])
            (jloop_n71249 = fn jloop_n71249, l_index ->
              if (l_index < JR.call(l_nameNodeList, :jm_getLength, [])) do
                l_node = JR.call(l_nameNodeList, :jm_item, [l_index])
                JR.call(this, :jm_add, [InputAutomationModuleConfiguration.jnew(p_abeClientInformation, l_node)])
                jloop_n71249.(jloop_n71249, JR.int32(l_index + 1))
              end
            end
            jloop_n71249.(jloop_n71249, 0))
        end
    end)
  end

  def jctor_N71520(this, p_abeClientInformation, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHashMap, [J.HashMap.jnew()])
        l_nameNodeList = JR.call(p_document, :jm_getElementsByTagName, [InputAutomationModuleData.jstatic_NAME()])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Module(s) Specified: " <> JR.str(JR.call(l_nameNodeList, :jm_getLength, [])), this, "Contructor"])
        (jloop_n71685 = fn jloop_n71685, l_index ->
          if (l_index < JR.call(l_nameNodeList, :jm_getLength, [])) do
            l_node = JR.call(l_nameNodeList, :jm_item, [l_index])
            JR.call(this, :jm_add, [InputAutomationModuleConfiguration.jnew(p_abeClientInformation, l_node)])
            jloop_n71685.(jloop_n71685, JR.int32(l_index + 1))
          end
        end
        jloop_n71685.(jloop_n71685, 0))
    end)
  end



  def jnew(p_inputAutomationModuleConfigurationList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationModuleConfigurationList)
    this
  end

  def jinit(this, p_inputAutomationModuleConfigurationList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHashMap, [J.HashMap.jnew()])
        l_size = JR.call(p_inputAutomationModuleConfigurationList, :jm_size, [])
        JR.lset(f, :inputAutomationModuleConfiguration, nil)
        (jloop_n72057 = fn jloop_n72057, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :inputAutomationModuleConfiguration, JR.call(p_inputAutomationModuleConfigurationList, :jm_get, [l_index]))
            JR.call(this, :jm_add, [JR.lget(f, :inputAutomationModuleConfiguration)])
            jloop_n72057.(jloop_n72057, JR.int32(l_index + 1))
          end
        end
        jloop_n72057.(jloop_n72057, 0))
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHashMap, [J.HashMap.jnew()])
    end)
  end


  def jm_add(this, p_inputAutomationModuleConfiguration) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getHashMap, []), :jm_put, [JR.call(p_inputAutomationModuleConfiguration, :jm_getClassName, []), p_inputAutomationModuleConfiguration])
    end)
  end


  def jm_remove(this, p_inputAutomationModuleConfiguration) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getHashMap, []), :jm_remove, [JR.call(p_inputAutomationModuleConfiguration, :jm_getClassName, [])])
    end)
  end


  def jm_getHashMap(this) do
    _ = this
    JR.get(this, :hashMap)
  end


  def jm_setHashMap(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :hashMap, p_hashMap)
    end)
  end
end


