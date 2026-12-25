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
# package org.allbinary.game.layer.geographic.map

defmodule MiniMapLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayer
  def jinterfaces(), do: [GeographicMapCellPositionEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onRemoveGeographicMapCellPositionEvent), do: GeographicMapCellPositionEvent
  def jparam_type(:jm_onGeographicMapCellPositionEvent), do: GeographicMapCellPositionEvent
  def jparam_type(:jm_paintDots), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allBinaryTiledLayer, nil)
    JR.put(this, :geographicMapCellPositionFactory, nil)
    JR.put(this, :list, nil)
    JR.put(this, :basicColorList, nil)
    JR.put(this, :positionList, nil)
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_geographicMapInterface, p_viewPosition) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface, p_viewPosition)
    this
  end

  def jinit(this, p_geographicMapInterface, p_viewPosition) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryLayer.jinit(this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), GameRectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, JR.call(p_viewPosition, :jm_getY, [])]), JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getWidth, []), JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getHeight, [])), p_viewPosition)
        MiniMapLayer.jinitfields(this)
        JR.rput(this, :allBinaryTiledLayer, JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []))
        JR.rput(this, :geographicMapCellPositionFactory, JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, []))
        JR.rput(this, :animationInterface, CircleFilledAnimation.jnew(JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getCellWidth, []), JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getCellHeight, []), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :basicColorList, BasicArrayListD.jnew())
        JR.rput(this, :positionList, BasicArrayListD.jnew())
        JR.call(GeographicMapCellPositionEventHandler.jm_getInstance(), :jm_addListener, [this])
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :allBinaryTiledLayer), :jm_setPosition, [JR.get(this, :x), JR.get(this, :y), JR.get(this, :z)])
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onRemoveGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_colorCompositeInterface = JR.call(p_geographicMapCellPositionEvent, :jm_getSource, [])
        l_index = JR.call(JR.get(this, :list), :jm_indexOf, [l_colorCompositeInterface])
        if (l_index >= 0) do
            JR.call(JR.get(this, :list), :jm_removeAt, [l_index])
            JR.call(JR.get(this, :basicColorList), :jm_removeAt, [l_index])
            JR.call(JR.get(this, :positionList), :jm_removeAt, [l_index])
        end
    end)
  end


  def jm_onGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_colorCompositeInterface = JR.call(p_geographicMapCellPositionEvent, :jm_getSource, [])
        JR.lset(f, :layerIndex, -1)
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        JR.lset(f, :nextColorCompositeInterface, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            JR.lset(f, :nextColorCompositeInterface, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
            if (JR.lget(f, :nextColorCompositeInterface) == l_colorCompositeInterface) do
                JR.lset(f, :layerIndex, JR.lget(f, :index))
                throw(:jbreak)
            end
        end)
        l_geographicMapCellPosition = JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getInstance, [JR.call(p_geographicMapCellPositionEvent, :jm_getGeographicMapCellPosition, [])])
        l_point = JR.call(l_geographicMapCellPosition, :jm_getPoint, [])
        if (JR.lget(f, :layerIndex) == -1) do
            JR.call(JR.get(this, :list), :jm_add, [l_colorCompositeInterface])
            l_basicColor = JR.call(l_colorCompositeInterface, :jm_getBasicColorP, [])
            JR.call(JR.get(this, :basicColorList), :jm_add, [l_basicColor])
            JR.call(JR.get(this, :positionList), :jm_add, [l_point])
            JR.lset(f, :layerIndex, JR.int32(JR.call(JR.get(this, :basicColorList), :jm_size, []) - 1))
        else
            JR.call(JR.get(this, :positionList), :jm_set, [JR.lget(f, :layerIndex), l_point])
        end
    end)
  end


  def jm_paintDots(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_localPositionList = JR.get(this, :positionList)
        l_localBasicColorList = JR.get(this, :basicColorList)
        l_length = JR.call(l_localPositionList, :jm_size, [])
        JR.lset(f, :point, nil)
        JR.lset(f, :basicColor, nil)
        JR.lset(f, :index, l_length)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :point, JR.call(l_localPositionList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :basicColor, JR.call(l_localBasicColorList, :jm_get, [JR.lget(f, :index)]))
            JR.call(p_graphics, :jm_setColor, [JR.call(JR.lget(f, :basicColor), :jm_intValue, [])])
            JR.call(JR.get(this, :animationInterface), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
            JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.add(JR.call(JR.lget(f, :point), :jm_getX, []), JR.get(this, :x)), JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), JR.get(this, :y))])
        end)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :allBinaryTiledLayer), :jm_paint, [p_graphics])
        JR.call(this, :jm_paintDots, [p_graphics])
    end)
  end
end


