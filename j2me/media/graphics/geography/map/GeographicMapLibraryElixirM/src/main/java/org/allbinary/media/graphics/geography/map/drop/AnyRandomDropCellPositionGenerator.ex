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
# package org.allbinary.media.graphics.geography.map.drop

defmodule AnyRandomDropCellPositionGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseDropCellPositionGenerator
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :geographicMapInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :geographicMapInterface, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    nil
  end

  def jinit(this) do
    BaseDropCellPositionGenerator.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_update(this, p_allBinaryGameLayerManager, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        l_basicGeographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_randomFactory = MyRandomFactory.jm_getInstance()
        l_tiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_total = JR.int32(JR.call(l_tiledLayer, :jm_getColumns, []) * JR.call(l_tiledLayer, :jm_getRows, []))
        JR.lset(f, :randomColumn, 0)
        JR.lset(f, :randomRow, 0)
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :index, l_total)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :randomColumn, JR.call(l_randomFactory, :jm_getAbsoluteNextInt, [JR.call(l_tiledLayer, :jm_getColumns, [])]))
            JR.lset(f, :randomRow, JR.call(l_randomFactory, :jm_getAbsoluteNextInt, [JR.call(l_tiledLayer, :jm_getRows, [])]))
            JR.lset(f, :geographicMapCellPosition, JR.call(l_basicGeographicMapCellPositionFactory, :jm_getAt, [JR.lget(f, :randomColumn), JR.lget(f, :randomRow)]))
            if JR.call(this, :jm_isDropAllowedAt, [JR.lget(f, :geographicMapCellPosition)]) do
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end
        end)
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


