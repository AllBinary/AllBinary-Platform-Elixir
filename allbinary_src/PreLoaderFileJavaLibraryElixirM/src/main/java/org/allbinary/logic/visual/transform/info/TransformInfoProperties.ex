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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfoProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setDescription), do: String
  def jparam_type(:jm_setViewFile), do: String
  def jparam_type(:jm_setTemplateFile), do: String
  def jparam_type(:jm_setObjectConfigFile), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :label, nil)
    JR.put(this, :description, nil)
    JR.put(this, :objectFileName, nil)
    JR.put(this, :objectConfigFileName, nil)
    JR.put(this, :templateFileName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_name, p_label, p_description, p_objectFileName, p_objectConfigFileName, p_templateFileName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_label, p_description, p_objectFileName, p_objectConfigFileName, p_templateFileName)
    this
  end

  def jinit(this, p_name, p_label, p_description, p_objectFileName, p_objectConfigFileName, p_templateFileName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :label, p_label)
        JR.rput(this, :description, p_description)
        JR.rput(this, :objectFileName, p_objectFileName)
        JR.rput(this, :templateFileName, p_templateFileName)
        JR.rput(this, :objectConfigFileName, p_objectConfigFileName)
    end)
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


  def jm_setViewFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectFileName, p_value)
    end)
  end


  def jm_setTemplateFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :templateFileName, p_value)
    end)
  end


  def jm_setObjectConfigFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfigFileName, p_value)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getLabel(this) do
    _ = this
    JR.get(this, :label)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
  end


  def jm_getViewFile(this) do
    _ = this
    JR.get(this, :objectFileName)
  end


  def jm_getTemplateFile(this) do
    _ = this
    JR.get(this, :templateFileName)
  end


  def jm_getObjectConfigFile(this) do
    _ = this
    JR.get(this, :objectConfigFileName)
  end
end


