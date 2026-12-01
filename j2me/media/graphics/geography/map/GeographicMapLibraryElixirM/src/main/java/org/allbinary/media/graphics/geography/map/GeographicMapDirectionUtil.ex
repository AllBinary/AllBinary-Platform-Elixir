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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> GeographicMapDirectionUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :MESSAGE, "Cell Position should have been cached!!!")
        JR.put(this, :ERROR, "Error: ")
        JR.put(this, :EQUAL, " == ")
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, GeographicMapDirectionUtil.jstatic_instance()})
    end)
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
      f = JR.frame()
      _ = f
      JR.lset(f, :fromGeographicMapCellPosition, p_fromGeographicMapCellPosition)
      JR.lset(f, :toGeographicMapCellPosition, p_toGeographicMapCellPosition)
        JR.lset(f, :fromColumn, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :fromRow, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :goColumn, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :goRow, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :directionFactory, DirectionFactory.jm_getInstance())
        if (JR.int32(JR.lget(f, :fromColumn) - 1) == JR.lget(f, :goColumn)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :LEFT)})
        else
            if (JR.int32(JR.lget(f, :fromColumn) + 1) == JR.lget(f, :goColumn)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :RIGHT)})
        else
            if (JR.int32(JR.lget(f, :fromRow) - 1) == JR.lget(f, :goRow)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP)})
        else
            if (JR.int32(JR.lget(f, :fromRow) + 1) == JR.lget(f, :goRow)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN)})
        else
            if (JR.lget(f, :fromGeographicMapCellPosition) == JR.lget(f, :toGeographicMapCellPosition)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :NO_DIRECTION)})
        else
            if ((JR.lget(f, :fromRow) == JR.lget(f, :goRow)) && (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn))) do
            throw({:jexception, JR.exception("Exception", JR.get(this, :MESSAGE))})
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :NOT_BORDERED_WITH)})
    end)
  end


  def jm_getEightDirectionFromCellPositionToAdjacentCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fromGeographicMapCellPosition, p_fromGeographicMapCellPosition)
      JR.lset(f, :toGeographicMapCellPosition, p_toGeographicMapCellPosition)
        JR.lset(f, :fromColumn, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :fromRow, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :goColumn, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :goRow, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :directionFactory, DirectionFactory.jm_getInstance())
        if (JR.lget(f, :fromRow) == JR.lget(f, :goRow)) do
            if (JR.int32(JR.lget(f, :fromColumn) - 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :LEFT)})
            else
                if (JR.int32(JR.lget(f, :fromColumn) + 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :RIGHT)})
            end
            end
        else
            if (JR.int32(JR.lget(f, :fromRow) - 1) == JR.lget(f, :goRow)) do
            if (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP)})
            end
            if (JR.int32(JR.lget(f, :fromColumn) - 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP_LEFT)})
            else
                if (JR.int32(JR.lget(f, :fromColumn) + 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP_RIGHT)})
            end
            end
        else
            if (JR.int32(JR.lget(f, :fromRow) + 1) == JR.lget(f, :goRow)) do
            if (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN)})
            end
            if (JR.int32(JR.lget(f, :fromColumn) - 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN_LEFT)})
            else
                if (JR.int32(JR.lget(f, :fromColumn) + 1) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN_RIGHT)})
            end
            end
        else
            if (JR.lget(f, :fromGeographicMapCellPosition) == JR.lget(f, :toGeographicMapCellPosition)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :NO_DIRECTION)})
        else
            if ((JR.lget(f, :fromRow) == JR.lget(f, :goRow)) && (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn))) do
            throw({:jexception, JR.exception("Exception", JR.get(this, :MESSAGE))})
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :NOT_BORDERED_WITH)})
    end)
  end


  def jm_getDirectionFromCellPositionToCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fromGeographicMapCellPosition, p_fromGeographicMapCellPosition)
      JR.lset(f, :toGeographicMapCellPosition, p_toGeographicMapCellPosition)
        JR.lset(f, :fromColumn, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :fromRow, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :goColumn, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :goRow, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :directionFactory, DirectionFactory.jm_getInstance())
        if (JR.lget(f, :fromColumn) > JR.lget(f, :goColumn)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :LEFT)})
        else
            if (JR.lget(f, :fromColumn) < JR.lget(f, :goColumn)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :RIGHT)})
        else
            if (JR.lget(f, :fromRow) > JR.lget(f, :goRow)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP)})
        else
            if (JR.lget(f, :fromRow) < JR.lget(f, :goRow)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN)})
        end
        end
        end
        end
        JR.lset(f, :stringMaker, StringMaker.jnew())
        JR.lset(f, :string, JR.call(JR.call(JR.call(JR.call(JR.lget(f, :stringMaker), :jm_append, [CellPosition.jm_toStringCellPosition(JR.lget(f, :fromGeographicMapCellPosition))]), :jm_append, [" == "]), :jm_append, [CellPosition.jm_toStringCellPosition(JR.lget(f, :toGeographicMapCellPosition))]), :jm_toString, []))
        JR.call(JR.lget(f, :stringMaker), :jm_delete, [0, JR.call(JR.lget(f, :stringMaker), :jm_length, [])])
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(JR.lget(f, :stringMaker), :jm_append, ["Error: "]), :jm_append, [JR.lget(f, :string)]), :jm_toString, []))})
    end)
  end


  def jm_getEightDirectionFromCellPositionToCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fromGeographicMapCellPosition, p_fromGeographicMapCellPosition)
      JR.lset(f, :toGeographicMapCellPosition, p_toGeographicMapCellPosition)
        JR.lset(f, :fromColumn, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :fromRow, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :goColumn, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :goRow, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :directionFactory, DirectionFactory.jm_getInstance())
        if (JR.lget(f, :fromGeographicMapCellPosition) == JR.lget(f, :toGeographicMapCellPosition)) do
            throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :NO_DIRECTION)})
        else
            if (JR.lget(f, :fromRow) == JR.lget(f, :goRow)) do
            if (JR.lget(f, :fromColumn) > JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :LEFT)})
            else
                if (JR.lget(f, :fromColumn) < JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :RIGHT)})
            end
            end
        else
            if (JR.lget(f, :fromRow) > JR.lget(f, :goRow)) do
            if (JR.lget(f, :fromColumn) > JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP_LEFT)})
            else
                if (JR.lget(f, :fromColumn) < JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP_RIGHT)})
            else
                if (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :UP)})
            end
            end
            end
        else
            if (JR.lget(f, :fromRow) < JR.lget(f, :goRow)) do
            if (JR.lget(f, :fromColumn) > JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN_LEFT)})
            else
                if (JR.lget(f, :fromColumn) < JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN_RIGHT)})
            else
                if (JR.lget(f, :fromColumn) == JR.lget(f, :goColumn)) do
                throw({:jreturn, JR.get(JR.lget(f, :directionFactory), :DOWN)})
            end
            end
            end
        end
        end
        end
        end
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :ERROR)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [CellPosition.jm_toStringCellPosition(JR.lget(f, :fromGeographicMapCellPosition))])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :EQUAL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [CellPosition.jm_toStringCellPosition(JR.lget(f, :toGeographicMapCellPosition))])
        throw({:jexception, JR.exception("Exception", JR.call(JR.lget(f, :stringBuffer), :jm_toString, []))})
    end)
  end
end


