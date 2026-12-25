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

  def jrc(), do: 1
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
        JR.rput(this, :geographicMapCellPosition, JR.get(CellPositionFactory.jm_getInstance(), :NONE))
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
        AllBinaryEventObject.jinit(this, p_anyType)
        GeographicMapCellPositionEvent.jinitfields(this)
        JR.rput(this, :geographicMapCellPosition, p_geographicMapCellPosition)
    end)
  end


  def jm_init(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setSource, [p_anyType])
    end)
  end


  def jm_setGeographicMapCellPosition(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :geographicMapCellPosition, p_geographicMapCellPosition)
    end)
  end


  def jm_getGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :geographicMapCellPosition)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["CellPositionEvent: "])
        JR.call(l_stringBuffer, :jm_append, ["\nGeographicMapCellPosition: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getGeographicMapCellPosition, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


