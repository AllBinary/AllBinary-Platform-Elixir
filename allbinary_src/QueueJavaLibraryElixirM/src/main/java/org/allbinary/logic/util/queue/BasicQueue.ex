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
# package org.allbinary.logic.util.queue

defmodule BasicQueue do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_offer), do: JObject
  def jparam_type(:jm_remove), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :queueVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :queueVector, BasicArrayListD.jnew())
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
        nil
    end)
  end


  def jm_offer(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :queueVector), :jm_add, [p_anyType])
        throw({:jreturn, true})
    end)
  end


  def jm_remove(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :queueVector), :jm_remove, [p_anyType])
    end)
  end


  def jm_removeLast(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anyType = JR.call(JR.get(this, :queueVector), :jm_get, [JR.int32(JR.call(JR.get(this, :queueVector), :jm_size, []) - 1)])
        JR.call(JR.get(this, :queueVector), :jm_remove, [l_anyType])
        throw({:jreturn, l_anyType})
    end)
  end
end


