# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

defmodule ABStack do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Stack
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_push), do: E
  def jparam_type(:jm_search), do: JObject
  def jparam_type(:jm_removeElement), do: JObject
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

  def jinit(this) do
    J.Stack.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_push(this, p_item) do
    _ = this
    JR.scall(J.Stack, :jm_push, [this, p_item])
  end


  def jm_pop(this) do
    _ = this
    JR.scall(J.Stack, :jm_pop, [this])
  end


  def jm_peek(this) do
    _ = this
    JR.scall(J.Stack, :jm_peek, [this])
  end


  def jm_empty(this) do
    _ = this
    JR.scall(J.Stack, :jm_empty, [this])
  end


  def jm_search(this, p_obj) do
    _ = this
    JR.scall(J.Stack, :jm_search, [this, p_obj])
  end


  def jm_removeElement(this, p_obj) do
    _ = this
    JR.scall(J.Stack, :jm_removeElement, [this, p_obj])
  end
end


