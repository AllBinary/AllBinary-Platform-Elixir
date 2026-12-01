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
# package org.allbinary.game.layer.geographic.map

defmodule LayerCoveringCellPositionsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> LayerCoveringCellPositionsUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :cellPositionsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :cellPositionsUtil, CellPositionsUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, LayerCoveringCellPositionsUtil.jstatic_instance()})
    end)
  end


  def jm_getAllXY(this, p_geographicMapInterface, p_layerInterface, p_x, p_y, p_reusableList) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :reusableList, p_reusableList)
        JR.lset(f, :topLeftGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.lget(f, :x), JR.lget(f, :y)]))
        throw({:jreturn, JR.call(this, :jm_getAll, [JR.lget(f, :geographicMapInterface), JR.lget(f, :topLeftGeographicMapCellPosition), JR.lget(f, :layerInterface), JR.lget(f, :reusableList)])})
    end)
  end


  def jm_getAll(this, p_geographicMapInterface, p_topLeftGeographicMapCellPosition, p_layerInterface, p_reusableList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :topLeftGeographicMapCellPosition, p_topLeftGeographicMapCellPosition)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :reusableList, p_reusableList)
        JR.call(JR.lget(f, :reusableList), :jm_clear, [])
        JR.lset(f, :columns, JR.divide(JR.call(JR.lget(f, :layerInterface), :jm_getWidth, []), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getCellWidth, [])))
        JR.lset(f, :rows, JR.divide(JR.call(JR.lget(f, :layerInterface), :jm_getHeight, []), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getCellHeight, [])))
        if (JR.lget(f, :columns) == 0) do
            JR.lset(f, :columns, 1)
        end
        if (JR.lget(f, :rows) == 0) do
            JR.lset(f, :rows, 1)
        end
        throw({:jreturn, JR.call(JR.get(this, :cellPositionsUtil), :jm_getAll, [JR.lget(f, :geographicMapInterface), JR.lget(f, :topLeftGeographicMapCellPosition), JR.lget(f, :columns), JR.lget(f, :rows), JR.lget(f, :reusableList)])})
    end)
  end
end


