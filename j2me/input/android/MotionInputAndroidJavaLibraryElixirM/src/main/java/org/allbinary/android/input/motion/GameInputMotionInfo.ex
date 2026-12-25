#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion

defmodule GameInputMotionInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :MAX_API, 0)
    JR.put(this, :MAX_POINTERS, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_maxApi, p_maxPointers) when is_integer(p_maxApi) and is_integer(p_maxPointers) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxApi, p_maxPointers)
    this
  end

  def jinit(this, p_maxApi, p_maxPointers) when is_integer(p_maxApi) and is_integer(p_maxPointers) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :MAX_API, p_maxApi)
        JR.put(this, :MAX_POINTERS, p_maxPointers)
    end)
  end
end


