# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

defmodule GeographicMapTopViewGameLayerBehavior2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapTopViewLayerBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gravityUtil, nil)
    JR.put(this, :geographicMapBehavior, nil)
    JR.put(this, :autoStepBlocks, false)
    JR.put(this, :offsetY, 0)
    JR.put(this, :previousGeographicMapCellPosition, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :gravityUtil, GravityUtil.jm_getInstance())
        JR.put(this, :geographicMapBehavior, MultiGeographicMapBehavior.jnew())
        
        
        JR.put(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
    nil
  end


  def jnew(p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY) when is_integer(p_maxGravityActionIndex) and is_boolean(p_autoStepBlocks) and is_integer(p_offsetY) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY)
    this
  end

  def jinit(this, p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY) when is_integer(p_maxGravityActionIndex) and is_boolean(p_autoStepBlocks) and is_integer(p_offsetY) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :maxGravityActionIndex, p_maxGravityActionIndex)
      JR.lset(f, :autoStepBlocks, p_autoStepBlocks)
      JR.lset(f, :offsetY, p_offsetY)
        GeographicMapTopViewLayerBehavior.jinit(this, JR.lget(f, :maxGravityActionIndex))
        GeographicMapTopViewGameLayerBehavior2.jinitfields(this)
        JR.put(this, :autoStepBlocks, JR.lget(f, :autoStepBlocks))
        JR.put(this, :offsetY, JR.lget(f, :offsetY))
    end)
  end


  def jm_gravity(this, p_velocityProperties, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :geographicMapCellPosition)])
            JR.lset(f, :hasSolidBlock, JR.call(this, :jm_hasSolidBlock, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
            if !JR.lget(f, :hasSolidBlock) do
                JR.call(JR.get(this, :gravityUtil), :jm_process, [JR.lget(f, :velocityProperties), JR.get(JR.get(this, :gravityUtil), :GAME_GRAVITY_VELOCITY)])
                JR.call(JR.lget(f, :velocityProperties), :jm_limitXYToForwardAndReverseMaxVelocity, [])
                JR.call(this, :jm_gravity, [])
            else
                nil
            end
        end
    end)
  end


  def jm_getPositionTopLeft(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :xCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), -JR.lget(f, :x)))
        JR.lset(f, :yCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), -JR.lget(f, :y)))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end

  def jm_getPositionTopLeft(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionTopLeft, [this, a1, a2, a3, a4])


  def jm_getPositionTopRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :xCellPosition, JR.add(JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), -JR.lget(f, :x)), JR.call(JR.lget(f, :layer), :jm_getWidth, [])))
        JR.lset(f, :yCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), -JR.lget(f, :y)))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end

  def jm_getPositionTopRight(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionTopRight, [this, a1, a2, a3, a4])


  def jm_getPositionBottomLeft(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :xCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), -JR.lget(f, :x)))
        JR.lset(f, :yCellPosition, JR.add(JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), -JR.lget(f, :y)), JR.call(JR.lget(f, :layer), :jm_getHeight, [])))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end

  def jm_getPositionBottomLeft(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionBottomLeft, [this, a1, a2, a3, a4])


  def jm_getPositionBottomRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :xCellPosition, JR.add(JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), -JR.lget(f, :x)), JR.call(JR.lget(f, :layer), :jm_getWidth, [])))
        JR.lset(f, :yCellPosition, JR.add(JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), -JR.lget(f, :y)), JR.call(JR.lget(f, :layer), :jm_getHeight, [])))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end

  def jm_getPositionBottomRight(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionBottomRight, [this, a1, a2, a3, a4])


  def jm_getLeftPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
        JR.lset(f, :xCellPosition, JR.call(JR.lget(f, :layer), :jm_getXP, []))
        JR.lset(f, :yCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), JR.call(JR.lget(f, :layer), :jm_getHeight, [])))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end


  def jm_getRightPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :layer, p_layer)
        JR.lset(f, :xCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), JR.call(JR.lget(f, :layer), :jm_getWidth, [])))
        JR.lset(f, :yCellPosition, JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), JR.call(JR.lget(f, :layer), :jm_getHeight, [])))
        throw({:jreturn, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getCellPositionAtXYNoThrow, [JR.lget(f, :xCellPosition), JR.lget(f, :yCellPosition)])})
    end)
  end


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.lset(f, :topLeftGeographicMapCellPosition, JR.call(this, :jm_getPositionTopLeft, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)]))
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :topLeftGeographicMapCellPosition), JR.lget(f, :velocityProperties), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        JR.lset(f, :topRightGeographicMapCellPosition, JR.call(this, :jm_getPositionTopRight, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)]))
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :topRightGeographicMapCellPosition), JR.lget(f, :velocityProperties), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        JR.lset(f, :bottomLeftGeographicMapCellPosition, JR.call(this, :jm_getPositionBottomLeft, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)]))
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :bottomLeftGeographicMapCellPosition), JR.lget(f, :velocityProperties), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        JR.lset(f, :bottomRightGeographicMapCellPosition, JR.call(this, :jm_getPositionBottomRight, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)]))
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :bottomRightGeographicMapCellPosition), JR.lget(f, :velocityProperties), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            nil
        else
            nil
        end
        throw({:jreturn, JR.lget(f, :geographicMapCellPosition)})
    end)
  end

  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [this, a1, a2, a3, a4, a5, a6])


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :possibleStepGeographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
            JR.lset(f, :tiledLayer, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getAllBinaryTiledLayer, []))
            if ((((JR.call(JR.lget(f, :possibleStepGeographicMapCellPosition), :jm_getColumn, []) > 0) && (JR.call(JR.lget(f, :possibleStepGeographicMapCellPosition), :jm_getRow, []) > 0)) && (JR.call(JR.lget(f, :possibleStepGeographicMapCellPosition), :jm_getColumn, []) < JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, []))) && (JR.call(JR.lget(f, :possibleStepGeographicMapCellPosition), :jm_getRow, []) < JR.call(JR.lget(f, :tiledLayer), :jm_getRows, []))) do
                JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :possibleStepGeographicMapCellPosition)])
                JR.lset(f, :hasSolidBlock, JR.call(this, :jm_hasSolidBlock, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
                JR.lset(f, :hasOffMap, JR.call(this, :jm_isOffMap, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
                if (JR.lget(f, :hasSolidBlock) || JR.lget(f, :hasOffMap)) do
                    JR.put(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                else
                    JR.put(this, :previousGeographicMapCellPosition, JR.lget(f, :possibleStepGeographicMapCellPosition))
                    throw({:jreturn, JR.lget(f, :possibleStepGeographicMapCellPosition)})
                end
            end
        else
            nil
        end
        JR.put(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end


  def jm_moveAndLand(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :topViewCharacterInterface, (JR.lget(f, :layer)))
            JR.call(JR.lget(f, :topViewCharacterInterface), :jm_terrainMove, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :x), JR.lget(f, :y)])
        else
            nil
        end
    end)
  end

  def jm_moveAndLand(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_moveAndLand, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_move(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :velocityProperties), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)]))
        JR.call(this, :jm_moveAndLand, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :geographicMapCellPosition), JR.lget(f, :velocityProperties), JR.lget(f, :layer), JR.lget(f, :x), JR.lget(f, :y)])
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_move(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_move, [this, a1, a2, a3, a4, a5, a6])


  def jm_left(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getLeftPosition, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :possibleStepGeographicMapCellPosition, JR.call(JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []), (JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []) - 1)]))
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :possibleStepGeographicMapCellPosition)])
            JR.lset(f, :hasSolidBlock, JR.call(this, :jm_hasSolidBlock, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
            if JR.lget(f, :hasSolidBlock) do
                if JR.get(this, :autoStepBlocks) do
                    JR.lset(f, :topViewCharacterInterface, (JR.lget(f, :layer)))
                    JR.call(JR.lget(f, :topViewCharacterInterface), :jm_leftp, [])
                else
                    JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.lset(f, :topViewCharacterInterface, (JR.lget(f, :layer)))
                JR.call(JR.lget(f, :topViewCharacterInterface), :jm_leftp, [])
            end
        end
    end)
  end


  def jm_right(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getRightPosition, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :layer)]))
        if (JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :possibleStepGeographicMapCellPosition, JR.call(JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []), (JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []) - 1)]))
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :possibleStepGeographicMapCellPosition)])
            JR.lset(f, :hasSolidBlock, JR.call(this, :jm_hasSolidBlock, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
            if JR.lget(f, :hasSolidBlock) do
                if JR.get(this, :autoStepBlocks) do
                    JR.lset(f, :topViewCharacterInterface, (JR.lget(f, :layer)))
                    JR.call(JR.lget(f, :topViewCharacterInterface), :jm_rightp, [])
                else
                    JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.lset(f, :topViewCharacterInterface, (JR.lget(f, :layer)))
                JR.call(JR.lget(f, :topViewCharacterInterface), :jm_rightp, [])
            end
        end
    end)
  end
end


