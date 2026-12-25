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
# package org.allbinary.logic.math.permutations

defmodule ComparableObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Comparable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_compareTo), do: JObject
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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_compareTo(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this]) < JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_anyType])) do
            throw({:jreturn, -1})
        else
            if (JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this]) > JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_anyType])) do
            throw({:jreturn, 1})
        end
        end
        throw({:jreturn, 0})
    end)
  end
end


