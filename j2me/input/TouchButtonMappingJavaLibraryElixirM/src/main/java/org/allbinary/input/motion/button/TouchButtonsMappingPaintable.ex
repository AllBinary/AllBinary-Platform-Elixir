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
# package org.allbinary.input.motion.button

defmodule TouchButtonsMappingPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :foregroundColor, 0)
    JR.put(this, :paintableTable, nil)
    JR.put(this, :touchButtonLocationHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.put(this, :paintableTable, JR.anew_of(0, fn -> JR.anew(0, nil) end))
        JR.put(this, :touchButtonLocationHelper, TouchButtonLocationHelper.jnew())
    nil
  end


  def jnew(p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicColor)
    this
  end

  def jinit(this, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.put(this, :foregroundColor, JR.call(p_basicColor, :jm_intValue, []))
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :paintableTable, JR.call(this, :jm_createPaintableTable, []))
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "updateRectangle", JR.lget(f, :e)])
        end
    end)
  end


  def jm_createPaintableTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_totalColumns = JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getTotalColumns, [])
        l_totalRows = JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getTotalRows, [])
        l_paintableTable = JR.anew_of(l_totalColumns, fn -> JR.anew(l_totalRows, nil) end)
        l_cellPositionFactory = CellPositionFactory.jm_getInstance()
        l_commonButtons = CommonButtons.jm_getInstance()
        (jloop_n66510 = fn jloop_n66510, l_index ->
          if (l_index >= 0) do
            (jloop_n66518 = fn jloop_n66518, l_rowIndex ->
              if (l_rowIndex >= 0) do
                JR.aset(JR.aget(JR.get(this, :paintableTable), l_index), l_rowIndex, TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :NONE), TouchButtonBlankResource.jm_getInstance(), JR.get(l_commonButtons, :NORMAL_BUTTON), JR.call(l_cellPositionFactory, :jm_getInstanceColRow, [l_index, l_rowIndex]), JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, []), JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getRowsRemainderHalf, [])))
                jloop_n66518.(jloop_n66518, JR.int32(l_rowIndex - 1))
              end
            end
            jloop_n66518.(jloop_n66518, JR.int32(l_totalRows - 1)))
            jloop_n66510.(jloop_n66510, JR.int32(l_index - 1))
          end
        end
        jloop_n66510.(jloop_n66510, JR.int32(l_totalColumns - 1)))
        throw({:jreturn, l_paintableTable})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_totalColumns = JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getTotalColumns, [])
        l_totalRows = JR.call(JR.get(this, :touchButtonLocationHelper), :jm_getTotalRows, [])
        (jloop_n67015 = fn jloop_n67015, l_index ->
          if (l_index >= 0) do
            (jloop_n67023 = fn jloop_n67023, l_rowIndex ->
              if (l_rowIndex >= 0) do
                JR.call(JR.aget(JR.aget(JR.get(this, :paintableTable), l_index), l_rowIndex), :jm_paint, [p_graphics])
                jloop_n67023.(jloop_n67023, JR.int32(l_rowIndex - 1))
              end
            end
            jloop_n67023.(jloop_n67023, JR.int32(l_totalRows - 1)))
            jloop_n67015.(jloop_n67015, JR.int32(l_index - 1))
          end
        end
        jloop_n67015.(jloop_n67015, JR.int32(l_totalColumns - 1)))
    end)
  end
end


