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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule SelectionTool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GraphicItemInterface]
  def jstatic_method?(:jm_getStaticName, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setColor), do: J.Color
  def jparam_type(:jm_setPointsInterface), do: Points
  def jparam_type(:jm_setFulcrumPoint), do: GPoint
  def jparam_type(:jm_toDom), do: CanvasDom
  def jparam_type(:jm_addPoint), do: GPoint
  def jparam_type(:jm_mouseEntered), do: J.MouseEvent
  def jparam_type(:jm_mouseExited), do: J.MouseEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Selection Tool"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :canvasJPanel, nil)
    JR.put(this, :active, false)
    JR.put(this, :controlIdDown, false)
    JR.put(this, :rectColor, nil)
    JR.put(this, :startPoint, nil)
    JR.put(this, :endPoint, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        JR.put(this, :active, true)
        
        JR.rput(this, :rectColor, J.Color.jnew(JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])))
        JR.rput(this, :startPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.rput(this, :endPoint, JR.get(this, :startPoint))
    nil
  end


  def jnew(p_canvasJPanel) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_canvasJPanel)
    this
  end

  def jinit(this, p_canvasJPanel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :canvasJPanel, p_canvasJPanel)
    end)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getTreeNode(this) do
    _ = this
    nil
  end


  def jm_getPointsInterface(this) do
    _ = this
    nil
  end


  def jm_setPointsInterface(this, p_points) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isValid(this) do
    _ = this
    true
  end


  def jm_isActive(this) do
    _ = this
    JR.get(this, :active)
  end


  def jm_deactivate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_activate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setFulcrumPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_translate(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getAngle(this) do
    _ = this
    0.0
  end


  def jm_makeSelection(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xRect = JR.call(this, :jm_getXRect, [])
        l_xRect2 = JR.add(JR.jabs(JR.int32(JR.call(JR.get(this, :endPoint), :jm_getX, []) - JR.call(JR.get(this, :startPoint), :jm_getX, []))), l_xRect)
        l_yRect = JR.call(this, :jm_getYRect, [])
        l_yRect2 = JR.add(JR.jabs(JR.int32(JR.call(JR.get(this, :endPoint), :jm_getY, []) - JR.call(JR.get(this, :startPoint), :jm_getY, []))), l_yRect)
        l_hashMap = JR.call(JR.get(this, :canvasJPanel), :jm_getGraphicItemHashMap, [])
        l_graphicItemArray = JR.call(JR.call(l_hashMap, :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n78611 = fn jloop_n78611, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(l_hashMap, :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            if (JR.call(l_item, :jm_getName, []) == LinesGraphicItem.jm_getStaticName()) do
                if RectangleCollisionPointUtil.jm_allPointsInsideCell(l_xRect, l_yRect, l_xRect2, l_yRect2, JR.call(JR.call(l_item, :jm_getPointsInterface, []), :jm_getPoints, []), JR.call(JR.get(this, :canvasJPanel), :jm_getXPixelsPerWorkAreaPixel, []), JR.call(JR.get(this, :canvasJPanel), :jm_getYPixelsPerWorkAreaPixel, [])) do
                    JR.call(l_item, :jm_setColor, [J.Color.jstatic_YELLOW()])
                    JR.call(l_item, :jm_activate, [])
                else
                    if !JR.get(this, :controlIdDown) do
                    JR.call(l_item, :jm_setColor, [J.Color.jstatic_WHITE()])
                    JR.call(l_item, :jm_deactivate, [])
                end
                end
            end
            jloop_n78611.(jloop_n78611, JR.int32(l_index + 1))
          end
        end
        jloop_n78611.(jloop_n78611, 0))
    end)
  end


  def jm_getXRect(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_xDiff = JR.int32(JR.call(JR.get(this, :endPoint), :jm_getX, []) - JR.call(JR.get(this, :startPoint), :jm_getX, []))
        JR.lset(f, :xRect, JR.call(JR.get(this, :startPoint), :jm_getX, []))
        if (l_xDiff < 0) do
            JR.lset(f, :xRect, JR.call(JR.get(this, :endPoint), :jm_getX, []))
        end
        throw({:jreturn, JR.lget(f, :xRect)})
    end)
  end


  def jm_getYRect(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_yDiff = JR.int32(JR.call(JR.get(this, :endPoint), :jm_getY, []) - JR.call(JR.get(this, :startPoint), :jm_getY, []))
        JR.lset(f, :yRect, JR.call(JR.get(this, :startPoint), :jm_getY, []))
        if (l_yDiff < 0) do
            JR.lset(f, :yRect, JR.call(JR.get(this, :endPoint), :jm_getY, []))
        end
        throw({:jreturn, JR.lget(f, :yRect)})
    end)
  end


  def jm_paint(this, p_g, p_canvasAngle, p_dimension, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_g, :jm_setColor, [JR.get(this, :rectColor)])
        l_xRect = JR.call(this, :jm_getXRect, [])
        l_width = JR.jabs(JR.int32(JR.call(JR.get(this, :endPoint), :jm_getX, []) - JR.call(JR.get(this, :startPoint), :jm_getX, [])))
        l_yRect = JR.call(this, :jm_getYRect, [])
        l_height = JR.jabs(JR.int32(JR.call(JR.get(this, :endPoint), :jm_getY, []) - JR.call(JR.get(this, :startPoint), :jm_getY, [])))
        JR.call(p_g, :jm_drawRect, [l_xRect, l_yRect, l_width, l_height])
    end)
  end


  def jm_toDom(this, p_canvasDom) do
    _ = this
    nil
  end


  def jm_removePoint(this) do
    _ = this
    nil
  end


  def jm_addPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getName(this) do
    _ = this
    SelectionTool.jstatic_NAME()
  end


  def jm_getStaticName() do
    SelectionTool.jstatic_NAME()
  end


  def jm_mouseClicked(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseMoved(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseEntered(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseExited(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mousePressed(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(MouseStrings.jm_getInstance(), :MOUSE_PRESSED)])
        JR.rput(this, :startPoint, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(p_mouseEvent, :jm_getX, []), JR.call(p_mouseEvent, :jm_getY, [])]))
        JR.rput(this, :endPoint, JR.get(this, :startPoint))
    end)
  end


  def jm_mouseReleased(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(MouseStrings.jm_getInstance(), :MOUSE_RELEASED)])
        JR.rput(this, :endPoint, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(p_mouseEvent, :jm_getX, []), JR.call(p_mouseEvent, :jm_getY, [])]))
        JR.put(this, :active, false)
        __MODULE__.jm_makeSelection(this)
    end)
  end


  def jm_mouseDragged(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :endPoint, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(p_mouseEvent, :jm_getX, []), JR.call(p_mouseEvent, :jm_getY, [])]))
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_keyEvent, :jm_getKeyCode, []) == JR.get(p_keyEvent, :VK_CONTROL)) do
            JR.put(this, :controlIdDown, true)
        end
    end)
  end


  def jm_keyReleased(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_keyEvent, :jm_getKeyCode, []) == JR.get(p_keyEvent, :VK_CONTROL)) do
            JR.put(this, :controlIdDown, false)
        end
    end)
  end


  def jm_keyTyped(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_duplicate(this) do
    _ = this
    nil
  end
end


