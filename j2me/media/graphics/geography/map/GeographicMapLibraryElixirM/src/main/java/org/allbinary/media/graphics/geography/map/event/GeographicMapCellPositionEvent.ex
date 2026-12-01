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
# package org.allbinary.media.graphics.geography.map.event

defmodule GeographicMapCellPositionEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: JObject
  def jparam_type(:jm_setGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapCellPosition, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :geographicMapCellPosition, JR.get(CellPositionFactory.jm_getInstance(), :NONE))
    nil
  end


  def jnew(p_anyType, p_geographicMapCellPosition) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_geographicMapCellPosition)
    this
  end

  def jinit(this, p_anyType, p_geographicMapCellPosition) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        AllBinaryEventObject.jinit(this, JR.lget(f, :anyType))
        GeographicMapCellPositionEvent.jinitfields(this)
        JR.put(this, :geographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
    end)
  end


  def jm_init(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
        JR.call(this, :jm_setSource, [JR.lget(f, :anyType)])
    end)
  end


  def jm_setGeographicMapCellPosition(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.put(this, :geographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
    end)
  end


  def jm_getGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapCellPosition)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["CellPositionEvent: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nGeographicMapCellPosition: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getGeographicMapCellPosition, [])])])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


