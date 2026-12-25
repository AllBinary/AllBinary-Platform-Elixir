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
# package org.allbinary.logic.communication.log.config.type

defmodule LogConfigType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setDescription), do: String
  def jparam_type(_), do: nil

def jstatic_availableLogConfigTypes(), do: JR.static_get(__MODULE__, :availableLogConfigTypes, fn -> nil end)
  def jstatic_set_availableLogConfigTypes(value), do: JR.static_put(__MODULE__, :availableLogConfigTypes, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :availableLogConfigTypes, fn -> jstatic_set_availableLogConfigTypes(BasicArrayListD.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :description, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_name, p_description) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_description) or is_nil(p_description)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_description)
    this
  end

  def jinit(this, p_name, p_description) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_description) or is_nil(p_description)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :description, p_description)
        JR.call(LogConfigType.jstatic_availableLogConfigTypes(), :jm_add, [this])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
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
end


