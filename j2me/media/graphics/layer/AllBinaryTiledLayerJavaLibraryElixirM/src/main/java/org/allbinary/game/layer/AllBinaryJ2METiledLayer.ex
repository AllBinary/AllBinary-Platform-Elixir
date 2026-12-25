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

  def jrc(), do: 1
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
        
        
        JR.rput(this, :font2, MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), 4))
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
        AllBinaryTiledLayer.jinit(this, p_dataId, JR.call(p_tiledLayer, :jm_getWidth, []), JR.call(p_tiledLayer, :jm_getHeight, []), JR.call(p_tiledLayer, :jm_getCellWidth, []), JR.call(p_tiledLayer, :jm_getCellHeight, []))
        AllBinaryJ2METiledLayer.jinitfields(this)
        JR.rput(this, :tiledLayerP, p_tiledLayer)
        JR.put(this, :debugColor, p_debugColor)
        JR.call(this, :jm_setCells, [p_mapTwoDArray])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :tiledLayerP), :jm_paint, [p_graphics])
    end)
  end


  def jm_paintDebug(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.call(p_graphics, :jm_setFont, [JR.get(this, :font2)])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :debugColor)])
        JR.lset(f, :x, JR.call(JR.get(this, :tiledLayerP), :jm_getX, []))
        JR.lset(f, :y, JR.call(JR.get(this, :tiledLayerP), :jm_getY, []))
        l_firstColumn = 0
        l_firstRow = 0
        l_totalColumns = JR.call(JR.get(this, :tiledLayerP), :jm_getColumns, [])
        l_totalRows = JR.call(JR.get(this, :tiledLayerP), :jm_getRows, [])
        l_x0 = JR.lget(f, :x)
        JR.lset(f, :tile, 0)
        l_tileHeight = JR.call(JR.get(this, :tiledLayerP), :jm_getCellHeight, [])
        l_tileWidth = JR.call(JR.get(this, :tiledLayerP), :jm_getCellWidth, [])
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringMaker = StringMaker.jnew()
        JR.lset(f, :rowIndex, l_firstRow)
        JR.jfor(fn -> (JR.lget(f, :rowIndex) < l_totalRows) end, fn -> JR.lpostinc(f, :rowIndex, 1, :int32); JR.lset(f, :y, JR.int32(JR.lget(f, :y) + l_tileHeight)) end, fn ->
            JR.lset(f, :x, l_x0)
            JR.lset(f, :columnIndex, l_firstColumn)
            JR.jfor(fn -> (JR.lget(f, :columnIndex) < l_totalColumns) end, fn -> JR.lpostinc(f, :columnIndex, 1, :int32); JR.lset(f, :x, JR.int32(JR.lget(f, :x) + l_tileWidth)) end, fn ->
                JR.lset(f, :tile, JR.call(JR.get(this, :tiledLayerP), :jm_getCell, [JR.lget(f, :columnIndex), JR.lget(f, :rowIndex)]))
                if (JR.lget(f, :tile) < 0) do
                    JR.lset(f, :tile, JR.call(JR.get(this, :tiledLayerP), :jm_getAnimatedTile, [JR.lget(f, :tile)]))
                end
                if (JR.lget(f, :tile) == 0) do
                    throw(:jcontinue)
                end
                JR.lpostinc(f, :tile, -1, :int32)
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(p_graphics, :jm_drawString, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_appendint, [JR.lget(f, :columnIndex)]), :jm_append, [JR.get(l_commonSeps, :COMMA)]), :jm_appendint, [JR.lget(f, :rowIndex)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.lget(f, :tile)]), :jm_toString, []), JR.int32(JR.lget(f, :x) + 5), JR.int32(JR.lget(f, :y) + 10), 0])
            end)
        end)
        JR.call(p_graphics, :jm_setFont, [l_font])
    end)
  end


  def jm_moveDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :tiledLayerP), :jm_move, [p_dx, p_dy])
        JR.scall(AllBinaryTiledLayer, :jm_moveDXY, [this, JR.int32(-p_dx), JR.int32(-p_dy)])
    end)
  end

  def jm_moveDXY(this, a1, a2), do: JR.scall(AllBinaryTiledLayer, :jm_moveDXY, [this, a1, a2])


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :tiledLayerP), :jm_setPosition, [p_x, p_y])
        JR.scall(AllBinaryTiledLayer, :jm_setPosition, [this, JR.int32(-p_x), JR.int32(-p_y), p_z])
    end)
  end

  def jm_setPosition(this, a1, a2, a3), do: JR.scall(AllBinaryTiledLayer, :jm_setPosition, [this, a1, a2, a3])


  def jm_getTiledLayer(this) do
    _ = this
    JR.get(this, :tiledLayerP)
  end


  def jm_getCellWidth(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getCellWidth, [])
  end


  def jm_getCellHeight(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getCellHeight, [])
  end


  def jm_getCell(this, p_col, p_row) when is_integer(p_col) and is_integer(p_row) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getCell, [p_col, p_row])
  end

  def jm_getCell(this, a1, a2), do: JR.scall(AllBinaryTiledLayer, :jm_getCell, [this, a1, a2])


  def jm_getColumns(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getColumns, [])
  end


  def jm_getRows(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getRows, [])
  end


  def jm_setCell(this, p_col, p_row, p_index) when is_integer(p_col) and is_integer(p_row) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :tiledLayerP), :jm_setCell, [p_col, p_row, p_index])
    end)
  end

  def jm_setCell(this, a1, a2, a3), do: JR.scall(AllBinaryTiledLayer, :jm_setCell, [this, a1, a2, a3])


  def jm_getAnimatedTile(this, p_animationTileIndex) when is_integer(p_animationTileIndex) do
    _ = this
    JR.call(JR.get(this, :tiledLayerP), :jm_getAnimatedTile, [p_animationTileIndex])
  end

  def jm_getAnimatedTile(this, a1), do: JR.scall(AllBinaryTiledLayer, :jm_getAnimatedTile, [this, a1])
end


