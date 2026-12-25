# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.logic.util.cache

defmodule CacheType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :vendor, nil)
    JR.put(this, :type, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_vendor, p_type) when (is_binary(p_vendor) or is_nil(p_vendor)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_vendor, p_type)
    this
  end

  def jinit(this, p_vendor, p_type) when (is_binary(p_vendor) or is_nil(p_vendor)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :vendor, p_vendor)
        JR.rput(this, :type, p_type)
    end)
  end


  def jm_getVendor(this) do
    _ = this
    JR.get(this, :vendor)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["CacheType: Vendor: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getVendor, [])])
        JR.call(l_stringBuffer, :jm_append, [" Type: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getType, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


