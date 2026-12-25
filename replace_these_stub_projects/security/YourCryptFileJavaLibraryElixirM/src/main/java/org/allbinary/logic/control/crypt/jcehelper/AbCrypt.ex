# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.control.crypt.jcehelper

defmodule AbCrypt do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_algorithm, p_key) when (is_binary(p_algorithm) or is_nil(p_algorithm)) and (is_binary(p_key) or is_nil(p_key)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_algorithm, p_key)
    this
  end

  def jinit(this, p_algorithm, p_key) when (is_binary(p_algorithm) or is_nil(p_algorithm)) and (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_encrypt(this, p_array) do
    _ = this
    nil
  end


  def jm_decrypt(this, p_array) do
    _ = this
    nil
  end


  def jm_mutilate(this, p_array) do
    _ = this
    nil
  end
end


