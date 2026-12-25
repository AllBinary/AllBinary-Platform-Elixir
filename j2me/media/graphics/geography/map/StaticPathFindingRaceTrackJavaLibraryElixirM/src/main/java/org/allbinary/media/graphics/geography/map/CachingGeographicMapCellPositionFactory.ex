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
# package org.allbinary.media.graphics.geography.map

defmodule CachingGeographicMapCellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicGeographicMapCellPositionFactory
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


  def jnew(p_geographicMapInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface)
    this
  end

  def jinit(this, p_geographicMapInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicGeographicMapCellPositionFactory.jinit(this, p_geographicMapInterface)
        CachingGeographicMapCellPositionFactory.jinitfields(this)
    end)
  end


  def jm_createInstance(this, p_i_column, p_i_row, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_hashtable = GeographicMapCellPositionFactory.jm_getHashtable()
        l_cellPositionKey = CellPosition.jm_toStringColRow(p_i_column, p_i_row)
        JR.lset(f, :cellPositionCanBeNull, JR.call(l_hashtable, :jm_get, [l_cellPositionKey]))
        if (JR.lget(f, :cellPositionCanBeNull) == nil) do
            JR.lset(f, :cellPositionCanBeNull, JR.call(JR.get(this, :geographicMapCellPositionFactoryInterface), :jm_getInstance, [JR.get(this, :geographicMapInterface), p_i_column, p_i_row, JR.call(this, :jm_getColumns, []), JR.call(this, :jm_getRows, []), p_width, p_height]))
            JR.aset(JR.aget(JR.get(this, :geographicMapCellPositionArray), p_i_row), p_i_column, JR.lget(f, :cellPositionCanBeNull))
            JR.call(l_hashtable, :jm_put, [l_cellPositionKey, JR.lget(f, :cellPositionCanBeNull)])
        end
        throw({:jreturn, JR.lget(f, :cellPositionCanBeNull)})
    end)
  end

  def jm_createInstance(this, a1, a2, a3, a4), do: JR.scall(BasicGeographicMapCellPositionFactory, :jm_createInstance, [this, a1, a2, a3, a4])
end


