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
# package org.allbinary.logic.visual.dhtml.html

defmodule HtmlTags do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: HtmlTag
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :htmlTagVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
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
        JR.rput(this, :htmlTagVector, BasicArrayListD.jnew())
    end)
  end


  def jm_get(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :htmlTagVector), :jm_get, [p_index])
  end


  def jm_add(this, p_htmlTag) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :htmlTagVector), :jm_add, [p_htmlTag])
    end)
  end


  def jm_size(this) do
    _ = this
    JR.call(JR.get(this, :htmlTagVector), :jm_size, [])
  end
end


