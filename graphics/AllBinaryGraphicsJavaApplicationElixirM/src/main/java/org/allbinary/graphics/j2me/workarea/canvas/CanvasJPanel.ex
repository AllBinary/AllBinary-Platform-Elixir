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

defmodule CanvasJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [J.MouseListener, MouseMotionListener, J.KeyListener, MyGraphicItemEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGrid), do: GPoint
  def jparam_type(:jm_duplicateGraphicItem), do: GraphicItemInterface
  def jparam_type(:jm_duplicateGraphicItemHashMap), do: J.HashMap
  def jparam_type(:jm_drawItems), do: J.Graphics
  def jparam_type(:jm_drawGrid), do: J.Graphics
  def jparam_type(:jm_paint), do: J.Graphics
  def jparam_type(:jm_mouseClicked), do: J.MouseEvent
  def jparam_type(:jm_mouseEntered), do: J.MouseEvent
  def jparam_type(:jm_mouseExited), do: J.MouseEvent
  def jparam_type(:jm_mousePressed), do: J.MouseEvent
  def jparam_type(:jm_mouseReleased), do: J.MouseEvent
  def jparam_type(:jm_mouseDragged), do: J.MouseEvent
  def jparam_type(:jm_mouseMoved), do: J.MouseEvent
  def jparam_type(:jm_logMouseEvent), do: J.MouseEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(:jm_delete), do: MyGraphicItemEvent
  def jparam_type(:jm_deselect), do: MyGraphicItemEvent
  def jparam_type(:jm_highlight), do: MyGraphicItemEvent
  def jparam_type(:jm_duplicate), do: MyGraphicItemEvent
  def jparam_type(:jm_rotate), do: MyGraphicItemEvent
  def jparam_type(:jm_setCanvasDimension), do: IntegerDimension
  def jparam_type(_), do: nil

def jstatic_frame(), do: JR.static_get(__MODULE__, :frame, fn -> 0 end)
  def jstatic_set_frame(value), do: JR.static_put(__MODULE__, :frame, value)
def jstatic_gridColor(), do: JR.static_get(__MODULE__, :gridColor, fn -> nil end)
  def jstatic_set_gridColor(value), do: JR.static_put(__MODULE__, :gridColor, value)
