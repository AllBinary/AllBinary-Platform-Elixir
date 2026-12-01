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
        JR.put(this, :list, BasicArrayListD.jnew())
        JR.put(this, :geographicMapInterface, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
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
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
        JR.lset(f, :basicGeographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :randomFactory, MyRandomFactory.jm_getInstance())
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :total, (JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, []) * JR.call(JR.lget(f, :tiledLayer), :jm_getRows, [])))
        JR.lset(f, :randomColumn, 0)
        JR.lset(f, :randomRow, 0)
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :index, JR.lget(f, :total))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :randomColumn, JR.call(JR.lget(f, :randomFactory), :jm_getAbsoluteNextInt, [JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, [])]))
            JR.lset(f, :randomRow, JR.call(JR.lget(f, :randomFactory), :jm_getAbsoluteNextInt, [JR.call(JR.lget(f, :tiledLayer), :jm_getRows, [])]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :basicGeographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :randomColumn), JR.lget(f, :randomRow)]))
            if JR.call(this, :jm_isDropAllowedAt, [JR.lget(f, :geographicMapCellPosition)]) do
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end
        end)
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        nil
    end)
  end
end


