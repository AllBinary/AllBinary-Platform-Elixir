# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.apache.xmlrpc

defmodule NullXmlRpcHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [XmlRpcHandler]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_XML_RPC_HANDLER(), do: JR.static_get(__MODULE__, :NULL_XML_RPC_HANDLER, fn -> nil end)
  def jstatic_set_NULL_XML_RPC_HANDLER(value), do: JR.static_put(__MODULE__, :NULL_XML_RPC_HANDLER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_XML_RPC_HANDLER, fn -> jstatic_set_NULL_XML_RPC_HANDLER(NullXmlRpcHandler.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_execute(this, p_method, p_params) when (is_binary(p_method) or is_nil(p_method)) do
    _ = this
    JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)
  end
end


