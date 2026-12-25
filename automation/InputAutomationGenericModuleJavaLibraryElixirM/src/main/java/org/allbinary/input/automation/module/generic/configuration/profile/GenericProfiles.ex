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

defmodule GenericProfiles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface, DomDocumentMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initProfiles), do: Node
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_add), do: String
  def jparam_type(:jm_remove), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_DEFAULT_PROFILES_PATH(), do: "./modules/configs/profiles/"
  def jstatic_set_DEFAULT_PROFILES_PATH(value), do: JR.static_put(__MODULE__, :DEFAULT_PROFILES_PATH, value)
def jstatic_DEFAULT_PROFILE_ACTIONS_PATH(), do: JR.static_get(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, fn -> nil end)
  def jstatic_set_DEFAULT_PROFILE_ACTIONS_PATH(value), do: JR.static_put(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, value)
def jstatic_DEFAULT_FILE(), do: JR.static_get(__MODULE__, :DEFAULT_FILE, fn -> nil end)
  def jstatic_set_DEFAULT_FILE(value), do: JR.static_put(__MODULE__, :DEFAULT_FILE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT_PROFILE_ACTIONS_PATH, fn -> jstatic_set_DEFAULT_PROFILE_ACTIONS_PATH(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()) <> "actions/") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT_FILE, fn -> jstatic_set_DEFAULT_FILE(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()) <> "profiles.xml") end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :profilesDefaultListModelHelper, nil)
    JR.put(this, :fileName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileName)
    this
  end

  def jinit(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileName, p_fileName)
        JR.rput(this, :profilesDefaultListModelHelper, DefaultListModelHelper.jnew())
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        if JR.call(J.File.jnew(p_fileName), :jm_isFile, []) do
            l_bytes = JR.anew(100000, 0, "B")
            l_idFile = FileInputStream.jnew(p_fileName)
            l_length = JR.call(l_idFile, :jm_read, [l_bytes])
            l_data = JR.new_string(l_bytes)
            l_endIndex = JR.call(l_data, :jm_lastIndexOf, [?>])
            l_document = DomDocumentHelper.jm_create(JR.substring(l_data, 0, JR.int32(l_endIndex + 1)))
            l_nodeList = JR.call(l_document, :jm_getElementsByTagName, [GenericProfilesData.jstatic_NAME()])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Profiles Specified: " <> JR.str(JR.call(l_nodeList, :jm_getLength, [])), this, "Contructor"])
            if (l_nodeList != nil) do
                __MODULE__.jm_initProfiles(this, JR.call(l_nodeList, :jm_item, [0]))
            else
                throw({:jexception, JR.exception("Exception", JR.str(GenericProfileActionData.jstatic_NAME()) <> " Name Node Node Children")})
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Loaded: " <> JR.str(JR.call(JR.get(this, :hashMap), :jm_size, [])) <> " Configuration Profile Actions", this, "Contructor"])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Generic Profile: " <> JR.str(p_fileName), this, "Contructor"])
        end
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
    end)
  end


  def jm_initProfiles(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        (jloop_n73268 = fn jloop_n73268, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_profileNameNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_profileNameNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileData.jstatic_NAME()]) == 0) do
                l_genericProfile = GenericProfile.jnew(l_profileNameNode)
                JR.call(JR.get(this, :hashMap), :jm_put, [JR.call(l_genericProfile, :jm_getName, []), l_genericProfile])
                JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_add, [JR.call(l_genericProfile, :jm_getName, [])])
            end
            jloop_n73268.(jloop_n73268, JR.int32(l_index + 1))
          end
        end
        jloop_n73268.(jloop_n73268, 0))
    end)
  end


  def jm_getDefaultListModelHelper(this) do
    _ = this
    JR.get(this, :profilesDefaultListModelHelper)
  end


  def jm_get(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_genericProfile = JR.call(JR.get(this, :hashMap), :jm_get, [p_name])
        if (l_genericProfile == nil) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Generic Profile Named: " <> JR.str(p_name) <> " availability was: " <> JR.str(JR.get(this, :hashMap)), this, JR.get(l_commonStrings, :GET)])
        end
        throw({:jreturn, l_genericProfile})
    end)
  end


  def jm_add(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashMap), :jm_put, [p_name, GenericProfile.jnew(p_name)])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_add, [p_name])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
        JR.call(this, :jm_save, [])
    end)
  end


  def jm_remove(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashMap), :jm_remove, [p_name])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_remove, [p_name])
        JR.call(JR.call(this, :jm_getDefaultListModelHelper, []), :jm_initDefaultModelList, [])
        JR.call(this, :jm_save, [])
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfilesData.jstatic_NAME()])
        l_set = JR.call(JR.get(this, :hashMap), :jm_keySet, [])
        l_nameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_nameArray)
        (jloop_n74572 = fn jloop_n74572, l_index ->
          if (l_index < l_size) do
            l_genericProfile = JR.call(JR.get(this, :hashMap), :jm_get, [JR.aget(l_nameArray, l_index)])
            JR.call(l_node, :jm_appendChild, [JR.call(l_genericProfile, :jm_toXmlNode, [p_document])])
            jloop_n74572.(jloop_n74572, JR.int32(l_index + 1))
          end
        end
        jloop_n74572.(jloop_n74572, 0))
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


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
        l_idOutData = DataOutputStream.jnew(l_idFile)
        l_documentString = XmlDocumentHelper.jm_toString(JR.call(this, :jm_toXmlDoc, []))
        JR.call(l_idOutData, :jm_writeBytes, [l_documentString])
    end)
  end
end


