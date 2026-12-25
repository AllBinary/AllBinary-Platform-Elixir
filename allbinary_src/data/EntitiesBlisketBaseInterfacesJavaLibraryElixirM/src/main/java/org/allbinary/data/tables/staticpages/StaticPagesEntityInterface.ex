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
# package org.allbinary.data.tables.staticpages

defmodule StaticPagesEntityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicDataTableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil



  def jm_getFile(this, p_store, p_keywords) when (is_binary(p_store) or is_nil(p_store)) and (is_binary(p_keywords) or is_nil(p_keywords)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFile")})
    end)
  end


  def jm_delete(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "delete")})
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "insert")})
    end)
  end


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "update")})
    end)
  end
end


