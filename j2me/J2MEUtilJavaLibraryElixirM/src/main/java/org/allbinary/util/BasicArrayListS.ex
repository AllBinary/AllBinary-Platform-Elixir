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
# package org.allbinary.util

defmodule BasicArrayListS do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicArrayList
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


  def jnew(p_size) when is_integer(p_size) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_size)
    this
  end

  def jinit(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicArrayList.jinit(this, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT_ARRAY))
        BasicArrayListS.jinitfields(this)
        if (p_size < 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Init Size Exception: "]), :jm_appendint, [p_size]), :jm_toString, []))})
        end
        JR.rput(this, :objectArray, JR.anew(p_size, nil))
    end)
  end
end


