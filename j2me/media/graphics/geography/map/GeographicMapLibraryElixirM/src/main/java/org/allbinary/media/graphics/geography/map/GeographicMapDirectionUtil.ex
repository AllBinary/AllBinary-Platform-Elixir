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
# package org.allbinary.media.graphics.geography.map

defmodule GeographicMapDirectionUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GeographicMapDirectionUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :MESSAGE, nil)
    JR.put(this, :ERROR, nil)
    JR.put(this, :EQUAL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :MESSAGE, "Cell Position should have been cached!!!")
        JR.rput(this, :ERROR, "Error: ")
        JR.rput(this, :EQUAL, " == ")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GeographicMapDirectionUtil.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getDirectionFromCellPositionToAdjacentCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fromColumn = JR.call(p_fromGeographicMapCellPosition, :jm_getColumn, [])
        l_fromRow = JR.call(p_fromGeographicMapCellPosition, :jm_getRow, [])
        l_goColumn = JR.call(p_toGeographicMapCellPosition, :jm_getColumn, [])
        l_goRow = JR.call(p_toGeographicMapCellPosition, :jm_getRow, [])
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (JR.int32(l_fromColumn - 1) == l_goColumn) do
            throw({:jreturn, JR.get(l_directionFactory, :LEFT)})
        else
            if (JR.int32(l_fromColumn + 1) == l_goColumn) do
            throw({:jreturn, JR.get(l_directionFactory, :RIGHT)})
        else
            if (JR.int32(l_fromRow - 1) == l_goRow) do
            throw({:jreturn, JR.get(l_directionFactory, :UP)})
        else
            if (JR.int32(l_fromRow + 1) == l_goRow) do
            throw({:jreturn, JR.get(l_directionFactory, :DOWN)})
        else
            if (p_fromGeographicMapCellPosition == p_toGeographicMapCellPosition) do
            throw({:jreturn, JR.get(l_directionFactory, :NO_DIRECTION)})
        else
            if ((l_fromRow == l_goRow) && (l_fromColumn == l_goColumn)) do
            throw({:jexception, JR.exception("Exception", JR.get(this, :MESSAGE))})
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(l_directionFactory, :NOT_BORDERED_WITH)})
    end)
  end


  def jm_getEightDirectionFromCellPositionToAdjacentCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fromColumn = JR.call(p_fromGeographicMapCellPosition, :jm_getColumn, [])
        l_fromRow = JR.call(p_fromGeographicMapCellPosition, :jm_getRow, [])
        l_goColumn = JR.call(p_toGeographicMapCellPosition, :jm_getColumn, [])
        l_goRow = JR.call(p_toGeographicMapCellPosition, :jm_getRow, [])
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (l_fromRow == l_goRow) do
            if (JR.int32(l_fromColumn - 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :LEFT)})
            else
                if (JR.int32(l_fromColumn + 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :RIGHT)})
            end
            end
        else
            if (JR.int32(l_fromRow - 1) == l_goRow) do
            if (l_fromColumn == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP)})
            end
            if (JR.int32(l_fromColumn - 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP_LEFT)})
            else
                if (JR.int32(l_fromColumn + 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP_RIGHT)})
            end
            end
        else
            if (JR.int32(l_fromRow + 1) == l_goRow) do
            if (l_fromColumn == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN)})
            end
            if (JR.int32(l_fromColumn - 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN_LEFT)})
            else
                if (JR.int32(l_fromColumn + 1) == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN_RIGHT)})
            end
            end
        else
            if (p_fromGeographicMapCellPosition == p_toGeographicMapCellPosition) do
            throw({:jreturn, JR.get(l_directionFactory, :NO_DIRECTION)})
        else
            if ((l_fromRow == l_goRow) && (l_fromColumn == l_goColumn)) do
            throw({:jexception, JR.exception("Exception", JR.get(this, :MESSAGE))})
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(l_directionFactory, :NOT_BORDERED_WITH)})
    end)
  end


  def jm_getDirectionFromCellPositionToCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fromColumn = JR.call(p_fromGeographicMapCellPosition, :jm_getColumn, [])
        l_fromRow = JR.call(p_fromGeographicMapCellPosition, :jm_getRow, [])
        l_goColumn = JR.call(p_toGeographicMapCellPosition, :jm_getColumn, [])
        l_goRow = JR.call(p_toGeographicMapCellPosition, :jm_getRow, [])
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (l_fromColumn > l_goColumn) do
            throw({:jreturn, JR.get(l_directionFactory, :LEFT)})
        else
            if (l_fromColumn < l_goColumn) do
            throw({:jreturn, JR.get(l_directionFactory, :RIGHT)})
        else
            if (l_fromRow > l_goRow) do
            throw({:jreturn, JR.get(l_directionFactory, :UP)})
        else
            if (l_fromRow < l_goRow) do
            throw({:jreturn, JR.get(l_directionFactory, :DOWN)})
        end
        end
        end
        end
        l_stringMaker = StringMaker.jnew()
        l_string = JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [CellPosition.jm_toStringCellPosition(p_fromGeographicMapCellPosition)]), :jm_append, [" == "]), :jm_append, [CellPosition.jm_toStringCellPosition(p_toGeographicMapCellPosition)]), :jm_toString, [])
        JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["Error: "]), :jm_append, [l_string]), :jm_toString, []))})
    end)
  end


  def jm_getEightDirectionFromCellPositionToCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fromColumn = JR.call(p_fromGeographicMapCellPosition, :jm_getColumn, [])
        l_fromRow = JR.call(p_fromGeographicMapCellPosition, :jm_getRow, [])
        l_goColumn = JR.call(p_toGeographicMapCellPosition, :jm_getColumn, [])
        l_goRow = JR.call(p_toGeographicMapCellPosition, :jm_getRow, [])
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (p_fromGeographicMapCellPosition == p_toGeographicMapCellPosition) do
            throw({:jreturn, JR.get(l_directionFactory, :NO_DIRECTION)})
        else
            if (l_fromRow == l_goRow) do
            if (l_fromColumn > l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :LEFT)})
            else
                if (l_fromColumn < l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :RIGHT)})
            end
            end
        else
            if (l_fromRow > l_goRow) do
            if (l_fromColumn > l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP_LEFT)})
            else
                if (l_fromColumn < l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP_RIGHT)})
            else
                if (l_fromColumn == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :UP)})
            end
            end
            end
        else
            if (l_fromRow < l_goRow) do
            if (l_fromColumn > l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN_LEFT)})
            else
                if (l_fromColumn < l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN_RIGHT)})
            else
                if (l_fromColumn == l_goColumn) do
                throw({:jreturn, JR.get(l_directionFactory, :DOWN)})
            end
            end
            end
        end
        end
        end
        end
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ERROR)])
        JR.call(l_stringBuffer, :jm_append, [CellPosition.jm_toStringCellPosition(p_fromGeographicMapCellPosition)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EQUAL)])
        JR.call(l_stringBuffer, :jm_append, [CellPosition.jm_toStringCellPosition(p_toGeographicMapCellPosition)])
        throw({:jexception, JR.exception("Exception", JR.call(l_stringBuffer, :jm_toString, []))})
    end)
  end
end


