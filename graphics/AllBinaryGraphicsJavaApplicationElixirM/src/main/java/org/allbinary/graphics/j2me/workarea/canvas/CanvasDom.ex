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
# package org.allbinary.graphics.j2me.workarea.canvas

defmodule CanvasDom do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDimension), do: IntegerDimension
  def jparam_type(_), do: nil

def jstatic_FRAME(), do: "frame"
  def jstatic_set_FRAME(value), do: JR.static_put(__MODULE__, :FRAME, value)
def jstatic_ROTATE(), do: "rotate"
  def jstatic_set_ROTATE(value), do: JR.static_put(__MODULE__, :ROTATE, value)
def jstatic_SIZE(), do: "size"
  def jstatic_set_SIZE(value), do: JR.static_put(__MODULE__, :SIZE, value)
def jstatic_X(), do: "X"
  def jstatic_set_X(value), do: JR.static_put(__MODULE__, :X, value)
def jstatic_Y(), do: "Y"
  def jstatic_set_Y(value), do: JR.static_put(__MODULE__, :Y, value)
def jstatic_ZOOM(), do: "zoom"
  def jstatic_set_ZOOM(value), do: JR.static_put(__MODULE__, :ZOOM, value)
def jstatic_GRID(), do: "grid"
  def jstatic_set_GRID(value), do: JR.static_put(__MODULE__, :GRID, value)
def jstatic_ENABLED(), do: "enabled"
  def jstatic_set_ENABLED(value), do: JR.static_put(__MODULE__, :ENABLED, value)
def jstatic_POSSIBLE(), do: "possible"
  def jstatic_set_POSSIBLE(value), do: JR.static_put(__MODULE__, :POSSIBLE, value)
def jstatic_GRAPHICITEMS(), do: "graphicItems"
  def jstatic_set_GRAPHICITEMS(value), do: JR.static_put(__MODULE__, :GRAPHICITEMS, value)
