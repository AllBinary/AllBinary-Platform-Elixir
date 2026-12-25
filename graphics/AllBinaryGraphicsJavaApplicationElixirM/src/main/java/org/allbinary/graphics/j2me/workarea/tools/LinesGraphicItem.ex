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

defmodule LinesGraphicItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GraphicItemInterface]
  def jstatic_method?(:jm_getStaticName, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_duplicatePoints), do: BasicArrayList
  def jparam_type(:jm_setFulcrumPoint), do: GPoint
  def jparam_type(:jm_toDom), do: CanvasDom
  def jparam_type(:jm_setPointsInterface), do: Points
  def jparam_type(:jm_setColor), do: J.Color
  def jparam_type(:jm_mouseEntered), do: J.MouseEvent
  def jparam_type(:jm_mouseExited), do: J.MouseEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(_), do: nil

def jstatic_RECT(), do: "rect"
  def jstatic_set_RECT(value), do: JR.static_put(__MODULE__, :RECT, value)
def jstatic_ARC(), do: "arc"
  def jstatic_set_ARC(value), do: JR.static_put(__MODULE__, :ARC, value)
def jstatic_STRING(), do: "string"
  def jstatic_set_STRING(value), do: JR.static_put(__MODULE__, :STRING, value)
def jstatic_CHAR(), do: "char"
  def jstatic_set_CHAR(value), do: JR.static_put(__MODULE__, :CHAR, value)
def jstatic_IMAGE(), do: "image"
  def jstatic_set_IMAGE(value), do: JR.static_put(__MODULE__, :IMAGE, value)
def jstatic_item(), do: JR.static_get(__MODULE__, :item, fn -> 0 end)
  def jstatic_set_item(value), do: JR.static_put(__MODULE__, :item, value)
