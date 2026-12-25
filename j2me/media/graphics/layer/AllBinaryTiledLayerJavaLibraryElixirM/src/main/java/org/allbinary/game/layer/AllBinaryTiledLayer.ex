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

defmodule AllBinaryTiledLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Layer
  def jinterfaces(), do: [NamedInterface, PaintableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :cellWidth, 0)
    JR.put(this, :cellHeight, 0)
    JR.put(this, :halfWidth, 0)
    JR.put(this, :halfHeight, 0)
    JR.put(this, :halfCellWidth, 0)
    JR.put(this, :halfCellHeight, 0)
    JR.put(this, :dataId, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_dataId, p_width, p_height, p_cellWidth, p_cellHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dataId, p_width, p_height, p_cellWidth, p_cellHeight)
    this
  end

  def jinit(this, p_dataId, p_width, p_height, p_cellWidth, p_cellHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Layer.jinit(this, 0, 0)
        AllBinaryTiledLayer.jinitfields(this)
        JR.rput(this, :dataId, p_dataId)
        JR.call(this, :jm_setLayerWidth, [p_width])
        JR.call(this, :jm_setLayerHeight, [p_height])
        JR.scall(Layer, :jm_setPosition, [this, 0, 0, 0])
        JR.put(this, :cellWidth, p_cellWidth)
        JR.put(this, :cellHeight, p_cellHeight)
        JR.put(this, :halfWidth, (Bitwise.bsr(JR.call(this, :jm_getWidth, []), 1)))
        JR.put(this, :halfHeight, (Bitwise.bsr(JR.call(this, :jm_getHeight, []), 1)))
        JR.put(this, :halfCellWidth, (Bitwise.bsr(p_cellWidth, 1)))
        JR.put(this, :halfCellHeight, (Bitwise.bsr(p_cellHeight, 1)))
    end)
  end


  def jm_setCells(this, p_mapTwoDArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Start: r: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.alength(p_mapTwoDArray)])
        JR.call(l_stringBuffer, :jm_append, [" c: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.alength(JR.aget(p_mapTwoDArray, 0))])
        JR.call(l_stringBuffer, :jm_append, [" rows: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getRows, [])])
        JR.call(l_stringBuffer, :jm_append, [" columns: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getColumns, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "setCells"])
        l_rows = JR.call(this, :jm_getRows, [])
        l_columns = JR.call(this, :jm_getColumns, [])
        (jloop_n70296 = fn jloop_n70296, l_col ->
          if (l_col < l_columns) do
            (jloop_n70304 = fn jloop_n70304, l_row ->
              if (l_row < l_rows) do
                JR.call(this, :jm_setCell, [l_col, l_row, JR.aget(JR.aget(p_mapTwoDArray, l_row), l_col)])
                jloop_n70304.(jloop_n70304, JR.int32(l_row + 1))
              end
            end
            jloop_n70304.(jloop_n70304, 0))
            jloop_n70296.(jloop_n70296, JR.int32(l_col + 1))
          end
        end
        jloop_n70296.(jloop_n70296, 0))
    end)
  end


  def jm_updateCells(this, p_mapTwoDArray, p_fromTileId, p_toTileId) when is_integer(p_fromTileId) and is_integer(p_toTileId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rows = JR.call(this, :jm_getRows, [])
        l_columns = JR.call(this, :jm_getColumns, [])
        (jloop_n70654 = fn jloop_n70654, l_col ->
          if (l_col < l_columns) do
            (jloop_n70662 = fn jloop_n70662, l_row ->
              if (l_row < l_rows) do
                if (p_fromTileId == JR.aget(JR.aget(p_mapTwoDArray, l_row), l_col)) do
                    JR.aset(JR.aget(p_mapTwoDArray, l_row), l_col, p_toTileId)
                    JR.call(this, :jm_setCell, [l_col, l_row, JR.aget(JR.aget(p_mapTwoDArray, l_row), l_col)])
                end
                jloop_n70662.(jloop_n70662, JR.int32(l_row + 1))
              end
            end
            jloop_n70662.(jloop_n70662, 0))
            jloop_n70654.(jloop_n70654, JR.int32(l_col + 1))
          end
        end
        jloop_n70654.(jloop_n70654, 0))
    end)
  end

  def jm_updateCells(this, a1, a2, a3), do: JR.scall(Layer, :jm_updateCells, [this, a1, a2, a3])


  def jm_getName(this) do
    _ = this
    JR.class_name(this)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getX2(this) do
    _ = this
    JR.add(JR.get(this, :x), JR.call(this, :jm_getWidth, []))
  end


  def jm_getY2(this) do
    _ = this
    JR.add(JR.get(this, :y), JR.call(this, :jm_getHeight, []))
  end


  def jm_getZ2(this) do
    _ = this
    JR.int32((JR.add(JR.get(this, :z), JR.call(this, :jm_getDepth, []))))
  end


  def jm_getCellWidth(this) do
    _ = this
    JR.get(this, :cellWidth)
  end


  def jm_getCellHeight(this) do
    _ = this
    JR.get(this, :cellHeight)
  end


  def jm_getCell(this, p_col, p_row) when is_integer(p_col) and is_integer(p_row) do
    _ = this
    -1
  end

  def jm_getCell(this, a1, a2), do: JR.scall(Layer, :jm_getCell, [this, a1, a2])


  def jm_getColumns(this) do
    _ = this
    -1
  end


  def jm_getRows(this) do
    _ = this
    -1
  end


  def jm_setCell(this, p_col, p_row, p_tileIndex) when is_integer(p_col) and is_integer(p_row) and is_integer(p_tileIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setCell(this, a1, a2, a3), do: JR.scall(Layer, :jm_setCell, [this, a1, a2, a3])


  def jm_getHalfWidth(this) do
    _ = this
    JR.get(this, :halfWidth)
  end


  def jm_getHalfHeight(this) do
    _ = this
    JR.get(this, :halfHeight)
  end


  def jm_getDataId(this) do
    _ = this
    JR.get(this, :dataId)
  end


  def jm_getHalfCellWidth(this) do
    _ = this
    JR.get(this, :halfCellWidth)
  end


  def jm_getHalfCellHeight(this) do
    _ = this
    JR.get(this, :halfCellHeight)
  end


  def jm_isOnTileLayer(this, p_column, p_row) when is_integer(p_column) and is_integer(p_row) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((JR.call(this, :jm_getColumns, []) > p_column) && (JR.call(this, :jm_getRows, []) > p_row)) && (p_row >= 0)) && (p_column >= 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end

  def jm_isOnTileLayer(this, a1, a2), do: JR.scall(Layer, :jm_isOnTileLayer, [this, a1, a2])


  def jm_getAnimatedTile(this, p_animationTileIndex) when is_integer(p_animationTileIndex) do
    _ = this
    p_animationTileIndex
  end

  def jm_getAnimatedTile(this, a1), do: JR.scall(Layer, :jm_getAnimatedTile, [this, a1])
end