def jstatic_REAL_SIZE(), do: "realSize"
  def jstatic_set_REAL_SIZE(value), do: JR.static_put(__MODULE__, :REAL_SIZE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :graphicsStrings, nil)
    JR.put(this, :graphicItemHashMap, nil)
    JR.put(this, :angle, 0.0)
    JR.put(this, :dimension, nil)
    JR.put(this, :grid, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :graphicsStrings, GraphicsStrings.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_canvasNode) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_canvasNode)
    this
  end

  def jinit(this, p_canvasNode) do
    cond do
      JR.instance_of(p_canvasNode, Node) -> jctor_N74056(this, p_canvasNode)
      true -> jctor_N76435(this, p_canvasNode)
    end
  end
  def jctors_1(), do: [{:jctor_N74056, [Node]}, {:jctor_N76435, [CanvasJPanel]}]


  def jctor_N74056(this, p_canvasNode) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :grid, Grid.jnew())
        JR.rput(JR.get(this, :grid), :grid, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, 0]))
        JR.rput(this, :dimension, IntegerDimension.jnew(0, 0))
        l_name = JR.call(p_canvasNode, :jm_getNodeName, [])
        if (JR.call(l_name, :jm_compareTo, [CanvasDom.jstatic_FRAME()]) == 0) do
            JR.rput(this, :graphicItemHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            l_angleNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_ROTATE(), JR.call(p_canvasNode, :jm_getChildNodes, [])])
            l_angleTextNode = JR.call(l_angleNode, :jm_getFirstChild, [])
            l_angle = JR.call(JR.call(l_angleTextNode, :jm_getNodeValue, []), :jm_doubleValue, [])
            JR.call(this, :jm_setAngle, [l_angle])
            l_sizeNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_SIZE(), JR.call(p_canvasNode, :jm_getChildNodes, [])])
            l_xNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_X(), JR.call(l_sizeNode, :jm_getChildNodes, [])])
            l_xTextNode = JR.call(l_xNode, :jm_getFirstChild, [])
            l_x = JR.call(JR.call(l_xTextNode, :jm_getNodeValue, []), :jm_intValue, [])
            l_yNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_Y(), JR.call(l_sizeNode, :jm_getChildNodes, [])])
            l_yTextNode = JR.call(l_yNode, :jm_getFirstChild, [])
            l_y = JR.call(JR.call(l_yTextNode, :jm_getNodeValue, []), :jm_intValue, [])
            JR.call(this, :jm_setWorkArea, [l_x, l_y])
            l_zoomNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_ZOOM(), JR.call(p_canvasNode, :jm_getChildNodes, [])])
            l_zoomTextNode = JR.call(l_zoomNode, :jm_getFirstChild, [])
            JR.call(JR.get(this, :grid), :jm_setZoom, [JR.call(JR.call(l_zoomTextNode, :jm_getNodeValue, []), :jm_intValue, [])])
            l_gridNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_GRID(), JR.call(p_canvasNode, :jm_getChildNodes, [])])
            l_gridSizeNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_SIZE(), JR.call(l_gridNode, :jm_getChildNodes, [])])
            l_gridXNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_X(), JR.call(l_gridSizeNode, :jm_getChildNodes, [])])
            l_gridXTextNode = JR.call(l_gridXNode, :jm_getFirstChild, [])
            l_gridX = JR.call(JR.call(l_gridXTextNode, :jm_getNodeValue, []), :jm_intValue, [])
            l_gridYNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_Y(), JR.call(l_gridSizeNode, :jm_getChildNodes, [])])
            l_gridYTextNode = JR.call(l_gridYNode, :jm_getFirstChild, [])
            l_gridY = JR.call(JR.call(l_gridYTextNode, :jm_getNodeValue, []), :jm_intValue, [])
            JR.call(this, :jm_setGrid, [l_gridX, l_gridY])
            l_enableNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_ENABLED(), JR.call(l_gridNode, :jm_getChildNodes, [])])
            l_enableTextNode = JR.call(l_enableNode, :jm_getFirstChild, [])
            JR.call(JR.get(this, :grid), :jm_showGrid, [JR.call(JR.call(l_enableTextNode, :jm_getNodeValue, []), :jm_booleanValue, [])])
            l_possibleNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [CanvasDom.jstatic_POSSIBLE(), JR.call(l_gridNode, :jm_getChildNodes, [])])
            l_possibleTextNode = JR.call(l_possibleNode, :jm_getFirstChild, [])
            JR.put(JR.get(this, :grid), :isGridPossible, JR.call(JR.call(l_possibleTextNode, :jm_getNodeValue, []), :jm_booleanValue, []))
            l_graphicItemNodeList = JR.call(DomHelper.jm_getInstance(), :jm_getChildrenWithoutTextNodes, [CanvasDom.jstatic_GRAPHICITEMS(), JR.call(p_canvasNode, :jm_getChildNodes, [])])
            if (l_graphicItemNodeList != nil) do
                JR.rput(this, :graphicItemHashMap, JR.call(GraphicItemFactory.jm_getInstance(), :jm_getInstance, [l_graphicItemNodeList]))
            end
        else
            throw({:jexception, JR.exception("Exception", "Frame Element Not Found but Found: " <> JR.str(l_name))})
        end
    end)
  end

  def jctor_N76435(this, p_canvasJPanel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :angle, JR.call(p_canvasJPanel, :jm_getAngle, []))
        JR.rput(this, :graphicItemHashMap, JR.call(p_canvasJPanel, :jm_getGraphicItemHashMap, []))
        JR.rput(this, :dimension, JR.call(p_canvasJPanel, :jm_getCanvasDimension, []))
        JR.rput(this, :grid, Grid.jnew(JR.call(p_canvasJPanel, :jm_getGrid, [])))
        JR.put(this, :angle, JR.call(p_canvasJPanel, :jm_getAngle, []))
    end)
  end



  def jm_getAngle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_getGraphicItemHashMap(this) do
    _ = this
    JR.get(this, :graphicItemHashMap)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angle, p_angle)
    end)
  end


  def jm_setWorkArea(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setDimension, [IntegerDimension.jnew(p_x, p_y)])
    end)
  end


  def jm_setGrid(this, p_gridX, p_gridY) when is_integer(p_gridX) and is_integer(p_gridY) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(JR.get(this, :grid), :grid, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [p_gridX, p_gridY]))
    end)
  end


  def jm_getPointNode(this, p_point, p_pointName) when (is_binary(p_pointName) or is_nil(p_pointName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = WorkAreaJPanel.jm_getDocument()
        l_pointNode = JR.call(l_document, :jm_createElement, [p_pointName])
        l_xNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_X()])
        l_xTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(p_point, :jm_getX, []))])
        JR.call(l_xNode, :jm_appendChild, [l_xTextNode])
        l_yNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_Y()])
        l_yTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(p_point, :jm_getY, []))])
        JR.call(l_yNode, :jm_appendChild, [l_yTextNode])
        JR.call(l_pointNode, :jm_appendChild, [l_xNode])
        JR.call(l_pointNode, :jm_appendChild, [l_yNode])
        throw({:jreturn, l_pointNode})
    end)
  end


  def jm_toDom(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = WorkAreaJPanel.jm_getDocument()
        l_frameNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_FRAME()])
        l_angleNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_ROTATE()])
        l_angleTextNode = JR.call(l_document, :jm_createTextNode, [JR.call(JR.call(this, :jm_getAngle, []), :jm_toString, [])])
        JR.call(l_angleNode, :jm_appendChild, [l_angleTextNode])
        l_sizeNode = __MODULE__.jm_getPointNode(this, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(JR.call(this, :jm_getDimension, []), :jm_getWidth, []), JR.call(JR.call(this, :jm_getDimension, []), :jm_getHeight, [])]), CanvasDom.jstatic_SIZE())
        l_zoomNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_ZOOM()])
        l_zoomTextNode = JR.call(l_document, :jm_createTextNode, [JR.call(JR.call(JR.call(this, :jm_getGrid, []), :jm_getZoom, []), :jm_toString, [])])
        JR.call(l_zoomNode, :jm_appendChild, [l_zoomTextNode])
        l_gridNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_GRID()])
        l_gridSizeNode = __MODULE__.jm_getPointNode(this, JR.get(JR.call(this, :jm_getGrid, []), :grid), CanvasDom.jstatic_SIZE())
        JR.call(l_gridNode, :jm_appendChild, [l_gridSizeNode])
        l_enableNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_ENABLED()])
        l_enableTextNode = JR.call(l_document, :jm_createTextNode, [JR.call(JR.call(JR.call(this, :jm_getGrid, []), :jm_isGridOn, []), :jm_toString, [])])
        JR.call(l_enableNode, :jm_appendChild, [l_enableTextNode])
        JR.call(l_gridNode, :jm_appendChild, [l_enableNode])
        l_possibleNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_POSSIBLE()])
        l_possibleTextNode = JR.call(l_document, :jm_createTextNode, [JR.call(JR.call(JR.call(this, :jm_getGrid, []), :jm_isGridPossible, []), :jm_toString, [])])
        JR.call(l_possibleNode, :jm_appendChild, [l_possibleTextNode])
        JR.call(l_gridNode, :jm_appendChild, [l_possibleNode])
        l_realSizeNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_REAL_SIZE()])
        l_vectorCenterGenerator = VectorCenterGenerator.jnew()
        JR.call(l_vectorCenterGenerator, :jm_calculate, [JR.call(this, :jm_getGraphicItemHashMap, [])])
        l_widthNode = JR.call(l_document, :jm_createElement, [JR.get(JR.get(this, :graphicsStrings), :WIDTH)])
        l_widthTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(l_vectorCenterGenerator, :jm_getWidth, []))])
        JR.call(l_widthNode, :jm_appendChild, [l_widthTextNode])
        JR.call(l_realSizeNode, :jm_appendChild, [l_widthNode])
        l_heightNode = JR.call(l_document, :jm_createElement, [JR.get(JR.get(this, :graphicsStrings), :HEIGHT)])
        l_heightTextNode = JR.call(l_document, :jm_createTextNode, [JR.str(JR.call(l_vectorCenterGenerator, :jm_getHeight, []))])
        JR.call(l_heightNode, :jm_appendChild, [l_heightTextNode])
        JR.call(l_realSizeNode, :jm_appendChild, [l_heightNode])
        JR.call(l_frameNode, :jm_appendChild, [l_angleNode])
        JR.call(l_frameNode, :jm_appendChild, [l_sizeNode])
        JR.call(l_frameNode, :jm_appendChild, [l_zoomNode])
        JR.call(l_frameNode, :jm_appendChild, [l_gridNode])
        JR.call(l_frameNode, :jm_appendChild, [l_realSizeNode])
        l_graphicItemNode = JR.call(l_document, :jm_createElement, [CanvasDom.jstatic_GRAPHICITEMS()])
        l_graphicItemArray = JR.call(JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n79957 = fn jloop_n79957, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(JR.get(this, :graphicItemHashMap), :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            if (JR.call(l_item, :jm_getName, []) == LinesGraphicItem.jm_getStaticName()) do
                if JR.call(l_item, :jm_isValid, []) do
                    JR.call(l_graphicItemNode, :jm_appendChild, [JR.call(l_item, :jm_toDom, [this])])
                end
            end
            jloop_n79957.(jloop_n79957, JR.int32(l_index + 1))
          end
        end
        jloop_n79957.(jloop_n79957, 0))
        JR.call(l_frameNode, :jm_appendChild, [l_graphicItemNode])
        throw({:jreturn, l_frameNode})
    end)
  end


  def jm_getDimension(this) do
    _ = this
    JR.get(this, :dimension)
  end


  def jm_setDimension(this, p_dimension) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :dimension, p_dimension)
    end)
  end


  def jm_getGrid(this) do
    _ = this
    JR.get(this, :grid)
  end
end


