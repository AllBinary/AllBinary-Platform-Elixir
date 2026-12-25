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
# package org.allbinary.logic.visual.dhtml.html.head.meta

defmodule HtmlMetaAttributeData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_equals), do: HtmlMetaAttributeData
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_id, p_value) when is_integer(p_id) and (is_binary(p_value) or is_nil(p_value)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_value)
    this
  end

  def jinit(this, p_id, p_value) when is_integer(p_id) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_value)
        JR.put(this, :id, p_id)
    end)
  end


  def jm_equals(this, p_htmlMetaAttributeData) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(p_htmlMetaAttributeData, :id) == JR.get(this, :id)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


