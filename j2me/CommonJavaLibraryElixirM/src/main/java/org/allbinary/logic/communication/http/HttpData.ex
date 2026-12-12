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
# package org.allbinary.logic.communication.http

defmodule HttpData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> HttpData.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :EQUALS, nil)
    JR.put(this, :PARAM_SEP, nil)
    JR.put(this, :URL_PARAM_SEP, nil)
    JR.put(this, :URL_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :URL_LABEL, "Url: ")
    nil
  end


  def jm_getInstance() do
    HttpData.jstatic_instance()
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
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.put(this, :EQUALS, JR.get(l_commonSeps, :EQUALS))
        JR.put(this, :PARAM_SEP, JR.get(l_commonSeps, :AMPERSAND))
        JR.put(this, :URL_PARAM_SEP, JR.get(l_commonSeps, :QUESTION))
    end)
  end
end


