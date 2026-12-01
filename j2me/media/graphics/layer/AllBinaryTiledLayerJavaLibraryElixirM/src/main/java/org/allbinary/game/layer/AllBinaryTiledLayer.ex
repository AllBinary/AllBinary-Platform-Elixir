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
      JR.lset(f, :dataId, p_dataId)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :cellWidth, p_cellWidth)
      JR.lset(f, :cellHeight, p_cellHeight)
        Layer.jinit(this, 0, 0)
        AllBinaryTiledLayer.jinitfields(this)
        JR.put(this, :dataId, JR.lget(f, :dataId))
        JR.call(this, :jm_setLayerWidth, [JR.lget(f, :width)])
        JR.call(this, :jm_setLayerHeight, [JR.lget(f, :height)])
        JR.scall(Layer, :jm_setPosition, [this, 0, 0, 0])
        JR.put(this, :cellWidth, JR.lget(f, :cellWidth))
        JR.put(this, :cellHeight, JR.lget(f, :cellHeight))
        JR.put(this, :halfWidth, (Bitwise.bsr(JR.call(this, :jm_getWidth, []), 1)))
        JR.put(this, :halfHeight, (Bitwise.bsr(JR.call(this, :jm_getHeight, []), 1)))
        JR.put(this, :halfCellWidth, (Bitwise.bsr(JR.lget(f, :cellWidth), 1)))
        JR.put(this, :halfCellHeight, (Bitwise.bsr(JR.lget(f, :cellHeight), 1)))
    end)
  end


  def jm_setCells(this, p_mapTwoDArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mapTwoDArray, p_mapTwoDArray)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Start: r: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.alength(JR.lget(f, :mapTwoDArray))])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" c: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.alength(JR.aget(JR.lget(f, :mapTwoDArray), 0))])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" rows: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getRows, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" columns: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getColumns, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "setCells"])
        JR.lset(f, :rows, JR.call(this, :jm_getRows, []))
        JR.lset(f, :columns, JR.call(this, :jm_getColumns, []))
        JR.lset(f, :col, 0)
        JR.jfor(fn -> (JR.lget(f, :col) < JR.lget(f, :columns)) end, fn -> JR.lpostinc(f, :col, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :rows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.call(this, :jm_setCell, [JR.lget(f, :col), JR.lget(f, :row), JR.aget(JR.aget(JR.lget(f, :mapTwoDArray), JR.lget(f, :row)), JR.lget(f, :col))])
            end)
        end)
    end)
  end


  def jm_updateCells(this, p_mapTwoDArray, p_fromTileId, p_toTileId) when is_integer(p_fromTileId) and is_integer(p_toTileId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mapTwoDArray, p_mapTwoDArray)
      JR.lset(f, :fromTileId, p_fromTileId)
      JR.lset(f, :toTileId, p_toTileId)
        JR.lset(f, :rows, JR.call(this, :jm_getRows, []))
        JR.lset(f, :columns, JR.call(this, :jm_getColumns, []))
        JR.lset(f, :col, 0)
        JR.jfor(fn -> (JR.lget(f, :col) < JR.lget(f, :columns)) end, fn -> JR.lpostinc(f, :col, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :rows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                if (JR.lget(f, :fromTileId) == JR.aget(JR.aget(JR.lget(f, :mapTwoDArray), JR.lget(f, :row)), JR.lget(f, :col))) do
                    JR.aset(JR.aget(JR.lget(f, :mapTwoDArray), JR.lget(f, :row)), JR.lget(f, :col), JR.lget(f, :toTileId))
                    JR.call(this, :jm_setCell, [JR.lget(f, :col), JR.lget(f, :row), JR.aget(JR.aget(JR.lget(f, :mapTwoDArray), JR.lget(f, :row)), JR.lget(f, :col))])
                end
            end)
        end)
    end)
  end

  def jm_updateCells(this, a1, a2, a3), do: JR.scall(Layer, :jm_updateCells, [this, a1, a2, a3])


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.class_name(this)})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        nil
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        nil
    end)
  end


  def jm_getX2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.add(JR.get(this, :x), JR.call(this, :jm_getWidth, []))})
    end)
  end


  def jm_getY2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.add(JR.get(this, :y), JR.call(this, :jm_getHeight, []))})
    end)
  end


  def jm_getZ2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32((JR.add(JR.get(this, :z), JR.call(this, :jm_getDepth, []))))})
    end)
  end


  def jm_getCellWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cellWidth)})
    end)
  end


  def jm_getCellHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cellHeight)})
    end)
  end


  def jm_getCell(this, p_col, p_row) when is_integer(p_col) and is_integer(p_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :col, p_col)
      JR.lset(f, :row, p_row)
        throw({:jreturn, -1})
    end)
  end

  def jm_getCell(this, a1, a2), do: JR.scall(Layer, :jm_getCell, [this, a1, a2])


  def jm_getColumns(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, -1})
    end)
  end


  def jm_getRows(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, -1})
    end)
  end


  def jm_setCell(this, p_col, p_row, p_tileIndex) when is_integer(p_col) and is_integer(p_row) and is_integer(p_tileIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :col, p_col)
      JR.lset(f, :row, p_row)
      JR.lset(f, :tileIndex, p_tileIndex)
        nil
    end)
  end

  def jm_setCell(this, a1, a2, a3), do: JR.scall(Layer, :jm_setCell, [this, a1, a2, a3])


  def jm_getHalfWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :halfWidth)})
    end)
  end


  def jm_getHalfHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :halfHeight)})
    end)
  end


  def jm_getDataId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :dataId)})
    end)
  end


  def jm_getHalfCellWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :halfCellWidth)})
    end)
  end


  def jm_getHalfCellHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :halfCellHeight)})
    end)
  end


  def jm_isOnTileLayer(this, p_column, p_row) when is_integer(p_column) and is_integer(p_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :column, p_column)
      JR.lset(f, :row, p_row)
        if ((((JR.call(this, :jm_getColumns, []) > JR.lget(f, :column)) && (JR.call(this, :jm_getRows, []) > JR.lget(f, :row))) && (JR.lget(f, :row) >= 0)) && (JR.lget(f, :column) >= 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end

  def jm_isOnTileLayer(this, a1, a2), do: JR.scall(Layer, :jm_isOnTileLayer, [this, a1, a2])


  def jm_getAnimatedTile(this, p_animationTileIndex) when is_integer(p_animationTileIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationTileIndex, p_animationTileIndex)
        throw({:jreturn, JR.lget(f, :animationTileIndex)})
    end)
  end

  def jm_getAnimatedTile(this, a1), do: JR.scall(Layer, :jm_getAnimatedTile, [this, a1])
end


