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
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :viewPosition, p_viewPosition)
        AllBinaryLayer.jinit(this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Rectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, JR.call(JR.lget(f, :viewPosition), :jm_getY, [])]), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getWidth, []), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getHeight, [])), JR.lget(f, :viewPosition))
        MiniMapLayer.jinitfields(this)
        JR.put(this, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.put(this, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.put(this, :animationInterface, CircleFilledAnimation.jnew(JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getCellWidth, []), JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getCellHeight, []), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        JR.put(this, :list, BasicArrayListD.jnew())
        JR.put(this, :basicColorList, BasicArrayListD.jnew())
        JR.put(this, :positionList, BasicArrayListD.jnew())
        JR.call(GeographicMapCellPositionEventHandler.jm_getInstance(), :jm_addListener, [this])
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :allBinaryTiledLayer), :jm_setPosition, [JR.get(this, :x), JR.get(this, :y), JR.get(this, :z)])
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


  def jm_onRemoveGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionEvent, p_geographicMapCellPositionEvent)
        JR.lset(f, :colorCompositeInterface, JR.call(JR.lget(f, :geographicMapCellPositionEvent), :jm_getSource, []))
        JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_indexOf, [JR.lget(f, :colorCompositeInterface)]))
        if (JR.lget(f, :index) >= 0) do
            JR.call(JR.get(this, :list), :jm_removeAt, [JR.lget(f, :index)])
            JR.call(JR.get(this, :basicColorList), :jm_removeAt, [JR.lget(f, :index)])
            JR.call(JR.get(this, :positionList), :jm_removeAt, [JR.lget(f, :index)])
        end
    end)
  end


  def jm_onGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionEvent, p_geographicMapCellPositionEvent)
        JR.lset(f, :colorCompositeInterface, JR.call(JR.lget(f, :geographicMapCellPositionEvent), :jm_getSource, []))
        JR.lset(f, :layerIndex, -1)
        JR.lset(f, :size, JR.call(JR.get(this, :list), :jm_size, []))
        JR.lset(f, :nextColorCompositeInterface, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :nextColorCompositeInterface, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
            if (JR.lget(f, :nextColorCompositeInterface) == JR.lget(f, :colorCompositeInterface)) do
                JR.lset(f, :layerIndex, JR.lget(f, :index))
                throw(:jbreak)
            end
        end)
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getInstance, [JR.call(JR.lget(f, :geographicMapCellPositionEvent), :jm_getGeographicMapCellPosition, [])]))
        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
        if (JR.lget(f, :layerIndex) == -1) do
            JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :colorCompositeInterface)])
            JR.lset(f, :basicColor, JR.call(JR.lget(f, :colorCompositeInterface), :jm_getBasicColorP, []))
            JR.call(JR.get(this, :basicColorList), :jm_add, [JR.lget(f, :basicColor)])
            JR.call(JR.get(this, :positionList), :jm_add, [JR.lget(f, :point)])
            JR.lset(f, :layerIndex, JR.int32(JR.call(JR.get(this, :basicColorList), :jm_size, []) - 1))
        else
            JR.call(JR.get(this, :positionList), :jm_set, [JR.lget(f, :layerIndex), JR.lget(f, :point)])
        end
    end)
  end


  def jm_paintDots(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :localPositionList, JR.get(this, :positionList))
        JR.lset(f, :localBasicColorList, JR.get(this, :basicColorList))
        JR.lset(f, :length, JR.call(JR.lget(f, :localPositionList), :jm_size, []))
        JR.lset(f, :point, nil)
        JR.lset(f, :basicColor, nil)
        JR.lset(f, :index, JR.lget(f, :length))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :point, JR.call(JR.lget(f, :localPositionList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :basicColor, JR.call(JR.lget(f, :localBasicColorList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(JR.lget(f, :basicColor), :jm_intValue, [])])
            JR.call(JR.get(this, :animationInterface), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
            JR.call(JR.get(this, :animationInterface), :jm_paintXY, [JR.lget(f, :graphics), JR.add(JR.call(JR.lget(f, :point), :jm_getX, []), JR.get(this, :x)), JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), JR.get(this, :y))])
        end)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :allBinaryTiledLayer), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(this, :jm_paintDots, [JR.lget(f, :graphics)])
    end)
  end
end


