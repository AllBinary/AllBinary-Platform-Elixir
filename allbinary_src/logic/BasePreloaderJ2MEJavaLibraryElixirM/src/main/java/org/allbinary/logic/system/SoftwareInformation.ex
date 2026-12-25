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
# package org.allbinary.logic.system

defmodule SoftwareInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :shortName, nil)
    JR.put(this, :version, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_name, p_version, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_version, p_shortName)
    this
  end

  def jinit(this, p_name, p_version, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :version, p_version)
        JR.rput(this, :shortName, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_shortName]), :jm_append, [KotlinUtil.jm_getShortName()]), :jm_toString, []))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getVersion(this) do
    _ = this
    JR.get(this, :version)
  end


  def jm_toShortString(this) do
    _ = this
    JR.get(this, :shortName)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_NAME = "Name: "
        l_VERSION = "Version: "
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [l_NAME])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [l_VERSION])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getVersion, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


