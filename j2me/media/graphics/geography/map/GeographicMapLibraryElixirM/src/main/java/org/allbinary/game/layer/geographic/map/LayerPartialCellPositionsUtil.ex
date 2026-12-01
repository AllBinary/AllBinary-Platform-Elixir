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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> LayerPartialCellPositionsUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :reusableList, p_reusableList)
        JR.call(JR.lget(f, :reusableList), :jm_clear, [])
        JR.lset(f, :topLeftGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getYP, [])]))
        JR.lset(f, :topRightGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getWidth, [])), JR.call(JR.lget(f, :layerInterface), :jm_getYP, [])]))
        JR.lset(f, :bottomLeftGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.call(JR.lget(f, :layerInterface), :jm_getHeight, []))]))
        JR.lset(f, :bottomRightGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getWidth, [])), JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.call(JR.lget(f, :layerInterface), :jm_getHeight, []))]))
        if (JR.lget(f, :topLeftGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :topLeftGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :topRightGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (JR.lget(f, :topLeftGeographicMapCellPosition) != JR.lget(f, :topRightGeographicMapCellPosition))) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :topRightGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :bottomLeftGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(JR.lget(f, :reusableList), :jm_contains, [JR.lget(f, :bottomLeftGeographicMapCellPosition)])) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :bottomLeftGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :bottomRightGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(JR.lget(f, :reusableList), :jm_contains, [JR.lget(f, :bottomRightGeographicMapCellPosition)])) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :bottomRightGeographicMapCellPosition)])
        end
        throw({:jreturn, JR.lget(f, :reusableList)})
    end)
  end


  def jm_getAllDXY(this, p_geographicMapInterface, p_layerInterface, p_dx, p_dy, p_reusableList) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :reusableList, p_reusableList)
        JR.call(JR.lget(f, :reusableList), :jm_clear, [])
        JR.lset(f, :topLeftGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.lget(f, :dx)), JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.lget(f, :dy))]))
        JR.lset(f, :topRightGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getWidth, [])), JR.lget(f, :dx)), JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.lget(f, :dy))]))
        JR.lset(f, :bottomLeftGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.lget(f, :dx)), JR.add(JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.call(JR.lget(f, :layerInterface), :jm_getHeight, [])), JR.lget(f, :dy))]))
        JR.lset(f, :bottomRightGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXYNoThrow, [JR.add(JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getXP, []), JR.call(JR.lget(f, :layerInterface), :jm_getWidth, [])), JR.lget(f, :dx)), JR.add(JR.add(JR.call(JR.lget(f, :layerInterface), :jm_getYP, []), JR.call(JR.lget(f, :layerInterface), :jm_getHeight, [])), JR.lget(f, :dy))]))
        if (JR.lget(f, :topLeftGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :topLeftGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :topRightGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (JR.lget(f, :topLeftGeographicMapCellPosition) != JR.lget(f, :topRightGeographicMapCellPosition))) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :topRightGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :bottomLeftGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(JR.lget(f, :reusableList), :jm_contains, [JR.lget(f, :bottomLeftGeographicMapCellPosition)])) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :bottomLeftGeographicMapCellPosition)])
        end
        if ((JR.lget(f, :bottomRightGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.call(JR.lget(f, :reusableList), :jm_contains, [JR.lget(f, :bottomRightGeographicMapCellPosition)])) do
            JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :bottomRightGeographicMapCellPosition)])
        end
        throw({:jreturn, JR.lget(f, :reusableList)})
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, LayerPartialCellPositionsUtil.jstatic_instance()})
    end)
  end
end


