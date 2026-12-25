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

  def jrc(), do: 1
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
        JR.rput(this, :gravityUtil, GravityUtil.jm_getInstance())
        JR.rput(this, :geographicMapBehavior, MultiGeographicMapBehavior.jnew())
        
        
        JR.rput(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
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
        GeographicMapTopViewLayerBehavior.jinit(this, p_maxGravityActionIndex)
        GeographicMapTopViewGameLayerBehavior2.jinitfields(this)
        JR.put(this, :autoStepBlocks, p_autoStepBlocks)
        JR.put(this, :offsetY, p_offsetY)
    end)
  end


  def jm_gravity(this, p_velocityProperties, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            if !l_hasSolidBlock do
                JR.call(JR.get(this, :gravityUtil), :jm_process, [p_velocityProperties, JR.get(JR.get(this, :gravityUtil), :GAME_GRAVITY_VELOCITY)])
                JR.call(p_velocityProperties, :jm_limitXYToForwardAndReverseMaxVelocity, [])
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
      _ = nil
        l_xCellPosition = JR.int32(JR.call(p_layer, :jm_getXP, []) + JR.int32(-p_x))
        l_yCellPosition = JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.int32(-p_y))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end

  def jm_getPositionTopLeft(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionTopLeft, [this, a1, a2, a3, a4])


  def jm_getPositionTopRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xCellPosition = JR.int32(JR.int32(JR.call(p_layer, :jm_getXP, []) + JR.int32(-p_x)) + JR.call(p_layer, :jm_getWidth, []))
        l_yCellPosition = JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.int32(-p_y))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end

  def jm_getPositionTopRight(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionTopRight, [this, a1, a2, a3, a4])


  def jm_getPositionBottomLeft(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xCellPosition = JR.int32(JR.call(p_layer, :jm_getXP, []) + JR.int32(-p_x))
        l_yCellPosition = JR.int32(JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.int32(-p_y)) + JR.call(p_layer, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end

  def jm_getPositionBottomLeft(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionBottomLeft, [this, a1, a2, a3, a4])


  def jm_getPositionBottomRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xCellPosition = JR.int32(JR.int32(JR.call(p_layer, :jm_getXP, []) + JR.int32(-p_x)) + JR.call(p_layer, :jm_getWidth, []))
        l_yCellPosition = JR.int32(JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.int32(-p_y)) + JR.call(p_layer, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end

  def jm_getPositionBottomRight(this, a1, a2, a3, a4), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getPositionBottomRight, [this, a1, a2, a3, a4])


  def jm_getLeftPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xCellPosition = JR.call(p_layer, :jm_getXP, [])
        l_yCellPosition = JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.call(p_layer, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end


  def jm_getRightPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xCellPosition = JR.int32(JR.call(p_layer, :jm_getXP, []) + JR.call(p_layer, :jm_getWidth, []))
        l_yCellPosition = JR.int32(JR.call(p_layer, :jm_getYP, []) + JR.call(p_layer, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        l_topLeftGeographicMapCellPosition = __MODULE__.jm_getPositionTopLeft(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_topLeftGeographicMapCellPosition, p_velocityProperties, p_layer]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        l_topRightGeographicMapCellPosition = __MODULE__.jm_getPositionTopRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_topRightGeographicMapCellPosition, p_velocityProperties, p_layer]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        l_bottomLeftGeographicMapCellPosition = __MODULE__.jm_getPositionBottomLeft(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_bottomLeftGeographicMapCellPosition, p_velocityProperties, p_layer]))
        if (JR.lget(f, :geographicMapCellPosition) == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
        l_bottomRightGeographicMapCellPosition = __MODULE__.jm_getPositionBottomRight(this, p_geographicMapInterfaceArray, p_layer, p_x, p_y)
        JR.lset(f, :geographicMapCellPosition, JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_bottomRightGeographicMapCellPosition, p_velocityProperties, p_layer]))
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
      _ = nil
        if (p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_possibleStepGeographicMapCellPosition = p_geographicMapCellPosition
            l_tiledLayer = JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getAllBinaryTiledLayer, [])
            if ((((JR.call(l_possibleStepGeographicMapCellPosition, :jm_getColumn, []) > 0) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getRow, []) > 0)) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getColumn, []) < JR.call(l_tiledLayer, :jm_getColumns, []))) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getRow, []) < JR.call(l_tiledLayer, :jm_getRows, []))) do
                JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
                l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
                l_hasOffMap = JR.call(this, :jm_isOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
                if (l_hasSolidBlock || l_hasOffMap) do
                    JR.rput(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                else
                    JR.rput(this, :previousGeographicMapCellPosition, l_possibleStepGeographicMapCellPosition)
                    throw({:jreturn, l_possibleStepGeographicMapCellPosition})
                end
            end
        else
            nil
        end
        JR.rput(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end


  def jm_moveAndLand(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_topViewCharacterInterface = (p_layer)
            JR.call(l_topViewCharacterInterface, :jm_terrainMove, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_x, p_y])
        else
            nil
        end
    end)
  end

  def jm_moveAndLand(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_moveAndLand, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_move(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y])
        JR.call(this, :jm_moveAndLand, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y])
        if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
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
        l_geographicMapCellPosition = __MODULE__.jm_getLeftPosition(this, p_geographicMapInterfaceArray, p_layer)
        if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_possibleStepGeographicMapCellPosition = JR.call(JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(l_geographicMapCellPosition, :jm_getColumn, []), JR.int32(JR.call(l_geographicMapCellPosition, :jm_getRow, []) - 1)])
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            if l_hasSolidBlock do
                if JR.get(this, :autoStepBlocks) do
                    JR.lset(f, :topViewCharacterInterface, (p_layer))
                    JR.call(JR.lget(f, :topViewCharacterInterface), :jm_leftp, [])
                else
                    JR.call(JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.lset(f, :topViewCharacterInterface, (p_layer))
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
        l_geographicMapCellPosition = __MODULE__.jm_getRightPosition(this, p_geographicMapInterfaceArray, p_layer)
        if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_possibleStepGeographicMapCellPosition = JR.call(JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(l_geographicMapCellPosition, :jm_getColumn, []), JR.int32(JR.call(l_geographicMapCellPosition, :jm_getRow, []) - 1)])
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            if l_hasSolidBlock do
                if JR.get(this, :autoStepBlocks) do
                    JR.lset(f, :topViewCharacterInterface, (p_layer))
                    JR.call(JR.lget(f, :topViewCharacterInterface), :jm_rightp, [])
                else
                    JR.call(JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.lset(f, :topViewCharacterInterface, (p_layer))
                JR.call(JR.lget(f, :topViewCharacterInterface), :jm_rightp, [])
            end
        end
    end)
  end
end


