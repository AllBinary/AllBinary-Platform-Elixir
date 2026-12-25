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
# package org.allbinary.graphics.j2me.workarea

defmodule WorkAreaJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [WorkAreaJPanelInterface, MyCanvasEventListener, EventListener, J.Runnable]
  def jstatic_method?(:jm_getDocument, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initMyComponents), do: Dimension
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_initDuplicate), do: CanvasJPanel
  def jparam_type(:jm_innerJPanelKeyReleased), do: J.KeyEvent
  def jparam_type(:jm_innerJPanelKeyPressed), do: J.KeyEvent
  def jparam_type(:jm_innerJPanelKeyTyped), do: J.KeyEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(:jm_delete), do: MyCanvasEvent
  def jparam_type(:jm_rotate), do: MyCanvasEvent
  def jparam_type(:jm_explode), do: MyCanvasEvent
  def jparam_type(:jm_autoExplode), do: MyCanvasEvent
  def jparam_type(:jm_center), do: MyCanvasEvent
  def jparam_type(_), do: nil

def jstatic_document(), do: JR.static_get(__MODULE__, :document, fn -> nil end)
  def jstatic_set_document(value), do: JR.static_put(__MODULE__, :document, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :canvasJPanelList, nil)
    JR.put(this, :canvasHolderJPanel, nil)
    JR.put(this, :name, nil)
    JR.put(this, :selectedFrame, 0)
    JR.put(this, :propertiesJPanel, nil)
    JR.put(this, :workAreaJTreeJPanel, nil)
    JR.put(this, :isPlaying, false)
    JR.put(this, :innerJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        JR.put(this, :isPlaying, false)
        
    nil
  end


  def jnew(p_name, p_dimension, p_x, p_y) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_dimension, p_x, p_y)
    this
  end

  def jinit(this, p_name, p_dimension, p_x, p_y) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        try do
            __MODULE__.jm_initComponents(this)
            JR.rput(this, :name, p_name)
            __MODULE__.jm_initMyComponents(this, p_dimension)
            JR.rput(this, :workAreaJTreeJPanel, WorkAreaJTreeJPanel.jnew(JR.get(this, :name)))
            l_canvasJPanel = CanvasJPanel.jnew(JR.get(this, :workAreaJTreeJPanel), JR.call(this, :jm_getSize, []), p_x, p_y)
            JR.call(JR.get(this, :canvasJPanelList), :jm_add, [l_canvasJPanel])
            JR.put(this, :selectedFrame, 0)
            JR.call(JR.get(this, :propertiesJPanel), :jm_set, [JR.get(this, :workAreaJTreeJPanel)])
            JR.call(JR.get(this, :canvasHolderJPanel), :jm_add, [l_canvasJPanel])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_workAreaDom, p_dimension) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_workAreaDom, p_dimension)
    this
  end

  def jinit(this, p_workAreaDom, p_dimension) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        try do
            __MODULE__.jm_initComponents(this)
            JR.rput(this, :name, JR.call(p_workAreaDom, :jm_getName, []))
            __MODULE__.jm_initMyComponents(this, p_dimension)
            l_canvasNodeList = JR.call(p_workAreaDom, :jm_getCanvasNodes, [])
            l_numberOfFrames = JR.call(l_canvasNodeList, :jm_size, [])
            (jloop_n79446 = fn jloop_n79446, l_index ->
              if (l_index < l_numberOfFrames) do
                l_node = JR.call(l_canvasNodeList, :jm_get, [l_index])
                l_canvasJPanel = CanvasJPanel.jnew(JR.get(this, :workAreaJTreeJPanel), JR.call(this, :jm_getSize, []), CanvasDom.jnew(l_node))
                JR.call(JR.get(this, :canvasJPanelList), :jm_add, [l_canvasJPanel])
                jloop_n79446.(jloop_n79446, JR.int32(l_index + 1))
              end
            end
            jloop_n79446.(jloop_n79446, 0))
            JR.put(this, :selectedFrame, 0)
            JR.call(JR.get(this, :canvasHolderJPanel), :jm_add, [JR.call(this, :jm_getCurrentFrame, [])])
            JR.call(JR.get(this, :propertiesJPanel), :jm_set, [JR.get(this, :workAreaJTreeJPanel)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_LOADINGERROR()) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Constructor Error", this, "WorkAreaJPanel", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initMyComponents(this, p_dimension) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :workAreaJTreeJPanel, WorkAreaJTreeJPanel.jnew(JR.get(this, :name)))
        JR.rput(this, :canvasHolderJPanel, JPanel.jnew())
        JR.call(JR.get(this, :canvasHolderJPanel), :jm_setSize, [p_dimension])
        JR.call(JR.get(this, :canvasHolderJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(this, :jm_setSize, [p_dimension])
        JR.rput(this, :canvasJPanelList, LinkedList.jnew())
        l_gridBagLayout = GridBagLayout.jnew()
        JR.lset(f, :gridBagConstraints, GridBagConstraints.jnew())
        JR.call(JR.get(this, :innerJPanel), :jm_setLayout, [l_gridBagLayout])
        JR.rput(JR.lget(f, :gridBagConstraints), :gridx, 0)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridy, 0)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridwidth, 1)
        JR.rput(JR.lget(f, :gridBagConstraints), :fill, GridBagConstraints.jstatic_BOTH())
        JR.rput(JR.lget(f, :gridBagConstraints), :weightx, 0.05)
        JR.rput(JR.lget(f, :gridBagConstraints), :weighty, 0.05)
        l_toolJPanel = ToolJPanel.jnew()
        JR.call(l_gridBagLayout, :jm_setConstraints, [l_toolJPanel, JR.lget(f, :gridBagConstraints)])
        JR.call(JR.get(this, :innerJPanel), :jm_add, [l_toolJPanel])
        JR.lset(f, :gridBagConstraints, GridBagConstraints.jnew())
        JR.rput(JR.lget(f, :gridBagConstraints), :gridx, 1)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridy, 0)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridwidth, 6)
        JR.rput(JR.lget(f, :gridBagConstraints), :fill, GridBagConstraints.jstatic_BOTH())
        JR.rput(JR.lget(f, :gridBagConstraints), :weightx, 1)
        JR.rput(JR.lget(f, :gridBagConstraints), :weighty, 1)
        JR.call(l_gridBagLayout, :jm_setConstraints, [JR.get(this, :canvasHolderJPanel), JR.lget(f, :gridBagConstraints)])
        JR.call(JR.get(this, :innerJPanel), :jm_add, [JR.get(this, :canvasHolderJPanel)])
        JR.lset(f, :gridBagConstraints, GridBagConstraints.jnew())
        JR.rput(JR.lget(f, :gridBagConstraints), :gridx, 8)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridy, 0)
        JR.rput(JR.lget(f, :gridBagConstraints), :gridwidth, GridBagConstraints.jstatic_REMAINDER())
        JR.rput(JR.lget(f, :gridBagConstraints), :fill, GridBagConstraints.jstatic_BOTH())
        JR.rput(JR.lget(f, :gridBagConstraints), :weightx, 0.1)
        JR.rput(JR.lget(f, :gridBagConstraints), :weighty, 0.1)
        JR.rput(this, :propertiesJPanel, PropertiesJPanel.jnew())
        JR.call(l_gridBagLayout, :jm_setConstraints, [JR.get(this, :propertiesJPanel), JR.lget(f, :gridBagConstraints)])
        JR.call(JR.get(this, :innerJPanel), :jm_add, [JR.get(this, :propertiesJPanel)])
        MyCanvasEventService.jm_addListener(this)
    end)
  end


  def jm_getCanvasHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanelHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_size = JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])
        (jloop_n81495 = fn jloop_n81495, l_index ->
          if (l_index < l_size) do
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [l_index])
            JR.call(l_canvasJPanelHashMap, :jm_put, [JR.call(l_canvasJPanel, :jm_getTreeNode, []), l_index])
            jloop_n81495.(jloop_n81495, JR.int32(l_index + 1))
          end
        end
        jloop_n81495.(jloop_n81495, 0))
        throw({:jreturn, l_canvasJPanelHashMap})
    end)
  end


  def jm_play(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isPlaying, true)
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isPlaying, false)
    end)
  end


  def jm_isPlaying(this) do
    _ = this
    JR.get(this, :isPlaying)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end

  def jm_setName(this, a1), do: JR.scall(JPanel, :jm_setName, [this, a1])


  def jm_disableCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :canvasHolderJPanel), :jm_removeAll, [])
    end)
  end


  def jm_enableCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :canvasHolderJPanel), :jm_add, [JR.call(this, :jm_getCurrentFrame, [])])
    end)
  end


  def jm_deselect(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(JPanel, :jm_setVisible, [this, false])
    end)
  end


  def jm_select(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(JPanel, :jm_setVisible, [this, true])
        if (JR.call(JR.get(this, :canvasHolderJPanel), :jm_getComponentCount, []) == 1) do
            l_component = JR.call(JR.get(this, :canvasHolderJPanel), :jm_getComponent, [0])
            if (l_component != nil) do
                JR.call(l_component, :jm_repaint, [])
            end
        end
    end)
  end


  def jm_changeZoom(this, p_factor) when is_integer(p_factor) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])
        (jloop_n82433 = fn jloop_n82433, l_index ->
          if (l_index < l_size) do
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [l_index])
            JR.call(JR.call(l_canvasJPanel, :jm_getGrid, []), :jm_setZoom, [JR.int32(JR.call(JR.call(l_canvasJPanel, :jm_getGrid, []), :jm_getZoom, []) + p_factor)])
            jloop_n82433.(jloop_n82433, JR.int32(l_index + 1))
          end
        end
        jloop_n82433.(jloop_n82433, 0))
    end)
  end

  def jm_changeZoom(this, a1), do: JR.scall(JPanel, :jm_changeZoom, [this, a1])


  def jm_getCurrentFrame(this) do
    _ = this
    JR.call(JR.get(this, :canvasJPanelList), :jm_get, [JR.get(this, :selectedFrame)])
  end


  def jm_initDuplicate(this, p_newCanvasJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_newCanvasJPanel != nil) do
            JR.call(JR.get(this, :canvasJPanelList), :jm_add, [p_newCanvasJPanel])
            __MODULE__.jm_select(this, JR.int32(JR.call(JR.get(this, :canvasJPanelList), :jm_size, []) - 1))
        end
    end)
  end


  def jm_duplicate(this, p_treeNode) do
    cond do
      JR.instance_of(p_treeNode, MutableTreeNode) -> jm_duplicate__LMutableTreeNode_2(this, p_treeNode)
      true -> jm_duplicate__LMyCanvasEvent_2(this, p_treeNode)
    end
  end

  # Java overload duplicate(MyCanvasEvent evt) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_duplicate__LMutableTreeNode_2(this, p_treeNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanelHashMap = __MODULE__.jm_getCanvasHashMap(this)
        if JR.call(l_canvasJPanelHashMap, :jm_containsKey, [p_treeNode]) do
            l_frameInteger = JR.call(l_canvasJPanelHashMap, :jm_get, [p_treeNode])
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [JR.call(l_frameInteger, :jm_intValue, [])])
            __MODULE__.jm_initDuplicate(this, JR.call(l_canvasJPanel, :jm_duplicate, []))
        end
    end)
  end

  def jm_duplicate__LMyCanvasEvent_2(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_duplicate(this, JR.call(p_evt, :jm_getTreeNode, []))
    end)
  end


  def jm_autoRotate(this, p_increments, p_totalAngle) when is_integer(p_increments) and is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_incrementAngle = (JR.idiv(p_totalAngle, p_increments))
        (jloop_n83285 = fn jloop_n83285, l_index ->
          if (l_index < p_increments) do
            l_canvasJPanel = JR.call(this, :jm_getCurrentFrame, [])
            l_newCanvasJPanel = JR.call(l_canvasJPanel, :jm_duplicate, [])
            JR.call(l_newCanvasJPanel, :jm_setAngle, [JR.int32(l_incrementAngle * l_index)])
            __MODULE__.jm_initDuplicate(this, l_newCanvasJPanel)
            jloop_n83285.(jloop_n83285, JR.int32(l_index + 1))
          end
        end
        jloop_n83285.(jloop_n83285, 1))
    end)
  end

  def jm_autoRotate(this, a1, a2), do: JR.scall(JPanel, :jm_autoRotate, [this, a1, a2])


  def jm_explodeAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanel = JR.call(this, :jm_getCurrentFrame, [])
        JR.call(l_canvasJPanel, :jm_explodeAll, [])
    end)
  end


  def jm_autoExplode(this, p_numberOfFrames, p_explodeType) when is_integer(p_numberOfFrames) and is_integer(p_explodeType) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n83686 = fn jloop_n83686, l_index ->
          if (l_index < p_numberOfFrames) do
            l_canvasJPanel = JR.call(this, :jm_getCurrentFrame, [])
            l_newCanvasJPanel = JR.call(l_canvasJPanel, :jm_duplicate, [])
            JR.call(l_newCanvasJPanel, :jm_explode, [JR.int32(l_index + 1), p_explodeType])
            __MODULE__.jm_initDuplicate(this, l_newCanvasJPanel)
            jloop_n83686.(jloop_n83686, JR.int32(l_index + 1))
          end
        end
        jloop_n83686.(jloop_n83686, 1))
    end)
  end

  def jm_autoExplode(this, a1, a2), do: JR.scall(JPanel, :jm_autoExplode, [this, a1, a2])


  def jm_autoMirror(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanel = JR.call(this, :jm_getCurrentFrame, [])
        l_newCanvasJPanel = JR.call(l_canvasJPanel, :jm_duplicate, [])
        JR.call(l_newCanvasJPanel, :jm_mirror, [])
        __MODULE__.jm_initDuplicate(this, l_newCanvasJPanel)
    end)
  end


  def jm_select(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index < JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])) do
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [p_index])
            if (l_canvasJPanel != nil) do
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_removeAll, [])
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_add, [l_canvasJPanel])
                JR.put(this, :selectedFrame, p_index)
                JR.call(l_canvasJPanel, :jm_changed, [])
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_repaint, [])
                JR.call(l_canvasJPanel, :jm_repaint, [])
            end
        end
    end)
  end

  def jm_select(this, p_treeNode) do
    cond do
      JR.instance_of(p_treeNode, MutableTreeNode) -> jm_select__LMutableTreeNode_2(this, p_treeNode)
      true -> jm_select__LMyCanvasEvent_2(this, p_treeNode)
    end
  end

  # Java overload select(MyCanvasEvent evt) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_select__I(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index < JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])) do
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [p_index])
            if (l_canvasJPanel != nil) do
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_removeAll, [])
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_add, [l_canvasJPanel])
                JR.put(this, :selectedFrame, p_index)
                JR.call(l_canvasJPanel, :jm_changed, [])
                JR.call(JR.get(this, :canvasHolderJPanel), :jm_repaint, [])
                JR.call(l_canvasJPanel, :jm_repaint, [])
            end
        end
    end)
  end

  def jm_select__LMutableTreeNode_2(this, p_treeNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanelHashMap = __MODULE__.jm_getCanvasHashMap(this)
        l_frameInteger = JR.call(l_canvasJPanelHashMap, :jm_get, [p_treeNode])
        if (l_frameInteger != nil) do
            __MODULE__.jm_select(this, JR.call(l_frameInteger, :jm_intValue, []))
        end
    end)
  end

  def jm_select__LMyCanvasEvent_2(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_select(this, JR.call(p_evt, :jm_getTreeNode, []))
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Frame Selected"])
    end)
  end



  def jm_getDocument() do
    WorkAreaJPanel.jstatic_document()
  end


  def jm_toDocument(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        WorkAreaJPanel.jstatic_set_document(JR.call(DomHelper.jm_getInstance(), :jm_createDocument, []))
        l_workAreaNode = JR.call(WorkAreaJPanel.jstatic_document(), :jm_createElement, [WorkAreaDom.jstatic_WORKAREA()])
        l_nameNode = JR.call(WorkAreaJPanel.jstatic_document(), :jm_createElement, [WorkAreaDom.jstatic_NAME()])
        l_nameTextNode = JR.call(WorkAreaJPanel.jstatic_document(), :jm_createTextNode, [JR.get(this, :name)])
        JR.call(l_nameNode, :jm_appendChild, [l_nameTextNode])
        l_framesNode = JR.call(WorkAreaJPanel.jstatic_document(), :jm_createElement, [WorkAreaDom.jstatic_FRAMES()])
        l_size = JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])
        (jloop_n85171 = fn jloop_n85171, l_index ->
          if (l_index < l_size) do
            l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [l_index])
            JR.call(l_framesNode, :jm_appendChild, [JR.call(l_canvasJPanel, :jm_toDom, [])])
            jloop_n85171.(jloop_n85171, JR.int32(l_index + 1))
          end
        end
        jloop_n85171.(jloop_n85171, 0))
        JR.call(l_workAreaNode, :jm_appendChild, [l_nameNode])
        JR.call(l_workAreaNode, :jm_appendChild, [l_framesNode])
        JR.call(WorkAreaJPanel.jstatic_document(), :jm_appendChild, [l_workAreaNode])
        throw({:jreturn, WorkAreaJPanel.jstatic_document()})
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :innerJPanel, JPanel.jnew())
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(JR.get(this, :innerJPanel), :jm_addKeyListener, [WorkAreaJPanel_Anon_initComponents_1.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :innerJPanel)])
    end)
  end


  def jm_innerJPanelKeyReleased(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Key Pressed1"])
    end)
  end


  def jm_innerJPanelKeyPressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Key Pressed2"])
    end)
  end


  def jm_innerJPanelKeyTyped(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Key Pressed3"])
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getCurrentFrame, []), :jm_keyPressed, [p_keyEvent])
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
        l_canvasJPanelHashMap = __MODULE__.jm_getCanvasHashMap(this)
        if JR.call(l_canvasJPanelHashMap, :jm_containsKey, [JR.call(p_evt, :jm_getTreeNode, [])]) do
            JR.call(JR.get(this, :canvasHolderJPanel), :jm_removeAll, [])
            l_frameInt = JR.call(l_canvasJPanelHashMap, :jm_get, [JR.call(p_evt, :jm_getTreeNode, [])])
            JR.call(JR.get(this, :canvasJPanelList), :jm_remove, [JR.call(l_frameInt, :jm_intValue, [])])
            __MODULE__.jm_select(this, JR.call(l_frameInt, :jm_intValue, []))
        end
    end)
  end




  def jm_rotate(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanelHashMap = __MODULE__.jm_getCanvasHashMap(this)
        l_treeNode = JR.call(p_evt, :jm_getTreeNode, [])
        l_frameInt = JR.call(l_canvasJPanelHashMap, :jm_get, [JR.call(p_evt, :jm_getTreeNode, [])])
        l_canvasJPanel = JR.call(JR.get(this, :canvasJPanelList), :jm_get, [JR.call(l_frameInt, :jm_intValue, [])])
        if (l_canvasJPanel != nil) do
            JR.call(l_canvasJPanel, :jm_addAngle, [JR.call(p_evt, :jm_getAngle, [])])
            __MODULE__.jm_select(this, JR.call(l_frameInt, :jm_intValue, []))
        end
        JR.call(StatusFactory.jm_getInstance(), :jm_setStatus, ["Canvas Rotated"])
    end)
  end


  def jm_explode(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_explodeAll, [])
    end)
  end


  def jm_autoExplode(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_autoExplode, [10, 0])
    end)
  end


  def jm_center(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasJPanel = JR.call(this, :jm_getCurrentFrame, [])
        JR.call(l_canvasJPanel, :jm_center, [])
    end)
  end


  def jm_center(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_center, [])
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.jwhile(fn -> true end, fn ->
                if JR.call(this, :jm_isPlaying, []) do
                    l_size = JR.call(JR.get(this, :canvasJPanelList), :jm_size, [])
                    JR.lset(f, :index, 0)
                    JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                        if !JR.call(this, :jm_isPlaying, []) do
                            throw(:jbreak)
                        end
                        __MODULE__.jm_select(this, JR.lget(f, :index))
                        J.Thread.jm_sleep(100)
                    end)
                else
                    J.Thread.jm_sleep(500)
                end
                J.Thread.jm_sleep(250)
            end)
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
end


