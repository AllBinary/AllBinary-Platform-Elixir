# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

defmodule AllBinaryJ2METiledLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AllBinaryTiledLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintDebug), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tiledLayerP, nil)
    JR.put(this, :debugColor, 0)
    JR.put(this, :font2, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :font2, Font.jm_getFont(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), 4))
    nil
  end


  def jnew(p_dataId, p_tiledLayer, p_mapTwoDArray, p_debugColor) when is_integer(p_debugColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dataId, p_tiledLayer, p_mapTwoDArray, p_debugColor)
    this
  end

  def jinit(this, p_dataId, p_tiledLayer, p_mapTwoDArray, p_debugColor) when is_integer(p_debugColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :dataId, p_dataId)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :mapTwoDArray, p_mapTwoDArray)
      JR.lset(f, :debugColor, p_debugColor)
        AllBinaryTiledLayer.jinit(this, JR.lget(f, :dataId), JR.call(JR.lget(f, :tiledLayer), :jm_getWidth, []), JR.call(JR.lget(f, :tiledLayer), :jm_getHeight, []), JR.call(JR.lget(f, :tiledLayer), :jm_getCellWidth, []), JR.call(JR.lget(f, :tiledLayer), :jm_getCellHeight, []))
        AllBinaryJ2METiledLayer.jinitfields(this)
        JR.put(this, :tiledLayerP, JR.lget(f, :tiledLayer))
        JR.put(this, :debugColor, JR.lget(f, :debugColor))
        JR.call(this, :jm_setCells, [JR.lget(f, :mapTwoDArray)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :tiledLayerP), :jm_paint, [JR.lget(f, :graphics)])
    end)
  end


  def jm_paintDebug(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.call(JR.lget(f, :graphics), :jm_setFont, [JR.get(this, :font2)])
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.get(this, :debugColor)])
        JR.lset(f, :x, JR.call(JR.get(this, :tiledLayerP), :jm_getX, []))
        JR.lset(f, :y, JR.call(JR.get(this, :tiledLayerP), :jm_getY, []))
        JR.lset(f, :firstColumn, 0)
        JR.lset(f, :firstRow, 0)
        JR.lset(f, :totalColumns, JR.call(JR.get(this, :tiledLayerP), :jm_getColumns, []))
        JR.lset(f, :totalRows, JR.call(JR.get(this, :tiledLayerP), :jm_getRows, []))
        JR.lset(f, :x0, JR.lget(f, :x))
        JR.lset(f, :tile, 0)
        JR.lset(f, :tileHeight, JR.call(JR.get(this, :tiledLayerP), :jm_getCellHeight, []))
        JR.lset(f, :tileWidth, JR.call(JR.get(this, :tiledLayerP), :jm_getCellWidth, []))
        JR.lset(f, :commonSeps, CommonSeps.jm_getInstance())
        JR.lset(f, :stringMaker, StringMaker.jnew())
        JR.lset(f, :rowIndex, JR.lget(f, :firstRow))
        JR.jfor(fn -> (JR.lget(f, :rowIndex) < JR.lget(f, :totalRows)) end, fn -> JR.lpostinc(f, :rowIndex, 1); JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :tileHeight))) end, fn ->
            JR.lset(f, :x, JR.lget(f, :x0))
            JR.lset(f, :columnIndex, JR.lget(f, :firstColumn))
            JR.jfor(fn -> (JR.lget(f, :columnIndex) < JR.lget(f, :totalColumns)) end, fn -> JR.lpostinc(f, :columnIndex, 1); JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.lget(f, :tileWidth))) end, fn ->
                JR.lset(f, :tile, JR.call(JR.get(this, :tiledLayerP), :jm_getCell, [JR.lget(f, :columnIndex), JR.lget(f, :rowIndex)]))
                if (JR.lget(f, :tile) < 0) do
                    JR.lset(f, :tile, JR.call(JR.get(this, :tiledLayerP), :jm_getAnimatedTile, [JR.lget(f, :tile)]))
                end
                if (JR.lget(f, :tile) == 0) do
                    throw(:jcontinue)
                end
                JR.lpostinc(f, :tile, -1)
                JR.call(JR.lget(f, :stringMaker), :jm_delete, [0, JR.call(JR.lget(f, :stringMaker), :jm_length, [])])
                JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.lget(f, :stringMaker), :jm_appendint, [JR.lget(f, :columnIndex)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :COMMA)]), :jm_appendint, [JR.lget(f, :rowIndex)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :COLON)]), :jm_appendint, [JR.lget(f, :tile)]), :jm_toString, []), JR.int32(JR.lget(f, :x) + 5), JR.int32(JR.lget(f, :y) + 10), 0])
            end)
        end)
        JR.call(JR.lget(f, :graphics), :jm_setFont, [JR.lget(f, :font)])
    end)
  end


  def jm_moveDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.call(JR.get(this, :tiledLayerP), :jm_move, [JR.lget(f, :dx), JR.lget(f, :dy)])
        JR.scall(AllBinaryTiledLayer, :jm_moveDXY, [this, -JR.lget(f, :dx), -JR.lget(f, :dy)])
    end)
  end

  def jm_moveDXY(this, a1, a2), do: JR.scall(AllBinaryTiledLayer, :jm_moveDXY, [this, a1, a2])


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
        JR.call(JR.get(this, :tiledLayerP), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y)])
        JR.scall(AllBinaryTiledLayer, :jm_setPosition, [this, -JR.lget(f, :x), -JR.lget(f, :y), JR.lget(f, :z)])
    end)
  end

  def jm_setPosition(this, a1, a2, a3), do: JR.scall(AllBinaryTiledLayer, :jm_setPosition, [this, a1, a2, a3])


  def jm_getTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :tiledLayerP)})
    end)
  end


  def jm_getCellWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getCellWidth, [])})
    end)
  end


  def jm_getCellHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getCellHeight, [])})
    end)
  end


  def jm_getCell(this, p_col, p_row) when is_integer(p_col) and is_integer(p_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :col, p_col)
      JR.lset(f, :row, p_row)
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getCell, [JR.lget(f, :col), JR.lget(f, :row)])})
    end)
  end

  def jm_getCell(this, a1, a2), do: JR.scall(AllBinaryTiledLayer, :jm_getCell, [this, a1, a2])


  def jm_getColumns(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getColumns, [])})
    end)
  end


  def jm_getRows(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getRows, [])})
    end)
  end


  def jm_setCell(this, p_col, p_row, p_index) when is_integer(p_col) and is_integer(p_row) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :col, p_col)
      JR.lset(f, :row, p_row)
      JR.lset(f, :index, p_index)
        JR.call(JR.get(this, :tiledLayerP), :jm_setCell, [JR.lget(f, :col), JR.lget(f, :row), JR.lget(f, :index)])
    end)
  end

  def jm_setCell(this, a1, a2, a3), do: JR.scall(AllBinaryTiledLayer, :jm_setCell, [this, a1, a2, a3])


  def jm_getAnimatedTile(this, p_animationTileIndex) when is_integer(p_animationTileIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationTileIndex, p_animationTileIndex)
        throw({:jreturn, JR.call(JR.get(this, :tiledLayerP), :jm_getAnimatedTile, [JR.lget(f, :animationTileIndex)])})
    end)
  end

  def jm_getAnimatedTile(this, a1), do: JR.scall(AllBinaryTiledLayer, :jm_getAnimatedTile, [this, a1])
end


