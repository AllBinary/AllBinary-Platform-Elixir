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
# package org.allbinary.game.ag.vector

defmodule MineVectorData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_points(), do: JR.static_get(__MODULE__, :points, fn -> nil end)
  def jstatic_set_points(value), do: JR.static_put(__MODULE__, :points, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :points, fn -> jstatic_set_points(JR.afrom([JR.afrom([JR.afrom([10, 5]), JR.afrom([2, 6]), JR.afrom([1000, 1000]), JR.afrom([2, 2]), JR.afrom([10, 9]), JR.afrom([1000, 1000]), JR.afrom([10, 2]), JR.afrom([2, 9]), JR.afrom([1000, 1000]), JR.afrom([2, 5]), JR.afrom([10, 6]), JR.afrom([1000, 1000]), JR.afrom([7, 9]), JR.afrom([5, 2]), JR.afrom([1000, 1000]), JR.afrom([7, 2]), JR.afrom([5, 9]), JR.afrom([1000, 1000])])])) end)
    end)
    nil
  end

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
end


