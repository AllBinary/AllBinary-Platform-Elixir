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
# package org.allbinary.graphics

defmodule RelativeRelationship do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTypesAllowedList), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_NULL_RELATIVE_RELATIONSHIP(), do: JR.static_get(__MODULE__, :NULL_RELATIVE_RELATIONSHIP, fn -> nil end)
  def jstatic_set_NULL_RELATIVE_RELATIONSHIP(value), do: JR.static_put(__MODULE__, :NULL_RELATIVE_RELATIONSHIP, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_RELATIVE_RELATIONSHIP, fn -> jstatic_set_NULL_RELATIVE_RELATIONSHIP(RelativeRelationship.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :typesAllowedList, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :z, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_point, p_typesAllowedList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_point, p_typesAllowedList)
    this
  end

  def jinit(this, p_point, p_typesAllowedList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :x, JR.call(p_point, :jm_getX, []))
        JR.put(this, :y, JR.call(p_point, :jm_getY, []))
        JR.put(this, :z, JR.call(p_point, :jm_getZ, []))
        JR.rput(this, :typesAllowedList, p_typesAllowedList)
    end)
  end


  def jm_getX(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_getY(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_getZ(this) do
    _ = this
    JR.get(this, :z)
  end


  def jm_getTypesAllowedList(this) do
    _ = this
    JR.get(this, :typesAllowedList)
  end


  def jm_setTypesAllowedList(this, p_typesAllowedList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :typesAllowedList, p_typesAllowedList)
    end)
  end
end


