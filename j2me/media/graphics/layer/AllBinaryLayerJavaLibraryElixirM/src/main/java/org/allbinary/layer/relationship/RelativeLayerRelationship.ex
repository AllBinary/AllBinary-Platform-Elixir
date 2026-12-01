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
# package org.allbinary.layer.relationship

defmodule RelativeLayerRelationship do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RelativeRelationship
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :layer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
    nil
  end


  def jnew(p_layer, p_point, p_typesAllowedList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_point, p_typesAllowedList)
    this
  end

  def jinit(this, p_layer, p_point, p_typesAllowedList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :point, p_point)
      JR.lset(f, :typesAllowedList, p_typesAllowedList)
        RelativeRelationship.jinit(this, JR.lget(f, :point), JR.lget(f, :typesAllowedList))
        RelativeLayerRelationship.jinitfields(this)
        JR.put(this, :layer, JR.lget(f, :layer))
    end)
  end


  def jm_getX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.add(JR.call(JR.get(this, :layer), :jm_getXP, []), JR.scall(RelativeRelationship, :jm_getX, [this]))})
    end)
  end


  def jm_getY(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.add(JR.call(JR.get(this, :layer), :jm_getYP, []), JR.scall(RelativeRelationship, :jm_getY, [this]))})
    end)
  end


  def jm_getZ(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.add(JR.call(JR.get(this, :layer), :jm_getZP, []), JR.scall(RelativeRelationship, :jm_getZ, [this]))})
    end)
  end
end


