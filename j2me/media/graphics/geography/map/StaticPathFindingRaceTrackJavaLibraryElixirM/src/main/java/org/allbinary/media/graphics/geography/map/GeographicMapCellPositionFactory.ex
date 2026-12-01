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

defmodule GeographicMapCellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellPositionBaseFactory
  def jstatic_method?(:jm_getHashtable, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: BasicGeographicMap
  def jparam_type(_), do: nil

def jstatic_hashtable(), do: JR.static_get(__MODULE__, :hashtable, fn -> JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []) end)
  def jstatic_set_hashtable(value), do: JR.static_put(__MODULE__, :hashtable, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    GeographicMapCellPositionBaseFactory.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :geographicMapCellPositionFactoryCanBeNull, JR.call(GeographicMapCellPositionFactory.jstatic_hashtable(), :jm_get, [JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getDataId, [])]))
        if (JR.lget(f, :geographicMapCellPositionFactoryCanBeNull) == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Creating GeographicMapCellPositionFactory for TileLayer: "]), :jm_appendint, [JR.int32(JR.call(JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getDataId, []), :jm_intValue, []))]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE)])
            JR.lset(f, :geographicMapCellPositionFactoryCanBeNull, BasicGeographicMapCellPositionFactory.jnew(JR.lget(f, :geographicMapInterface)))
            JR.call(GeographicMapCellPositionFactory.jstatic_hashtable(), :jm_put, [JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getDataId, []), JR.lget(f, :geographicMapCellPositionFactoryCanBeNull)])
            throw({:jreturn, JR.lget(f, :geographicMapCellPositionFactoryCanBeNull)})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Reusing GeographicMapCellPositionFactory for TileLayer: "]), :jm_appendint, [JR.int32(JR.call(JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getDataId, []), :jm_intValue, []))]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE)])
            throw({:jreturn, JR.lget(f, :geographicMapCellPositionFactoryCanBeNull)})
        end
    end)
  end


  def jm_getHashtable() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, GeographicMapCellPositionFactory.jstatic_hashtable()})
    end)
  end
end