def jstatic_NAME(), do: "Line Tool"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :treeNode, nil)
    JR.put(this, :pointTreeNodeVector, nil)
    JR.put(this, :currentMousePoint, nil)
    JR.put(this, :fulcrumPoint, nil)
    JR.put(this, :active, false)
    JR.put(this, :theta, 0.0)
    JR.put(this, :color, nil)
    JR.put(this, :points, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        
        
        
        
        JR.put(this, :active, false)
        JR.put(this, :theta, 0.0)
        JR.rput(this, :color, J.Color.jnew(JR.call(JR.get(BasicColorFactory.jm_getInstance(), :WHITE), :jm_intValue, [])))
        
    nil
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
        JR.rput(this, :points, Points.jnew())
        try do
            JR.call(this, :jm_init, [])
            JR.put(this, :active, true)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_linesNode) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_linesNode)
    this
  end

  def jinit(this, p_linesNode) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :points, Points.jnew())
        JR.call(this, :jm_init, [])
        JR.put(this, :active, false)
        l_lineNodes = JR.call(DomHelper.jm_getInstance(), :jm_getWithoutTextNodes, [JR.call(p_linesNode, :jm_getChildNodes, [])])
        l_numberOfLines = JR.call(l_lineNodes, :jm_size, [])
        (jloop_n79260 = fn jloop_n79260, l_index ->
          if (l_index < l_numberOfLines) do
            l_lineNode = JR.call(l_lineNodes, :jm_get, [l_index])
            l_pointNodes = JR.call(DomHelper.jm_getInstance(), :jm_getWithoutTextNodes, [JR.call(l_lineNode, :jm_getChildNodes, [])])
            l_pointOneNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [JR.get(PointsDomUtil.jm_getInstance(), :POINTONE), l_pointNodes])
            __MODULE__.jm_addPoint(this, JR.call(l_pointOneNode, :jm_getChildNodes, []))
            if (l_index == JR.int32(l_numberOfLines - 1)) do
                l_pointTwoNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [JR.get(PointsDomUtil.jm_getInstance(), :POINTTWO), l_pointNodes])
                __MODULE__.jm_addPoint(this, JR.call(l_pointTwoNode, :jm_getChildNodes, []))
            end
            jloop_n79260.(jloop_n79260, JR.int32(l_index + 1))
          end
        end
        jloop_n79260.(jloop_n79260, 0))
        if (l_numberOfLines == 0) do
            throw({:jexception, JR.exception("Exception", "Lines node does not contain a line")})
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :treeNode, DefaultMutableTreeNode.jnew(JR.str(JR.get(PointsDomUtil.jm_getInstance(), :LINES)) <> JR.str(LinesGraphicItem.jstatic_item())))
        JR.postinc(LinesGraphicItem, :item, 1, :int32)
        JR.call(JR.get(this, :points), :jm_init, [])
        JR.rput(this, :pointTreeNodeVector, BasicArrayListD.jnew())
        JR.rput(this, :fulcrumPoint, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, 0]))
    end)
  end


  def jm_translate(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Translating: " <> JR.str(JR.call(JR.get(this, :points), :jm_getPoints, []))])
        l_basicGraphicsPipeline = BasicGraphicsPipeline.jnew(JR.call(JR.get(this, :points), :jm_getPoints, []))
        JR.call(l_basicGraphicsPipeline, :jm_translate, [p_x, p_y])
        JR.rput(this, :points, Points.jnew())
        JR.call(JR.get(this, :points), :jm_addPoints, [JR.call(l_basicGraphicsPipeline, :jm_getMatrix, [])])
    end)
  end


  def jm_setRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :theta, p_theta)
        JR.jwhile(fn -> (JR.lget(f, :theta) > (2.0 * J.Math.jstatic_PI())) end, fn ->
            JR.lset(f, :theta, (JR.lget(f, :theta) - (2.0 * J.Math.jstatic_PI())))
        end)
        JR.jwhile(fn -> (JR.lget(f, :theta) < 0.0) end, fn ->
            JR.lset(f, :theta, (JR.lget(f, :theta) + (2.0 * J.Math.jstatic_PI())))
        end)
        JR.put(this, :theta, JR.lget(f, :theta))
    end)
  end


  def jm_addRotate(this, p_theta) when is_number(p_theta) do
    p_theta = p_theta * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setRotate, [(JR.get(this, :theta) + p_theta)])
    end)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setRotate, [:math.toRadians(p_angle)])
    end)
  end


  def jm_addAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setRotate, [(JR.get(this, :theta) + :math.toRadians(p_angle))])
    end)
  end


  def jm_getTreeNode(this) do
    _ = this
    JR.get(this, :treeNode)
  end


  def jm_getName(this) do
    _ = this
    LinesGraphicItem.jstatic_NAME()
  end


  def jm_getStaticName() do
    LinesGraphicItem.jstatic_NAME()
  end


  def jm_addPoint(this, p_pointNodes) do
    cond do
      JR.instance_of(p_pointNodes, NodeList) -> jm_addPoint__LNodeList_2(this, p_pointNodes)
      true -> jm_addPoint__LGPoint_2(this, p_pointNodes)
    end
  end

  # Java overload addPoint(GPoint point) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_addPoint__LNodeList_2(this, p_pointNodes) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(DomHelper.jm_getInstance(), :jm_getWithoutTextNodes, [p_pointNodes])
        l_xNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [JR.get(PositionStrings.jm_getInstance(), :X), l_list])
        l_xTextNode = JR.call(l_xNode, :jm_getFirstChild, [])
        l_xInteger = JR.call(l_xTextNode, :jm_getNodeValue, [])
        l_yNode = JR.call(DomHelper.jm_getInstance(), :jm_searchNodeList, [JR.get(PositionStrings.jm_getInstance(), :Y), l_list])
        l_yTextNode = JR.call(l_yNode, :jm_getFirstChild, [])
        l_yInteger = JR.call(l_yTextNode, :jm_getNodeValue, [])
        l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(l_xInteger, :jm_intValue, []), JR.call(l_yInteger, :jm_intValue, [])])
        __MODULE__.jm_addPoint(this, l_point)
    end)
  end

  def jm_addPoint__LGPoint_2(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :points), :jm_getPoints, []), :jm_add, [p_point])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_point, :jm_toString, []), this, "addPoint"])
        JR.call(JR.get(this, :pointTreeNodeVector), :jm_add, [DefaultMutableTreeNode.jnew(JR.call(p_point, :jm_toString, []))])
        JR.call(JR.get(this, :treeNode), :jm_add, [JR.call(JR.get(this, :pointTreeNodeVector), :jm_get, [JR.int32(JR.call(JR.get(this, :pointTreeNodeVector), :jm_size, []) - 1)])])
    end)
  end



  def jm_removePoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :point, nil)
        if (JR.call(JR.get(this, :points), :jm_getSize, []) > 0) do
            l_lastPoint = JR.int32(JR.call(JR.get(this, :points), :jm_getSize, []) - 1)
            JR.lset(f, :point, JR.call(JR.call(JR.get(this, :points), :jm_getPoints, []), :jm_removeAt, [l_lastPoint]))
            l_index = JR.int32(JR.call(JR.get(this, :pointTreeNodeVector), :jm_size, []) - 1)
            if (l_index > 0) do
                JR.call(JR.get(this, :treeNode), :jm_remove, [JR.call(JR.get(this, :pointTreeNodeVector), :jm_get, [l_index])])
                JR.call(JR.get(this, :pointTreeNodeVector), :jm_remove, [l_index])
            end
        end
        throw({:jreturn, JR.lget(f, :point)})
    end)
  end


  def jm_isActive(this) do
    _ = this
    JR.get(this, :active)
  end


  def jm_deactivate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :active, false)
    end)
  end


  def jm_activate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :active, true)
    end)
  end


  def jm_duplicatePoints(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n82593 = fn jloop_n82593, l_index ->
          if (l_index < l_size) do
            l_point = JR.call(p_list, :jm_get, [l_index])
            if (l_point != nil) do
                JR.call(JR.call(JR.get(this, :points), :jm_getPoints, []), :jm_add, [JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])])])
                JR.call(JR.get(this, :pointTreeNodeVector), :jm_add, [DefaultMutableTreeNode.jnew(JR.call(l_point, :jm_toString, []))])
                JR.call(JR.get(this, :treeNode), :jm_add, [JR.call(JR.get(this, :pointTreeNodeVector), :jm_get, [JR.int32(JR.call(JR.get(this, :pointTreeNodeVector), :jm_size, []) - 1)])])
            end
            jloop_n82593.(jloop_n82593, JR.int32(l_index + 1))
          end
        end
        jloop_n82593.(jloop_n82593, 0))
    end)
  end


  def jm_duplicate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_linesGraphicItem = LinesGraphicItem.jnew()
        JR.call(l_linesGraphicItem, :jm_duplicatePoints, [JR.call(JR.get(this, :points), :jm_getPoints, [])])
        JR.call(l_linesGraphicItem, :jm_deactivate, [])
        throw({:jreturn, l_linesGraphicItem})
    end)
  end


  def jm_getAngle(this) do
    _ = this
    :math.toDegrees(JR.get(this, :theta))
  end


  def jm_setFulcrumPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fulcrumPoint, p_point)
    end)
  end


  def jm_paint(this, p_g, p_canvasAngle, p_dimension, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_graphics = p_g
            JR.call(l_graphics, :jm_setColor, [JR.implicit(this, __MODULE__, :jm_getColor, [])])
            JR.call(l_graphics, :jm_setStroke, [BasicStroke.jnew(p_x)])
            if (JR.call(this, :jm_isActive, []) && (JR.get(this, :currentMousePoint) != nil)) do
                JR.call(JR.call(JR.get(this, :points), :jm_getPoints, []), :jm_add, [JR.get(this, :currentMousePoint)])
            end
            l_tempPointVector = JR.call(PointsUtil.jm_getInstance(), :jm_doTransforms, [JR.call(JR.get(this, :points), :jm_getPoints, []), p_canvasAngle, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(p_dimension, :jm_getWidth, []), JR.call(p_dimension, :jm_getHeight, [])])])
            if (JR.call(this, :jm_isActive, []) && (JR.get(this, :currentMousePoint) != nil)) do
                JR.rput(this, :currentMousePoint, JR.call(JR.call(JR.get(this, :points), :jm_getPoints, []), :jm_removeAt, [JR.int32(JR.call(JR.get(this, :points), :jm_getSize, []) - 1)]))
            end
            l_size = JR.call(l_tempPointVector, :jm_size, [])
            JR.lset(f, :firstPoint, nil)
            if (l_size > 0) do
                JR.lset(f, :firstPoint, JR.call(l_tempPointVector, :jm_get, [0]))
            end
            (jloop_n83989 = fn jloop_n83989, l_index ->
              if (l_index < l_size) do
                l_secondPoint = JR.call(l_tempPointVector, :jm_get, [l_index])
                JR.call(l_graphics, :jm_drawLine, [JR.int32((JR.int32(JR.call(JR.lget(f, :firstPoint), :jm_getX, []) * p_x)) - (div(p_x, 4))), JR.int32((JR.int32(JR.call(JR.lget(f, :firstPoint), :jm_getY, []) * p_y)) - (div(p_y, 4))), JR.int32((JR.int32(JR.call(l_secondPoint, :jm_getX, []) * p_x)) - (div(p_x, 4))), JR.int32((JR.int32(JR.call(l_secondPoint, :jm_getY, []) * p_y)) - (div(p_y, 4)))])
                JR.lset(f, :firstPoint, l_secondPoint)
                jloop_n83989.(jloop_n83989, JR.int32(l_index + 1))
              end
            end
            jloop_n83989.(jloop_n83989, 1))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseMoved", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toDom(this, p_canvasDom) do
    _ = this
    JR.call(PointsDomUtil.jm_getInstance(), :jm_toDom, [p_canvasDom, JR.call(JR.get(this, :points), :jm_getPoints, [])])
  end


  def jm_isValid(this) do
    _ = this
    JR.call(JR.get(this, :points), :jm_isValid, [])
  end


  def jm_getPointsInterface(this) do
    _ = this
    JR.get(this, :points)
  end


  def jm_setPointsInterface(this, p_points) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :points, p_points)
    end)
  end


  def jm_getColor(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_setColor(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :color, p_color)
    end)
  end


  def jm_mouseClicked(this, p_mouseEvent, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_mousePoint = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.get(JR.call(p_mouseEvent, :jm_getPoint, []), :x), JR.get(JR.call(p_mouseEvent, :jm_getPoint, []), :y)])
            if ((JR.bit_and(JR.call(p_mouseEvent, :jm_getModifiers, []), JR.get(p_mouseEvent, :BUTTON1_MASK))) == JR.get(p_mouseEvent, :BUTTON1_MASK)) do
                l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.idiv(JR.call(l_mousePoint, :jm_getX, []), p_x), JR.idiv(JR.call(l_mousePoint, :jm_getY, []), p_y)])
                JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Line Point Added: " <> JR.str(JR.call(l_point, :jm_toString, []))])
                __MODULE__.jm_addPoint(this, l_point)
            else
                if ((JR.bit_and(JR.call(p_mouseEvent, :jm_getModifiers, []), JR.get(p_mouseEvent, :BUTTON3_MASK))) == JR.get(p_mouseEvent, :BUTTON3_MASK)) do
                JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Line Point Removed"])
                JR.call(this, :jm_removePoint, [])
            end
            end
            JR.rput(this, :currentMousePoint, l_mousePoint)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseMoved", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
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
        nil
    end)
  end


  def jm_mouseReleased(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseDragged(this, p_mouseEvent, p_xPixelsPerCell, p_yPixelsPerCell) when is_integer(p_xPixelsPerCell) and is_integer(p_yPixelsPerCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_mouseMoved(this, p_mouseEvent, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_mousePoint = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.get(JR.call(p_mouseEvent, :jm_getPoint, []), :x), JR.get(JR.call(p_mouseEvent, :jm_getPoint, []), :y)])
            l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.idiv(JR.call(l_mousePoint, :jm_getX, []), p_x), JR.idiv(JR.call(l_mousePoint, :jm_getY, []), p_y)])
            JR.rput(this, :currentMousePoint, l_point)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseMoved", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keyCode = JR.call(p_keyEvent, :jm_getKeyCode, [])
            if (l_keyCode == JR.get(p_keyEvent, :VK_ESCAPE)) do
                JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Deactivated"])
                JR.call(this, :jm_deactivate, [])
            else
                if (l_keyCode == JR.get(p_keyEvent, :VK_UP)) do
                JR.call(this, :jm_translate, [0, -1])
            else
                if (l_keyCode == JR.get(p_keyEvent, :VK_DOWN)) do
                JR.call(this, :jm_translate, [0, 1])
            else
                if (l_keyCode == JR.get(p_keyEvent, :VK_LEFT)) do
                JR.call(this, :jm_translate, [-1, 0])
            else
                if (l_keyCode == JR.get(p_keyEvent, :VK_RIGHT)) do
                JR.call(this, :jm_translate, [1, 0])
            end
            end
            end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_keyReleased(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keyTyped(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


