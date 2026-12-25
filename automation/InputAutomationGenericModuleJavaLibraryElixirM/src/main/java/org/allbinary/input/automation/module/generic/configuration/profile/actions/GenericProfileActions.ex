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

defmodule GenericProfileActions do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface, DomDocumentMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: GenericProfileActionsJPanel
  def jparam_type(:jm_getFile), do: String
  def jparam_type(:jm_fileInit), do: FileInputStream
  def jparam_type(:jm_initActions), do: NodeList
  def jparam_type(:jm_getAction), do: String
  def jparam_type(:jm_add), do: String
  def jparam_type(:jm_remove), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setGenericProfileActionsJPanel), do: GenericProfileActionsJPanel
  def jparam_type(:jm_setHashMap), do: J.HashMap
  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil

def jstatic_DEFAULT_PROFILE_ACTIONS_PATH(), do: JR.static_get(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, fn -> nil end)
  def jstatic_set_DEFAULT_PROFILE_ACTIONS_PATH(value), do: JR.static_put(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, fn -> jstatic_set_DEFAULT_PROFILE_ACTIONS_PATH(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()) <> "actions/") end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonFileStrings, nil)
    JR.put(this, :name, nil)
    JR.put(this, :genericProfileActionsJPanel, nil)
    JR.put(this, :actionsDefaultListModelHelper, nil)
    JR.put(this, :hashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonFileStrings, CommonDataFileStrings.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_genericProfileActionsJPanel, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionsJPanel, p_name)
    this
  end

  def jinit(this, p_genericProfileActionsJPanel, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        __MODULE__.jm_init(this, p_genericProfileActionsJPanel)
        __MODULE__.jm_load(this)
    end)
  end


  def jnew(p_genericProfileActionsJPanel, p_abPath, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionsJPanel, p_abPath, p_name)
    this
  end

  def jinit(this, p_genericProfileActionsJPanel, p_abPath, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    cond do
      JR.instance_of(p_abPath, AbPath) -> jctor_N74211(this, p_genericProfileActionsJPanel, p_abPath, p_name)
      true -> jctor_N74365(this, p_genericProfileActionsJPanel, p_abPath, p_name)
    end
  end
  def jctors_3(), do: [{:jctor_N74211, [GenericProfileActionsJPanel, AbPath, String]}, {:jctor_N74365, [GenericProfileActionsJPanel, FileInputStream, String]}]


  def jctor_N74211(this, p_genericProfileActionsJPanel, p_abPath, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        __MODULE__.jm_init(this, p_genericProfileActionsJPanel)
        __MODULE__.jm_load(this)
    end)
  end

  def jctor_N74365(this, p_genericProfileActionsJPanel, p_fileInputStream, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        __MODULE__.jm_init(this, p_genericProfileActionsJPanel)
        __MODULE__.jm_fileInit(this, p_fileInputStream)
    end)
  end



  def jm_init(this, p_genericProfileActionsJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setGenericProfileActionsJPanel, [p_genericProfileActionsJPanel])
        JR.rput(this, :actionsDefaultListModelHelper, DefaultListModelHelper.jnew())
        JR.call(this, :jm_setHashMap, [J.HashMap.jnew()])
    end)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_idFile = FileOutputStream.jnew(JR.str(GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH()) <> JR.str(JR.implicit(this, __MODULE__, :jm_getName, [])) <> JR.str(JR.get(JR.get(this, :commonFileStrings), :_XML)))
        l_idOutData = DataOutputStream.jnew(l_idFile)
        JR.call(l_idOutData, :jm_writeBytes, [XmlDocumentHelper.jm_toString(JR.call(this, :jm_toXmlDoc, []))])
    end)
  end


  def jm_getFile(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileName = JR.str(GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH()) <> JR.str(p_name) <> JR.str(JR.get(JR.get(this, :commonFileStrings), :_XML))
        throw({:jreturn, J.File.jnew(l_fileName)})
    end)
  end


  def jm_load(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_file = JR.call(this, :jm_getFile, [JR.implicit(this, __MODULE__, :jm_getName, [])])
        if JR.call(l_file, :jm_isFile, []) do
            l_idFile = FileInputStream.jnew(l_file)
            __MODULE__.jm_fileInit(this, l_idFile)
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Profile: " <> JR.str(JR.call(l_file, :jm_getAbsolutePath, [])), this, "Contructor"])
        end
    end)
  end


  def jm_fileInit(this, p_fileInputStream) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_bytes = JR.anew(100000, 0, "B")
        l_length = JR.call(p_fileInputStream, :jm_read, [l_bytes])
        l_data = JR.new_string(l_bytes)
        l_endIndex = JR.call(l_data, :jm_lastIndexOf, [?>])
        l_document = DomDocumentHelper.jm_create(JR.substring(l_data, 0, JR.int32(l_endIndex + 1)))
        l_nameNodeList = JR.call(l_document, :jm_getElementsByTagName, [GenericProfileActionsData.jstatic_NAME()])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Profiles Specified: " <> JR.str(JR.call(l_nameNodeList, :jm_getLength, [])), this, "Contructor"])
        (jloop_n75717 = fn jloop_n75717, l_index ->
          if (l_index < JR.call(l_nameNodeList, :jm_getLength, [])) do
            l_node = JR.call(l_nameNodeList, :jm_item, [l_index])
            l_nodeList = JR.call(l_node, :jm_getChildNodes, [])
            if (l_nodeList != nil) do
                __MODULE__.jm_initActions(this, l_nodeList)
            else
                throw({:jexception, JR.exception("Exception", JR.str(GenericProfileActionData.jstatic_NAME()) <> " Name Node Node Children")})
            end
            jloop_n75717.(jloop_n75717, JR.int32(l_index + 1))
          end
        end
        jloop_n75717.(jloop_n75717, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Loaded: " <> JR.str(JR.call(JR.call(this, :jm_getHashMap, []), :jm_size, [])) <> " Configuration Profile Action(s)", this, "Contructor"])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
    end)
  end


  def jm_initActions(this, p_nodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n76149 = fn jloop_n76149, l_index ->
          if (l_index < JR.call(p_nodeList, :jm_getLength, [])) do
            l_actionNode = JR.call(p_nodeList, :jm_item, [l_index])
            if (l_actionNode != nil) do
                l_genericConfigurationProfileAction = GenericProfileAction.jnew(JR.call(JR.call(this, :jm_getGenericProfileActionsJPanel, []), :jm_getGenericProfileActionJPanel, []), l_actionNode)
                JR.call(JR.call(this, :jm_getHashMap, []), :jm_put, [JR.call(l_genericConfigurationProfileAction, :jm_getName, []), l_genericConfigurationProfileAction])
                JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_add, [JR.call(l_genericConfigurationProfileAction, :jm_getName, [])])
            else
                throw({:jexception, JR.exception("Exception", JR.str(GenericProfileActionData.jstatic_NAME()) <> " Node Null")})
            end
            jloop_n76149.(jloop_n76149, JR.int32(l_index + 1))
          end
        end
        jloop_n76149.(jloop_n76149, 0))
    end)
  end


  def jm_getDefaultListModelHelper(this) do
    _ = this
    JR.get(this, :actionsDefaultListModelHelper)
  end


  def jm_getAction(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    JR.call(JR.call(this, :jm_getHashMap, []), :jm_get, [p_string])
  end


  def jm_add(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_genericProfileAction = GenericProfileAction.jnew(p_name)
        JR.call(JR.call(this, :jm_getHashMap, []), :jm_put, [JR.call(l_genericProfileAction, :jm_getName, []), l_genericProfileAction])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_add, [JR.call(l_genericProfileAction, :jm_getName, [])])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
        JR.call(this, :jm_save, [])
    end)
  end


  def jm_remove(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getHashMap, []), :jm_remove, [p_name])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_remove, [p_name])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
        JR.call(this, :jm_save, [])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfileActionsData.jstatic_NAME()])
        l_set = JR.call(JR.call(this, :jm_getHashMap, []), :jm_keySet, [])
        l_actionNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_actionNameArray)
        (jloop_n77483 = fn jloop_n77483, l_index ->
          if (l_index < l_size) do
            l_nextActionName = JR.aget(l_actionNameArray, l_index)
            l_nextGenericProfileAction = JR.call(this, :jm_getAction, [l_nextActionName])
            JR.call(l_node, :jm_appendChild, [JR.call(l_nextGenericProfileAction, :jm_toXmlNode, [p_document])])
            jloop_n77483.(jloop_n77483, JR.int32(l_index + 1))
          end
        end
        jloop_n77483.(jloop_n77483, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = DomDocumentHelper.jm_create()
        l_node = JR.call(this, :jm_toXmlNode, [l_document])
        JR.call(l_document, :jm_appendChild, [l_node])
        throw({:jreturn, l_document})
    end)
  end


  def jm_getGenericProfileActionsJPanel(this) do
    _ = this
    JR.get(this, :genericProfileActionsJPanel)
  end


  def jm_setGenericProfileActionsJPanel(this, p_genericProfileActionsJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionsJPanel, p_genericProfileActionsJPanel)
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
end


