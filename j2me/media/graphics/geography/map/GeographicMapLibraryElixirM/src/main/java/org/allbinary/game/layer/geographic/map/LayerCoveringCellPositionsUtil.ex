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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerCoveringCellPositionsUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :cellPositionsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :cellPositionsUtil, CellPositionsUtil.jm_getInstance())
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
    JR.class_init(__MODULE__)
    LayerCoveringCellPositionsUtil.jstatic_instance()
  end


  def jm_getAllXY(this, p_geographicMapInterface, p_layerInterface, p_x, p_y, p_reusableList) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_topLeftGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXY, [p_x, p_y])
        throw({:jreturn, __MODULE__.jm_getAll(this, p_geographicMapInterface, l_topLeftGeographicMapCellPosition, p_layerInterface, p_reusableList)})
    end)
  end


  def jm_getAll(this, p_geographicMapInterface, p_topLeftGeographicMapCellPosition, p_layerInterface, p_reusableList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(p_reusableList, :jm_clear, [])
        JR.lset(f, :columns, JR.idiv(JR.call(p_layerInterface, :jm_getWidth, []), JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getCellWidth, [])))
        JR.lset(f, :rows, JR.idiv(JR.call(p_layerInterface, :jm_getHeight, []), JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getCellHeight, [])))
        if (JR.lget(f, :columns) == 0) do
            JR.lset(f, :columns, 1)
        end
        if (JR.lget(f, :rows) == 0) do
            JR.lset(f, :rows, 1)
        end
        throw({:jreturn, JR.call(JR.get(this, :cellPositionsUtil), :jm_getAll, [p_geographicMapInterface, p_topLeftGeographicMapCellPosition, JR.lget(f, :columns), JR.lget(f, :rows), p_reusableList])})
    end)
  end
end


