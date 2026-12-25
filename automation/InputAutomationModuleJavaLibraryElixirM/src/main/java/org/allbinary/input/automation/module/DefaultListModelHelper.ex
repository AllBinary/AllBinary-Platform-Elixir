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
# package org.allbinary.input.automation.module

defmodule DefaultListModelHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: String
  def jparam_type(:jm_remove), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :defaultListModel, nil)
    JR.put(this, :vector, nil)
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
        JR.rput(this, :vector, BasicArrayListD.jnew())
        JR.rput(this, :defaultListModel, DefaultListModel.jnew())
    end)
  end


  def jm_initDefaultModelList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :defaultListModel, DefaultListModel.jnew())
        l_size = JR.call(JR.get(this, :vector), :jm_size, [])
        (jloop_n67651 = fn jloop_n67651, l_index ->
          if (l_index < l_size) do
            l_moduleName = JR.call(JR.get(this, :vector), :jm_get, [l_index])
            JR.call(JR.get(this, :defaultListModel), :jm_addElement, [l_moduleName])
            jloop_n67651.(jloop_n67651, JR.int32(l_index + 1))
          end
        end
        jloop_n67651.(jloop_n67651, 0))
    end)
  end


  def jm_getListModel(this) do
    _ = this
    JR.get(this, :defaultListModel)
  end


  def jm_add(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :vector), :jm_add, [p_string])
    end)
  end


  def jm_remove(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :vector), :jm_remove, [p_string])
    end)
  end
end


