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

defmodule LayerPartialCellPositionsUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerPartialCellPositionsUtil.jnew()) end)
    end)
    nil
  end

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getAll(this, p_geographicMapInterface, p_layerInterface, p_reusableList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_reusableList, :jm_clear, [])
        l_topLeftGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.call(p_layerInterface, :jm_getXP, []), JR.call(p_layerInterface, :jm_getYP, [])])
        l_topRightGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getWidth, [])), JR.call(p_layerInterface, :jm_getYP, [])])
        l_bottomLeftGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.call(p_layerInterface, :jm_getXP, []), JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHeight, []))])
        l_bottomRightGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getWidth, [])), JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHeight, []))])
        if (l_topLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(p_reusableList, :jm_add, [l_topLeftGeographicMapCellPosition])
        end
        if ((l_topRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (l_topLeftGeographicMapCellPosition != l_topRightGeographicMapCellPosition)) do
            JR.call(p_reusableList, :jm_add, [l_topRightGeographicMapCellPosition])
        end
        if ((l_bottomLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(p_reusableList, :jm_contains, [l_bottomLeftGeographicMapCellPosition])) do
            JR.call(p_reusableList, :jm_add, [l_bottomLeftGeographicMapCellPosition])
        end
        if ((l_bottomRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(p_reusableList, :jm_contains, [l_bottomRightGeographicMapCellPosition])) do
            JR.call(p_reusableList, :jm_add, [l_bottomRightGeographicMapCellPosition])
        end
        throw({:jreturn, p_reusableList})
    end)
  end


  def jm_getAllDXY(this, p_geographicMapInterface, p_layerInterface, p_dx, p_dy, p_reusableList) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_reusableList, :jm_clear, [])
        l_topLeftGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + p_dx), JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + p_dy)])
        l_topRightGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getWidth, [])) + p_dx), JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + p_dy)])
        l_bottomLeftGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + p_dx), JR.int32(JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHeight, [])) + p_dy)])
        l_bottomRightGeographicMapCellPosition = JR.call(p_geographicMapInterface, :jm_getCellPositionAtXYNoThrow, [JR.int32(JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getWidth, [])) + p_dx), JR.int32(JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHeight, [])) + p_dy)])
        if (l_topLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(p_reusableList, :jm_add, [l_topLeftGeographicMapCellPosition])
        end
        if ((l_topRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (l_topLeftGeographicMapCellPosition != l_topRightGeographicMapCellPosition)) do
            JR.call(p_reusableList, :jm_add, [l_topRightGeographicMapCellPosition])
        end
        if ((l_bottomLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(p_reusableList, :jm_contains, [l_bottomLeftGeographicMapCellPosition])) do
            JR.call(p_reusableList, :jm_add, [l_bottomLeftGeographicMapCellPosition])
        end
        if ((l_bottomRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(p_reusableList, :jm_contains, [l_bottomRightGeographicMapCellPosition])) do
            JR.call(p_reusableList, :jm_add, [l_bottomRightGeographicMapCellPosition])
        end
        throw({:jreturn, p_reusableList})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LayerPartialCellPositionsUtil.jstatic_instance()
  end
end