def jstatic_backgroundColor(), do: JR.static_get(__MODULE__, :backgroundColor, fn -> nil end)
  def jstatic_set_backgroundColor(value), do: JR.static_put(__MODULE__, :backgroundColor, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :gridColor, fn -> jstatic_set_gridColor(J.Color.jnew(JR.call(JR.get(BasicColorFactory.jm_getInstance(), :WHITE), :jm_intValue, []))) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :backgroundColor, fn -> jstatic_set_backgroundColor(J.Color.jnew(JR.call(JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR), :jm_intValue, []))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :guiLog, nil)
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :selectedTool, nil)
    JR.put(this, :graphicItemHashMap, nil)
    JR.put(this, :canvasDimension, nil)
    JR.put(this, :angle, 0.0)
    JR.put(this, :canvasTreeNode, nil)
    JR.put(this, :frameLabel, nil)
    JR.put(this, :workAreaJTreeJPanel, nil)
    JR.put(this, :grid, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :guiLog, GuiLog.jm_getInstance())
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        JR.rput(this, :selectedTool, nil)
        
        
        JR.put(this, :angle, 0.0)
        
        
        
        
    nil
  end


  def jnew(p_workAreaJTreeJPanel, p_dimension, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_workAreaJTreeJPanel, p_dimension, p_x, p_y)
    this
  end

  def jinit(this, p_workAreaJTreeJPanel, p_dimension, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.rput(this, :grid, Grid.jnew())
        try do
            JR.rput(this, :workAreaJTreeJPanel, p_workAreaJTreeJPanel)
            __MODULE__.jm_initComponents(this)
            __MODULE__.jm_initMyComponents(this)
            JR.call(this, :jm_setSize, [p_dimension])
            JR.call(this, :jm_setCanvasSize, [p_x, p_y])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_GRAPHICSCREATION()) do
                JR.call(JR.get(this, :guiLog), :jm_put, ["Constructor Error", this, "contructor", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_workAreaJTreeJPanel, p_dimension, p_canvasDom) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_workAreaJTreeJPanel, p_dimension, p_canvasDom)
    this
  end

  def jinit(this, p_workAreaJTreeJPanel, p_dimension, p_canvasDom) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.rput(this, :grid, Grid.jnew(JR.call(p_canvasDom, :jm_getGrid, [])))
        try do
            JR.rput(this, :workAreaJTreeJPanel, p_workAreaJTreeJPanel)
            __MODULE__.jm_initComponents(this)
            __MODULE__.jm_initMyComponents(this)
            JR.call(this, :jm_setSize, [p_dimension])
            JR.call(this, :jm_setCanvasSize, [JR.call(JR.call(p_canvasDom, :jm_getDimension, []), :jm_getWidth, []), JR.call(JR.call(p_canvasDom, :jm_getDimension, []), :jm_getHeight, [])])
            JR.rput(this, :graphicItemHashMap, JR.call(p_canvasDom, :jm_getGraphicItemHashMap, []))
            l_graphicItemArray = JR.call(JR.call(JR.get(this, :graphicItemHashMap), :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_graphicItemArray)
            (jloop_n81754 = fn jloop_n81754, l_index ->
              if (l_index < l_size) do
                l_graphicItemTreeNode = JR.aget(l_graphicItemArray, l_index)
                JR.call(JR.get(this, :canvasTreeNode), :jm_add, [l_graphicItemTreeNode])
                jloop_n81754.(jloop_n81754, JR.int32(l_index + 1))
              end
            end
            jloop_n81754.(jloop_n81754, 0))
            JR.call(this, :jm_repaint, [])
            JR.call(this, :jm_setAngle, [JR.call(p_canvasDom, :jm_getAngle, [])])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_GRAPHICSCREATION()) do
                JR.call(JR.get(this, :guiLog), :jm_put, ["Constructor Error", this, "contructor", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initMyComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :frameLabel, CanvasTreeLabel.jnew("FrameLabel" <> JR.str(JR.call(CanvasJPanel.jstatic_frame(), :jm_toString, []))))
        JR.rput(this, :canvasTreeNode, DefaultMutableTreeNode.jnew(JR.get(this, :frameLabel)))
        JR.postinc(CanvasJPanel, :frame, 1, :int32)
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_add, [JR.call(this, :jm_getTreeNode, [])])
        JR.rput(this, :graphicItemHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.rput(JR.get(this, :grid), :grid, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, 0]))
        JR.call(this, :jm_setCanvasDimension, [IntegerDimension.jnew(0, 0)])
        JR.rput(this, :selectedTool, nil)
        JR.call(this, :jm_addKeyListener, [this])
        JR.call(this, :jm_addMouseListener, [this])
        JR.call(this, :jm_addMouseMotionListener, [this])
        MyGraphicItemEventService.jm_addListener(this)
    end)
  end


  def jm_getTreeNode(this) do
    _ = this
    JR.get(this, :canvasTreeNode)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(1, 1)])
    end)
  end


  def jm_setCanvasSize(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :grid), :isGridPossible, true)
        if (p_x <= 0) do
            JR.put(JR.get(this, :grid), :isGridPossible, false)
            throw({:jexception, GraphicsException.jnew("X Size Error: " <> JR.str(p_x), this, "setWorkAreaSize")})
        end
        if (p_y <= 0) do
            JR.put(JR.get(this, :grid), :isGridPossible, false)
            throw({:jexception, GraphicsException.jnew("Y Size Error: " <> JR.str(p_y), this, "setWorkAreaSize")})
        end
        if (p_x > JR.call(this, :jm_getWidth, [])) do
            JR.put(JR.get(this, :grid), :isGridPossible, false)
        end
        if (p_y > JR.call(this, :jm_getHeight, [])) do
            JR.put(JR.get(this, :grid), :isGridPossible, false)
        end
        JR.call(this, :jm_setCanvasDimension, [IntegerDimension.jnew(p_x, p_y)])
        JR.put(JR.get(this, :grid), :isChanged, true)
    end)
  end

  def jm_setCanvasSize(this, a1, a2), do: JR.scall(JPanel, :jm_setCanvasSize, [this, a1, a2])


  def jm_setGrid(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setGrid, [JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, [])])
    end)
  end


  def jm_setGrid(this, p_xSize, p_ySize) when is_integer(p_xSize) and is_integer(p_ySize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if ((p_xSize >= div(JR.call(JR.implicit(this, __MODULE__, :jm_getCanvasDimension, []), :jm_getWidth, []), 2)) || (p_xSize < 1)) do
                throw({:jexception, GraphicsException.jnew("X Size Error: " <> JR.str(p_xSize) <> " WorkArea X: " <> JR.str(JR.call(JR.implicit(this, __MODULE__, :jm_getCanvasDimension, []), :jm_getWidth, [])), this, "setGrid")})
            end
            if ((p_ySize >= div(JR.call(JR.implicit(this, __MODULE__, :jm_getCanvasDimension, []), :jm_getHeight, []), 2)) || (p_ySize < 1)) do
                throw({:jexception, GraphicsException.jnew("Y Size Error" <> JR.str(p_ySize) <> " WorkArea Y: " <> JR.str(JR.call(JR.implicit(this, __MODULE__, :jm_getCanvasDimension, []), :jm_getHeight, [])), this, "setGrid")})
            end
            JR.rput(JR.get(this, :grid), :grid, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [p_xSize, p_ySize]))
            JR.put(JR.get(this, :grid), :isChanged, true)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setGrid(this, a1, a2), do: JR.scall(JPanel, :jm_setGrid, [this, a1, a2])


  def jm_setDefaultGrid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xPixelsPerWorkAreaPixel = JR.divide(JR.call(this, :jm_getWidth, []), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getWidth, []))
        l_yPixelsPerWorkAreaPixel = JR.divide(JR.call(this, :jm_getHeight, []), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getHeight, []))
        JR.call(this, :jm_setGrid, [1, 1])
        JR.put(JR.get(this, :grid), :isChanged, true)
    end)
  end


  def jm_getAngle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angle, p_angle)
    end)
  end

  def jm_setAngle(this, a1), do: JR.scall(JPanel, :jm_setAngle, [this, a1])


  def jm_addAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setAngle, [(JR.get(this, :angle) + p_angle)])
    end)
  end

  def jm_addAngle(this, a1), do: JR.scall(JPanel, :jm_addAngle, [this, a1])


  def jm_explodeAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newPoints = BasicArrayListD.jnew()
        l_graphicItemArray = JR.call(JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n84511 = fn jloop_n84511, l_index ->
          if (l_index < l_size) do
            l_graphicItemNode = JR.aget(l_graphicItemArray, l_index)
            l_graphicItem = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [l_graphicItemNode])
            if (JR.call(l_graphicItem, :jm_getName, []) == LinesGraphicItem.jm_getStaticName()) do
                JR.jwhile(fn -> (JR.call(JR.call(l_graphicItem, :jm_getPointsInterface, []), :jm_getSize, []) > 2) end, fn ->
                    JR.lset(f, :newGraphicItem, JR.call(JR.call(GraphicItemFactory.jm_getInstance(), :jm_getInstance, [JR.call(l_graphicItem, :jm_getName, [])]), :jm_getInstance, [this]))
                    l_pointOne = GPoint.jm_getInstance(JR.call(l_graphicItem, :jm_removePoint, []))
                    l_pointTwo = GPoint.jm_getInstance(JR.call(l_graphicItem, :jm_removePoint, []))
                    if ((l_pointOne != nil) && (l_pointTwo != nil)) do
                        JR.call(JR.lget(f, :newGraphicItem), :jm_addPoint, [l_pointOne])
                        JR.call(JR.lget(f, :newGraphicItem), :jm_addPoint, [l_pointTwo])
                    end
                    JR.call(l_newPoints, :jm_add, [JR.lget(f, :newGraphicItem)])
                end)
            end
            jloop_n84511.(jloop_n84511, JR.int32(l_index + 1))
          end
        end
        jloop_n84511.(jloop_n84511, 0))
        l_size2 = JR.call(l_newPoints, :jm_size, [])
        (jloop_n85204 = fn jloop_n85204, l_index ->
          if (l_index < l_size2) do
            JR.lset(f, :newGraphicItem, JR.call(l_newPoints, :jm_get, [l_index]))
            JR.call(JR.get(this, :canvasTreeNode), :jm_add, [JR.call(JR.lget(f, :newGraphicItem), :jm_getTreeNode, [])])
            JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_put, [JR.call(JR.lget(f, :newGraphicItem), :jm_getTreeNode, []), JR.lget(f, :newGraphicItem)])
            jloop_n85204.(jloop_n85204, JR.int32(l_index + 1))
          end
        end
        jloop_n85204.(jloop_n85204, 0))
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
    end)
  end


  def jm_explode(this, p_howMuch, p_explosionType) when is_integer(p_howMuch) and is_integer(p_explosionType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicItemArray = JR.call(JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n85650 = fn jloop_n85650, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            l_basicArrayList = JR.call(VectorExplosionGenerator.jm_getInstance(), :jm_createList, [JR.call(JR.call(l_item, :jm_getPointsInterface, []), :jm_getPoints, []), p_howMuch, JR.get(VectorExplosionGenerator.jm_getInstance(), :RANDOM)])
            l_newPoints = Points.jnew()
            JR.call(l_newPoints, :jm_addPoints, [l_basicArrayList])
            JR.call(l_item, :jm_setPointsInterface, [l_newPoints])
            l_angleDelta = JR.call(RandomRotationFactory.jm_getInstance(), :jm_getNextRandomAngle, [p_howMuch])
            JR.call(l_item, :jm_setAngle, [l_angleDelta])
            jloop_n85650.(jloop_n85650, JR.int32(l_index + 1))
          end
        end
        jloop_n85650.(jloop_n85650, 0))
        JR.call(this, :jm_repaint, [])
    end)
  end

  def jm_explode(this, a1, a2), do: JR.scall(JPanel, :jm_explode, [this, a1, a2])


  def jm_mirror(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getWidth, [])
        l_graphicItemArray = JR.call(JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n86347 = fn jloop_n86347, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            l_basicArrayList = JR.call(VectorMirrorGenerator.jm_getInstance(), :jm_getInstance, [JR.call(JR.call(l_item, :jm_getPointsInterface, []), :jm_getPoints, []), l_width])
            l_newPoints = Points.jnew()
            JR.call(l_newPoints, :jm_addPoints, [l_basicArrayList])
            JR.call(l_item, :jm_setPointsInterface, [l_newPoints])
            jloop_n86347.(jloop_n86347, JR.int32(l_index + 1))
          end
        end
        jloop_n86347.(jloop_n86347, 0))
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_center(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(VectorCenterGenerator.jnew(), :jm_transform, [JR.call(this, :jm_getGraphicItemHashMap, [])])
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_setNewTool(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Tool Selected"])
            JR.rput(this, :selectedTool, JR.call(JR.call(ToolFactory.jm_getInstance(), :jm_getSelectedToolFactory, []), :jm_getInstance, [this]))
            l_newNode = JR.call(JR.get(this, :selectedTool), :jm_getTreeNode, [])
            JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_put, [l_newNode, JR.get(this, :selectedTool)])
            JR.call(JR.get(this, :canvasTreeNode), :jm_add, [l_newNode])
            if (JR.call(this, :jm_getSelectedTool, []) == nil) do
                throw({:jexception, GraphicsException.jnew("No Tool Selected", this, "setSelectedTool")})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_duplicateGraphicItem(this, p_graphicItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicItemClone = JR.call(p_graphicItem, :jm_duplicate, [])
        JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_put, [JR.call(l_graphicItemClone, :jm_getTreeNode, []), l_graphicItemClone])
        JR.call(JR.get(this, :canvasTreeNode), :jm_add, [JR.call(l_graphicItemClone, :jm_getTreeNode, [])])
    end)
  end


  def jm_duplicateGraphicItemHashMap(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mutableTreeNodeArray = JR.call(JR.call(p_hashMap, :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_mutableTreeNodeArray)
        (jloop_n87486 = fn jloop_n87486, l_index ->
          if (l_index < l_size) do
            l_treeNode = JR.aget(l_mutableTreeNodeArray, l_index)
            l_graphicItem = JR.call(p_hashMap, :jm_get, [l_treeNode])
            JR.call(this, :jm_duplicateGraphicItem, [l_graphicItem])
            jloop_n87486.(jloop_n87486, JR.int32(l_index + 1))
          end
        end
        jloop_n87486.(jloop_n87486, 0))
    end)
  end


  def jm_getGraphicItemHashMap(this) do
    _ = this
    JR.get(this, :graphicItemHashMap)
  end


  def jm_getXPixelsPerWorkAreaPixel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.divide((JR.call(JR.get(JR.call(this, :jm_getGrid, []), :grid), :jm_getX, []) * ((JR.call(this, :jm_getWidth, []) - 10))), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getWidth, []))
        if (JR.call(JR.call(this, :jm_getGrid, []), :jm_getZoom, []) == 1) do
            throw({:jreturn, 1})
        else
            throw({:jreturn, l_x})
        end
    end)
  end


  def jm_getYPixelsPerWorkAreaPixel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_y = JR.divide((JR.call(JR.get(JR.call(this, :jm_getGrid, []), :grid), :jm_getY, []) * ((JR.call(this, :jm_getHeight, []) - 10))), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getHeight, []))
        if (JR.call(JR.call(this, :jm_getGrid, []), :jm_getZoom, []) == 1) do
            throw({:jreturn, 1})
        else
            throw({:jreturn, l_y})
        end
    end)
  end


  def jm_getSelectedTool(this) do
    _ = this
    JR.get(this, :selectedTool)
  end


  def jm_drawItems(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angleDouble = JR.get(this, :angle)
        l_graphicItemArray = JR.call(JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n88420 = fn jloop_n88420, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            JR.call(l_item, :jm_paint, [p_graphics, l_angleDouble, JR.call(this, :jm_getCanvasDimension, []), JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
            jloop_n88420.(jloop_n88420, JR.int32(l_index + 1))
          end
        end
        jloop_n88420.(jloop_n88420, 0))
    end)
  end


  def jm_drawGrid(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_xAdjust = JR.divide((JR.jrem(JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []))), 2)
        l_yAdjust = JR.divide((JR.jrem(JR.call(this, :jm_getHeight, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, []))), 2)
        l_xLeft = l_xAdjust
        l_yUpper = l_yAdjust
        l_xRight = (JR.call(this, :jm_getWidth, []) - l_xAdjust)
        l_yLower = (JR.call(this, :jm_getHeight, []) - l_yAdjust)
        JR.call(p_graphics, :jm_setColor, [CanvasJPanel.jstatic_gridColor()])
        JR.lset(f, :value, l_yAdjust)
        JR.jfor(fn -> (JR.lget(f, :value) <= (JR.call(this, :jm_getHeight, []) - l_yAdjust)) end, fn -> JR.lset(f, :value, JR.int32(JR.lget(f, :value) + JR.call(this, :jm_getYPixelsPerWorkAreaPixel, []))) end, fn ->
            JR.call(p_graphics, :jm_drawLine, [l_xLeft, JR.lget(f, :value), l_xRight, JR.lget(f, :value)])
        end)
        JR.lset(f, :value, l_xAdjust)
        JR.jfor(fn -> (JR.lget(f, :value) <= (JR.call(this, :jm_getWidth, []) - l_xAdjust)) end, fn -> JR.lset(f, :value, JR.int32(JR.lget(f, :value) + JR.call(this, :jm_getYPixelsPerWorkAreaPixel, []))) end, fn ->
            JR.call(p_graphics, :jm_drawLine, [JR.lget(f, :value), l_yUpper, JR.lget(f, :value), l_yLower])
        end)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.get(JR.call(this, :jm_getGrid, []), :isChanged) do
                JR.call(p_graphics, :jm_setColor, [CanvasJPanel.jstatic_backgroundColor()])
                JR.call(p_graphics, :jm_fillRect, [0, 0, JR.implicit(this, __MODULE__, :jm_getWidth, []), JR.implicit(this, __MODULE__, :jm_getHeight, [])])
                if (((JR.call(JR.call(this, :jm_getGrid, []), :jm_getZoom, []) > 2) && JR.get(JR.call(this, :jm_getGrid, []), :isGridOn)) && JR.get(JR.call(this, :jm_getGrid, []), :isGridPossible)) do
                    JR.call(this, :jm_setDefaultGrid, [])
                    JR.call(this, :jm_drawGrid, [p_graphics])
                end
                JR.call(this, :jm_drawItems, [p_graphics])
                JR.call(p_graphics, :jm_drawString, [JR.call(JR.call(this, :jm_getAngle, []), :jm_toString, []), (JR.call(this, :jm_getWidth, []) - 75), (JR.call(this, :jm_getHeight, []) - 15)])
                JR.put(JR.get(this, :grid), :isChanged, false)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_repaint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :grid) != nil) do
            JR.put(JR.get(this, :grid), :isChanged, true)
        end
        JR.scall(JPanel, :jm_repaint, [this])
    end)
  end


  def jm_toDom(this) do
    _ = this
    JR.call(CanvasDom.jnew(this), :jm_toDom, [])
  end


  def jm_changed(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :grid), :isChanged, true)
    end)
  end


  def jm_mouseClicked(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [JR.str(JR.get(MouseStrings.jm_getInstance(), :MOUSE_CLICKED_LABEL)) <> JR.str(__MODULE__.jm_logMouseEvent(this, p_mouseEvent))])
        if ((JR.call(this, :jm_getSelectedTool, []) != nil) && JR.call(JR.call(this, :jm_getSelectedTool, []), :jm_isActive, [])) do
            JR.lset(f, :graphicItem, JR.call(this, :jm_getSelectedTool, []))
            JR.call(JR.lget(f, :graphicItem), :jm_mouseClicked, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
        else
            JR.call(this, :jm_setNewTool, [])
            JR.lset(f, :graphicItem, JR.call(this, :jm_getSelectedTool, []))
            if (JR.lget(f, :graphicItem) != nil) do
                JR.call(JR.lget(f, :graphicItem), :jm_mouseClicked, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
            end
        end
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
    end)
  end


  def jm_mouseEntered(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [__MODULE__.jm_logMouseEvent(this, p_mouseEvent)])
    end)
  end


  def jm_mouseExited(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [__MODULE__.jm_logMouseEvent(this, p_mouseEvent)])
    end)
  end


  def jm_mousePressed(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [JR.str(JR.get(MouseStrings.jm_getInstance(), :MOUSE_PRESSED_LABEL)) <> JR.str(__MODULE__.jm_logMouseEvent(this, p_mouseEvent))])
        if (JR.call(this, :jm_getSelectedTool, []) != nil) do
            l_graphicItem = JR.call(this, :jm_getSelectedTool, [])
            JR.call(l_graphicItem, :jm_mousePressed, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
        end
        JR.call(this, :jm_requestFocus, [])
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_mouseReleased(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [JR.str(JR.get(MouseStrings.jm_getInstance(), :MOUSE_RELEASED_LABEL)) <> JR.str(__MODULE__.jm_logMouseEvent(this, p_mouseEvent))])
        l_graphicItem = JR.call(this, :jm_getSelectedTool, [])
        if (l_graphicItem != nil) do
            JR.call(l_graphicItem, :jm_mouseReleased, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
        end
        JR.call(this, :jm_requestFocus, [])
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_mouseDragged(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [JR.str(JR.get(MouseStrings.jm_getInstance(), :MOUSE_DRAGGED_LABEL)) <> JR.str(__MODULE__.jm_logMouseEvent(this, p_mouseEvent))])
        l_graphicItem = JR.call(this, :jm_getSelectedTool, [])
        if (l_graphicItem != nil) do
            JR.call(l_graphicItem, :jm_mouseDragged, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
        end
        JR.call(this, :jm_requestFocus, [])
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_mouseMoved(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatusNoLog, [JR.str(JR.get(MouseStrings.jm_getInstance(), :MOUSE_MOVED_LABEL)) <> JR.str(__MODULE__.jm_logMouseEvent(this, p_mouseEvent))])
        if ((JR.call(this, :jm_getSelectedTool, []) != nil) && JR.call(JR.call(this, :jm_getSelectedTool, []), :jm_isActive, [])) do
            l_graphicItem = JR.call(this, :jm_getSelectedTool, [])
            JR.call(l_graphicItem, :jm_mouseMoved, [p_mouseEvent, JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, [])])
        end
        JR.call(this, :jm_requestFocus, [])
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_logMouseEvent(this, p_mouseEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(PositionStrings.jm_getInstance(), :X_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.idiv(JR.call(p_mouseEvent, :jm_getX, []), JR.call(this, :jm_getXPixelsPerWorkAreaPixel, []))])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(PositionStrings.jm_getInstance(), :Y_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.idiv(JR.call(p_mouseEvent, :jm_getY, []), JR.call(this, :jm_getYPixelsPerWorkAreaPixel, []))])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Key Pressed"])
        try do
            l_graphicItemArray = JR.call(JR.call(JR.get(this, :graphicItemHashMap), :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_graphicItemArray)
            (jloop_n92629 = fn jloop_n92629, l_index ->
              if (l_index < l_size) do
                l_graphicItemInterface = JR.call(JR.get(this, :graphicItemHashMap), :jm_get, [JR.aget(l_graphicItemArray, l_index)])
                l_keyCode = JR.call(p_keyEvent, :jm_getKeyCode, [])
                if JR.call(l_graphicItemInterface, :jm_isActive, []) do
                    if (l_keyCode == JR.get(p_keyEvent, :VK_UP)) do
                        JR.call(l_graphicItemInterface, :jm_translate, [0, -1])
                    else
                        if (l_keyCode == JR.get(p_keyEvent, :VK_DOWN)) do
                        JR.call(l_graphicItemInterface, :jm_translate, [0, 1])
                    else
                        if (l_keyCode == JR.get(p_keyEvent, :VK_LEFT)) do
                        JR.call(l_graphicItemInterface, :jm_translate, [-1, 0])
                    else
                        if (l_keyCode == JR.get(p_keyEvent, :VK_RIGHT)) do
                        JR.call(l_graphicItemInterface, :jm_translate, [1, 0])
                    end
                    end
                    end
                    end
                end
                jloop_n92629.(jloop_n92629, JR.int32(l_index + 1))
              end
            end
            jloop_n92629.(jloop_n92629, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        if ((JR.call(this, :jm_getSelectedTool, []) != nil) && JR.call(JR.call(this, :jm_getSelectedTool, []), :jm_isActive, [])) do
            JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Key Pressed for Tool"])
            l_graphicItem = JR.call(this, :jm_getSelectedTool, [])
            JR.call(l_graphicItem, :jm_keyPressed, [p_keyEvent])
        else
            JR.call(this, :jm_setNewTool, [])
        end
        JR.put(JR.get(this, :grid), :isChanged, true)
        JR.call(this, :jm_repaint, [])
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


  def jm_delete(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_remove, [JR.call(p_evt, :jm_getTreeNode, [])])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
    end)
  end


  def jm_deselect(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicItemInterface = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [JR.call(p_evt, :jm_getTreeNode, [])])
        if (l_graphicItemInterface != nil) do
            JR.call(l_graphicItemInterface, :jm_setColor, [J.Color.jstatic_WHITE()])
            JR.call(l_graphicItemInterface, :jm_deactivate, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
        end
    end)
  end


  def jm_highlight(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicItemInterface = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [JR.call(p_evt, :jm_getTreeNode, [])])
        if (l_graphicItemInterface != nil) do
            JR.call(l_graphicItemInterface, :jm_setColor, [J.Color.jstatic_YELLOW()])
            JR.call(l_graphicItemInterface, :jm_activate, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
        end
    end)
  end


  def jm_duplicate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newCanvasJPanel = CanvasJPanel.jnew(JR.get(this, :workAreaJTreeJPanel), JR.call(this, :jm_getSize, []), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getWidth, []), JR.call(JR.call(this, :jm_getCanvasDimension, []), :jm_getHeight, []))
        JR.call(l_newCanvasJPanel, :jm_setGrid, [JR.call(JR.call(this, :jm_getGrid, []), :jm_getGrid, [])])
        JR.call(l_newCanvasJPanel, :jm_setAngle, [JR.call(this, :jm_getAngle, [])])
        JR.call(l_newCanvasJPanel, :jm_duplicateGraphicItemHashMap, [JR.call(this, :jm_getGraphicItemHashMap, [])])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
        JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
        throw({:jreturn, l_newCanvasJPanel})
    end)
  end


  def jm_duplicate(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_treeNode = JR.call(p_event, :jm_getTreeNode, [])
        l_graphicItem = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [l_treeNode])
        if (l_graphicItem != nil) do
            JR.call(this, :jm_duplicateGraphicItem, [l_graphicItem])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_updateTree, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_expand, [])
            JR.call(JR.get(this, :workAreaJTreeJPanel), :jm_repaint, [])
        end
    end)
  end


  def jm_rotate(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_treeNode = JR.call(p_event, :jm_getTreeNode, [])
        l_graphicItem = JR.call(JR.call(this, :jm_getGraphicItemHashMap, []), :jm_get, [l_treeNode])
        if (l_graphicItem != nil) do
            JR.call(l_graphicItem, :jm_addAngle, [JR.call(p_event, :jm_getAngle, [])])
        end
    end)
  end


  def jm_getCanvasDimension(this) do
    _ = this
    JR.get(this, :canvasDimension)
  end


  def jm_setCanvasDimension(this, p_canvasDimension) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :canvasDimension, p_canvasDimension)
    end)
  end


  def jm_getGrid(this) do
    _ = this
    JR.get(this, :grid)
  end
end


