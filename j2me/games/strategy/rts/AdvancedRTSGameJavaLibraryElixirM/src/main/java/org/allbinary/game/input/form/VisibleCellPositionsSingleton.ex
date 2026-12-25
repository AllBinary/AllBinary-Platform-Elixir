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
# package org.allbinary.game.input.form

defmodule VisibleCellPositionsSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BuildingEventListenerInterface, ScrollMapEventListenerInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: SimpleTiledLayer
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onBuildingEvent), do: RTSLayerEvent
  def jparam_type(:jm_onMoveEvent), do: ScrollMapEvent
  def jparam_type(:jm_addStationaryCellPositions), do: BasicArrayList
  def jparam_type(:jm_removeStationaryCellPositions), do: BasicArrayList
  def jparam_type(:jm_addCellPositions), do: BasicArrayList
  def jparam_type(:jm_isVisible), do: CellPosition
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setSimpleTiledLayer), do: SimpleTiledLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(VisibleCellPositionsSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stationaryVisibleCellPositions, nil)
    JR.put(this, :visibleCellPositions, nil)
    JR.put(this, :currentlyVisibleCellPositions, nil)
    JR.put(this, :ALL_VISIBLE_TILEDLAYER, nil)
    JR.put(this, :simpleTiledLayer, nil)
    JR.put(this, :paintSimpleTiledLayer, nil)
    JR.put(this, :currentIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stationaryVisibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.rput(this, :visibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.rput(this, :currentlyVisibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.rput(this, :ALL_VISIBLE_TILEDLAYER, SimpleTiledLayer.jnew(0, 0, 0, 0))
        JR.rput(this, :simpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        JR.rput(this, :paintSimpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    VisibleCellPositionsSingleton.jstatic_instance()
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
        JR.call(LocalPlayerBuildingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.call(ScrollMapEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_init(this, p_simpleTiledLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paintSimpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        JR.put(this, :currentIndex, 0)
        l_rows = JR.call(p_simpleTiledLayer, :jm_getRows, [])
        l_columns = JR.call(p_simpleTiledLayer, :jm_getColumns, [])
        JR.rput(this, :stationaryVisibleCellPositions, JR.anew_of(l_rows, fn -> JR.anew(l_columns, 0) end))
        JR.rput(this, :visibleCellPositions, JR.anew_of(l_rows, fn -> JR.anew(l_columns, 0) end))
        JR.rput(this, :currentlyVisibleCellPositions, JR.anew_of(l_rows, fn -> JR.anew(l_columns, 0) end))
        __MODULE__.jm_setSimpleTiledLayer(this, p_simpleTiledLayer)
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onBuildingEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paintSimpleTiledLayer, JR.get(this, :simpleTiledLayer))
    end)
  end


  def jm_onMoveEvent(this, p_scrollMapEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_move, [JR.call(p_scrollMapEvent, :jm_getDx, []), JR.call(p_scrollMapEvent, :jm_getDy, [])])
    end)
  end


  def jm_addStationaryCellPositions(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71133 = fn jloop_n71133, l_index ->
          if (l_index >= 0) do
            l_cellPosition = JR.call(p_list, :jm_get, [l_index])
            JR.apostinc(JR.aget(JR.get(this, :stationaryVisibleCellPositions), JR.call(l_cellPosition, :jm_getRow, [])), JR.call(l_cellPosition, :jm_getColumn, []), 1, :auto)
            jloop_n71133.(jloop_n71133, JR.int32(l_index - 1))
          end
        end
        jloop_n71133.(jloop_n71133, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_removeStationaryCellPositions(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71395 = fn jloop_n71395, l_index ->
          if (l_index >= 0) do
            l_cellPosition = JR.call(p_list, :jm_get, [l_index])
            JR.apostinc(JR.aget(JR.get(this, :stationaryVisibleCellPositions), JR.call(l_cellPosition, :jm_getRow, [])), JR.call(l_cellPosition, :jm_getColumn, []), -1, :auto)
            jloop_n71395.(jloop_n71395, JR.int32(l_index - 1))
          end
        end
        jloop_n71395.(jloop_n71395, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentIndex) == 0) do
            l_temp = JR.get(this, :currentlyVisibleCellPositions)
            JR.rput(this, :currentlyVisibleCellPositions, JR.get(this, :visibleCellPositions))
            JR.rput(this, :visibleCellPositions, l_temp)
            (jloop_n71795 = fn jloop_n71795, l_index ->
              if (l_index >= 0) do
                (jloop_n71803 = fn jloop_n71803, l_index2 ->
                  if (l_index2 >= 0) do
                    JR.aset(JR.aget(JR.get(this, :visibleCellPositions), l_index), l_index2, JR.aget(JR.aget(JR.get(this, :stationaryVisibleCellPositions), l_index), l_index2))
                    jloop_n71803.(jloop_n71803, JR.int32(l_index2 - 1))
                  end
                end
                jloop_n71803.(jloop_n71803, JR.int32(JR.alength(JR.aget(JR.get(this, :visibleCellPositions), 0)) - 1)))
                jloop_n71795.(jloop_n71795, JR.int32(l_index - 1))
              end
            end
            jloop_n71795.(jloop_n71795, JR.int32(JR.alength(JR.get(this, :visibleCellPositions)) - 1)))
        end
        JR.postinc(this, :currentIndex, 1, :int32)
        if (JR.get(this, :currentIndex) > 10) do
            JR.put(this, :currentIndex, 0)
        end
    end)
  end


  def jm_shouldProcess(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentIndex) == 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_addCellPositions(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n72257 = fn jloop_n72257, l_index ->
          if (l_index >= 0) do
            l_cellPosition = JR.call(p_list, :jm_get, [l_index])
            JR.apostinc(JR.aget(JR.get(this, :visibleCellPositions), JR.call(l_cellPosition, :jm_getRow, [])), JR.call(l_cellPosition, :jm_getColumn, []), 1, :auto)
            jloop_n72257.(jloop_n72257, JR.int32(l_index - 1))
          end
        end
        jloop_n72257.(jloop_n72257, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_isVisible(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.aget(JR.get(this, :visibleCellPositions), JR.call(p_cellPosition, :jm_getRow, [])), JR.call(p_cellPosition, :jm_getColumn, [])) > 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_move(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getSimpleTiledLayer, []), :jm_moveDXY, [p_dx, p_dy])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paintSimpleTiledLayer), :jm_paint, [p_graphics, JR.get(this, :currentlyVisibleCellPositions)])
    end)
  end


  def jm_setSimpleTiledLayer(this, p_simpleTiledLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :simpleTiledLayer, p_simpleTiledLayer)
    end)
  end


  def jm_getSimpleTiledLayer(this) do
    _ = this
    JR.get(this, :simpleTiledLayer)
  end
end


