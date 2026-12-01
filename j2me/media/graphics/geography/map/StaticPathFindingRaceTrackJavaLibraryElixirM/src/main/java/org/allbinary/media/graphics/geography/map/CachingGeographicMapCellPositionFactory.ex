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
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        BasicGeographicMapCellPositionFactory.jinit(this, JR.lget(f, :geographicMapInterface))
        CachingGeographicMapCellPositionFactory.jinitfields(this)
    end)
  end


  def jm_createInstance(this, p_i_column, p_i_row, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :i_column, p_i_column)
      JR.lset(f, :i_row, p_i_row)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :hashtable, GeographicMapCellPositionFactory.jm_getHashtable())
        JR.lset(f, :cellPositionKey, CellPosition.jm_toStringColRow(JR.lget(f, :i_column), JR.lget(f, :i_row)))
        JR.lset(f, :cellPositionCanBeNull, JR.call(JR.lget(f, :hashtable), :jm_get, [JR.lget(f, :cellPositionKey)]))
        if (JR.lget(f, :cellPositionCanBeNull) == nil) do
            JR.lset(f, :cellPositionCanBeNull, JR.call(JR.get(this, :geographicMapCellPositionFactoryInterface), :jm_getInstance, [JR.get(this, :geographicMapInterface), JR.lget(f, :i_column), JR.lget(f, :i_row), JR.call(this, :jm_getColumns, []), JR.call(this, :jm_getRows, []), JR.lget(f, :width), JR.lget(f, :height)]))
            JR.aset(JR.aget(JR.get(this, :geographicMapCellPositionArray), JR.lget(f, :i_row)), JR.lget(f, :i_column), JR.lget(f, :cellPositionCanBeNull))
            JR.call(JR.lget(f, :hashtable), :jm_put, [JR.lget(f, :cellPositionKey), JR.lget(f, :cellPositionCanBeNull)])
        end
        throw({:jreturn, JR.lget(f, :cellPositionCanBeNull)})
    end)
  end

  def jm_createInstance(this, a1, a2, a3, a4), do: JR.scall(BasicGeographicMapCellPositionFactory, :jm_createInstance, [this, a1, a2, a3, a4])
end


