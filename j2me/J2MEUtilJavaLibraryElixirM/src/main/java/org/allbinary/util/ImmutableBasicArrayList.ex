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
# package org.allbinary.util

defmodule ImmutableBasicArrayList do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicArrayListS
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_name, p_size) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_size) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_size)
    this
  end

  def jinit(this, p_name, p_size) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_size) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicArrayListS.jinit(this, p_size)
        ImmutableBasicArrayList.jinitfields(this)
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_add(this, p_e) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(this, :name), this)
        throw({:jreturn, true})
    end)
  end


  def jm_addAt(this, p_index, p_element) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(this, :name), this)
    end)
  end

  def jm_addAt(this, a1, a2), do: JR.scall(BasicArrayListS, :jm_addAt, [this, a1, a2])


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


