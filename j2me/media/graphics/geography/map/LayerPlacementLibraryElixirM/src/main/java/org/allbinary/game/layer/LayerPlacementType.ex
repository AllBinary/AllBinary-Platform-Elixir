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
# package org.allbinary.game.layer

defmodule LayerPlacementType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :type, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_type) when is_integer(p_type) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type)
    this
  end

  def jinit(this, p_type) when is_integer(p_type) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :type, p_type)
    end)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_setType(this, p_type) when is_integer(p_type) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :type, p_type)
    end)
  end
end


