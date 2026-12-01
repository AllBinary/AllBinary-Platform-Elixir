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

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> VisibleCellPositionsSingleton.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :stationaryVisibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.put(this, :visibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.put(this, :currentlyVisibleCellPositions, JR.get(NullUtil.jm_getInstance(), :NULL_SHORT_ARRAY_ARRAY))
        JR.put(this, :ALL_VISIBLE_TILEDLAYER, SimpleTiledLayer.jnew(0, 0, 0, 0))
        JR.put(this, :simpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        JR.put(this, :paintSimpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, VisibleCellPositionsSingleton.jstatic_instance()})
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
        JR.call(LocalPlayerBuildingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.call(ScrollMapEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_init(this, p_simpleTiledLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :simpleTiledLayer, p_simpleTiledLayer)
        JR.put(this, :paintSimpleTiledLayer, JR.get(this, :ALL_VISIBLE_TILEDLAYER))
        JR.put(this, :currentIndex, 0)
        JR.lset(f, :rows, JR.call(JR.lget(f, :simpleTiledLayer), :jm_getRows, []))
        JR.lset(f, :columns, JR.call(JR.lget(f, :simpleTiledLayer), :jm_getColumns, []))
        JR.put(this, :stationaryVisibleCellPositions, JR.anew_of(JR.lget(f, :rows), fn -> JR.anew(JR.lget(f, :columns), 0) end))
        JR.put(this, :visibleCellPositions, JR.anew_of(JR.lget(f, :rows), fn -> JR.anew(JR.lget(f, :columns), 0) end))
        JR.put(this, :currentlyVisibleCellPositions, JR.anew_of(JR.lget(f, :rows), fn -> JR.anew(JR.lget(f, :columns), 0) end))
        JR.call(this, :jm_setSimpleTiledLayer, [JR.lget(f, :simpleTiledLayer)])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventObject, p_eventObject)
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onBuildingEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        JR.put(this, :paintSimpleTiledLayer, JR.get(this, :simpleTiledLayer))
    end)
  end


  def jm_onMoveEvent(this, p_scrollMapEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :scrollMapEvent, p_scrollMapEvent)
        JR.call(this, :jm_move, [JR.call(JR.lget(f, :scrollMapEvent), :jm_getDx, []), JR.call(JR.lget(f, :scrollMapEvent), :jm_getDy, [])])
    end)
  end


  def jm_addStationaryCellPositions(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :cellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.apostinc(JR.aget(JR.get(this, :stationaryVisibleCellPositions), JR.call(JR.lget(f, :cellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []), 1)
        end)
    end)
  end


  def jm_removeStationaryCellPositions(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :cellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.apostinc(JR.aget(JR.get(this, :stationaryVisibleCellPositions), JR.call(JR.lget(f, :cellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []), -1)
        end)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :currentIndex) == 0) do
            JR.lset(f, :temp, JR.get(this, :currentlyVisibleCellPositions))
            JR.put(this, :currentlyVisibleCellPositions, JR.get(this, :visibleCellPositions))
            JR.put(this, :visibleCellPositions, JR.lget(f, :temp))
            JR.lset(f, :index, JR.int32(JR.alength(JR.get(this, :visibleCellPositions)) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :index2, JR.int32(JR.alength(JR.aget(JR.get(this, :visibleCellPositions), 0)) - 1))
                JR.jfor(fn -> (JR.lget(f, :index2) >= 0) end, fn -> JR.lpostinc(f, :index2, -1) end, fn ->
                    JR.aset(JR.aget(JR.get(this, :visibleCellPositions), JR.lget(f, :index)), JR.lget(f, :index2), JR.aget(JR.aget(JR.get(this, :stationaryVisibleCellPositions), JR.lget(f, :index)), JR.lget(f, :index2)))
                end)
            end)
        end
        JR.postinc(this, :currentIndex, 1)
        if (JR.get(this, :currentIndex) > 10) do
            JR.put(this, :currentIndex, 0)
        end
    end)
  end


  def jm_shouldProcess(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :cellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.apostinc(JR.aget(JR.get(this, :visibleCellPositions), JR.call(JR.lget(f, :cellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []), 1)
        end)
    end)
  end


  def jm_isVisible(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        if (JR.aget(JR.aget(JR.get(this, :visibleCellPositions), JR.call(JR.lget(f, :cellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, [])) > 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_move(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.call(JR.call(this, :jm_getSimpleTiledLayer, []), :jm_moveDXY, [JR.lget(f, :dx), JR.lget(f, :dy)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :paintSimpleTiledLayer), :jm_paint, [JR.lget(f, :graphics), JR.get(this, :currentlyVisibleCellPositions)])
    end)
  end


  def jm_setSimpleTiledLayer(this, p_simpleTiledLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :simpleTiledLayer, p_simpleTiledLayer)
        JR.put(this, :simpleTiledLayer, JR.lget(f, :simpleTiledLayer))
    end)
  end


  def jm_getSimpleTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :simpleTiledLayer)})
    end)
  end
end


