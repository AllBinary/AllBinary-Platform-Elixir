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

defmodule WorkAreaJTreeJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: MutableTreeNode
  def jparam_type(:jm_selectGraphicItem), do: DefaultMutableTreeNode
  def jparam_type(:jm_removeGraphicItem), do: DefaultMutableTreeNode
  def jparam_type(:jm_removeCanvas), do: DefaultMutableTreeNode
  def jparam_type(:jm_remove), do: TreePath
  def jparam_type(:jm_copy), do: TreePath
  def jparam_type(:jm_expand), do: TreePath
  def jparam_type(:jm_rotateJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_workAreaJTreeMousePressed), do: J.MouseEvent
  def jparam_type(:jm_itemJPopupMenuPopupMenuWillBecomeInvisible), do: PopupMenuEvent
  def jparam_type(:jm_itemJPopupMenuPopupMenuWillBecomeVisible), do: PopupMenuEvent
  def jparam_type(:jm_copyJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_deleteJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_workAreaPropertiesJPanelMousePressed), do: J.MouseEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :rootTreeNode, nil)
    JR.put(this, :workAreaJTree, nil)
    JR.put(this, :highlightedBasicArrayList, nil)
    JR.put(this, :copyJMenuItem, nil)
    JR.put(this, :deleteJMenuItem, nil)
    JR.put(this, :itemJPopupMenu, nil)
    JR.put(this, :itemJScrollPane1, nil)
    JR.put(this, :rotateJMenuItem, nil)
    JR.put(this, :workAreaPropertiesJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_workAreaName) when (is_binary(p_workAreaName) or is_nil(p_workAreaName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_workAreaName)
    this
  end

  def jinit(this, p_workAreaName) when (is_binary(p_workAreaName) or is_nil(p_workAreaName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :rootTreeNode, DefaultMutableTreeNode.jnew(p_workAreaName))
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_removeAll, [])
        JR.call(this, :jm_updateTree, [])
        JR.rput(this, :highlightedBasicArrayList, BasicArrayListD.jnew())
    end)
  end


  def jm_add(this, p_treeNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rootTreeNode), :jm_add, [p_treeNode])
    end)
  end


  def jm_updateTree(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :workAreaJTree, JTree.jnew(JR.get(this, :rootTreeNode)))
        JR.call(JR.get(this, :workAreaJTree), :jm_addMouseListener, [WorkAreaJTreeJPanel_Anon_updateTree_1.jnew(this)])
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_removeAll, [])
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_add, [JR.get(this, :workAreaJTree)])
    end)
  end


  def jm_getNode(this, p_treePathArray) do
    cond do
      JR.is_array(p_treePathArray) -> jm_getNode___3LTreePath_2(this, p_treePathArray)
      true -> jm_getNode__LTreePath_2(this, p_treePathArray)
    end
  end

  # Java overload getNode(TreePath treePath) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getNode___3LTreePath_2(this, p_treePathArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicArrayList = BasicArrayListD.jnew()
        if (p_treePathArray != nil) do
            (jloop_n73898 = fn jloop_n73898, l_index ->
              if (l_index < JR.alength(p_treePathArray)) do
                JR.call(l_basicArrayList, :jm_add, [JR.call(this, :jm_getNode, [JR.aget(p_treePathArray, l_index)])])
                jloop_n73898.(jloop_n73898, JR.int32(l_index + 1))
              end
            end
            jloop_n73898.(jloop_n73898, 0))
        end
        throw({:jreturn, l_basicArrayList})
    end)
  end

  def jm_getNode__LTreePath_2(this, p_treePath) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_treePath != nil) do
            l_obj = JR.call(p_treePath, :jm_getPath, [])
            if (l_obj != nil) do
                l_node = JR.aget(l_obj, JR.int32(JR.alength(l_obj) - 1))
                throw({:jreturn, l_node})
            end
        end
        throw({:jreturn, nil})
    end)
  end



  def jm_deselectAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :highlightedBasicArrayList), :jm_size, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["size: " <> JR.str(l_size), this, "deselectAll"])
        (jloop_n74446 = fn jloop_n74446, l_index ->
          if (l_index < l_size) do
            l_node = JR.call(JR.get(this, :highlightedBasicArrayList), :jm_get, [l_index])
            MyGraphicItemEventService.jm_fire(MyGraphicItemEvent.jnew(MyGraphicItemEventSource.jnew(MyGraphicItemEventService.jstatic_DESELECT(), l_node)))
            jloop_n74446.(jloop_n74446, JR.int32(l_index + 1))
          end
        end
        jloop_n74446.(jloop_n74446, 0))
        JR.call(JR.get(this, :highlightedBasicArrayList), :jm_clear, [])
    end)
  end


  def jm_selectGraphicItem(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :highlightedBasicArrayList), :jm_add, [p_node])
        MyGraphicItemEventService.jm_fire(MyGraphicItemEvent.jnew(MyGraphicItemEventSource.jnew(MyGraphicItemEventService.jstatic_SELECT(), p_node)))
    end)
  end


  def jm_removeGraphicItem(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        MyGraphicItemEventService.jm_fire(MyGraphicItemEvent.jnew(MyGraphicItemEventSource.jnew(MyGraphicItemEventService.jstatic_DELETE(), p_node)))
    end)
  end


  def jm_removeCanvas(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_DELETE(), p_node)))
    end)
  end


  def jm_remove(this, p_treePath) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(this, :jm_getNode, [p_treePath])
        if (l_node != nil) do
            if JR.instance_of(JR.call(l_node, :jm_getUserObject, []), CanvasTreeLabel) do
                JR.call(this, :jm_removeCanvas, [l_node])
            else
                JR.call(this, :jm_removeGraphicItem, [l_node])
            end
        end
        l_parent = JR.call(l_node, :jm_getParent, [])
        JR.call(l_parent, :jm_remove, [l_node])
    end)
  end


  def jm_copy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_treePath = JR.call(JR.get(this, :workAreaJTree), :jm_getSelectionPath, [])
        __MODULE__.jm_copy(this, l_treePath)
        JR.call(this, :jm_updateTree, [])
        JR.call(this, :jm_expand, [])
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_copy(this, p_treePath) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(this, :jm_getNode, [p_treePath])
        if (l_node != nil) do
            if JR.instance_of(JR.call(l_node, :jm_getUserObject, []), CanvasTreeLabel) do
                MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_DUPLICATE(), l_node)))
            else
                MyGraphicItemEventService.jm_fire(MyGraphicItemEvent.jnew(MyGraphicItemEventSource.jnew(MyGraphicItemEventService.jstatic_DUPLICATE(), l_node)))
            end
        end
    end)
  end


  def jm_rotate(this, p_treePath, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(this, :jm_getNode, [p_treePath])
        if (l_node != nil) do
            if JR.instance_of(JR.call(l_node, :jm_getUserObject, []), CanvasTreeLabel) do
                MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_ROTATE(), p_angle, l_node)))
            else
                MyGraphicItemEventService.jm_fire(MyGraphicItemEvent.jnew(MyGraphicItemEventSource.jnew(MyGraphicItemEventService.jstatic_ROTATE(), p_angle, l_node)))
            end
        end
    end)
  end

  def jm_rotate(this, a1, a2), do: JR.scall(JPanel, :jm_rotate, [this, a1, a2])


  def jm_getRootTreeNode(this) do
    _ = this
    JR.get(this, :rootTreeNode)
  end


  def jm_expand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :workAreaJTree), :jm_expandRow, [0])
        JR.call(JR.get(this, :workAreaJTree), :jm_expandRow, [1])
    end)
  end


  def jm_expand(this, p_treePath) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :workAreaJTree), :jm_expandPath, [p_treePath])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :itemJPopupMenu, JPopupMenu.jnew())
        JR.rput(this, :deleteJMenuItem, JMenuItem.jnew())
        JR.rput(this, :copyJMenuItem, JMenuItem.jnew())
        JR.rput(this, :rotateJMenuItem, JMenuItem.jnew())
        JR.rput(this, :itemJScrollPane1, JScrollPane.jnew())
        JR.rput(this, :workAreaPropertiesJPanel, JPanel.jnew())
        JR.call(JR.get(this, :itemJPopupMenu), :jm_addPopupMenuListener, [WorkAreaJTreeJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :deleteJMenuItem), :jm_setText, ["Delete"])
        JR.call(JR.get(this, :deleteJMenuItem), :jm_addMouseListener, [WorkAreaJTreeJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :itemJPopupMenu), :jm_add, [JR.get(this, :deleteJMenuItem)])
        JR.call(JR.get(this, :copyJMenuItem), :jm_setText, ["Copy"])
        JR.call(JR.get(this, :copyJMenuItem), :jm_addMouseListener, [WorkAreaJTreeJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :itemJPopupMenu), :jm_add, [JR.get(this, :copyJMenuItem)])
        JR.call(JR.get(this, :rotateJMenuItem), :jm_setText, ["Rotate 45*"])
        JR.call(JR.get(this, :rotateJMenuItem), :jm_addMouseListener, [WorkAreaJTreeJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :itemJPopupMenu), :jm_add, [JR.get(this, :rotateJMenuItem)])
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_addMouseListener, [WorkAreaJTreeJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :itemJScrollPane1), :jm_setViewportView, [JR.get(this, :workAreaPropertiesJPanel)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :itemJScrollPane1)])
    end)
  end


  def jm_rotateJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_treePath = JR.call(JR.get(this, :workAreaJTree), :jm_getSelectionPath, [])
            JR.call(this, :jm_rotate, [l_treePath, 45])
            JR.call(this, :jm_updateTree, [])
            JR.call(this, :jm_expand, [])
            JR.call(this, :jm_repaint, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "rotateJMenuItemMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_workAreaJTreeMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_selectedTreePathArray = JR.call(JR.get(this, :workAreaJTree), :jm_getSelectionPaths, [])
            l_list = JR.call(this, :jm_getNode, [l_selectedTreePathArray])
            if (JR.call(l_list, :jm_size, []) > 0) do
                if ((JR.bit_and(JR.call(p_evt, :jm_getModifiers, []), JR.get(p_evt, :BUTTON3_MASK))) == JR.get(p_evt, :BUTTON3_MASK)) do
                    (jloop_n77897 = fn jloop_n77897, l_index ->
                      if (l_index < JR.alength(l_selectedTreePathArray)) do
                        JR.lset(f, :defaultMutableTreeNode, JR.call(l_list, :jm_get, [l_index]))
                        if JR.instance_of(JR.call(JR.lget(f, :defaultMutableTreeNode), :jm_getUserObject, []), CanvasTreeLabel) do
                            JR.call(JR.get(this, :itemJPopupMenu), :jm_show, [this, JR.call(p_evt, :jm_getX, []), JR.call(p_evt, :jm_getY, [])])
                        else
                            JR.call(JR.get(this, :itemJPopupMenu), :jm_show, [this, JR.call(p_evt, :jm_getX, []), JR.call(p_evt, :jm_getY, [])])
                        end
                        jloop_n77897.(jloop_n77897, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n77897.(jloop_n77897, 0))
                end
                if ((JR.bit_and(JR.call(p_evt, :jm_getModifiers, []), JR.get(p_evt, :BUTTON1_MASK))) == JR.get(p_evt, :BUTTON1_MASK)) do
                    JR.call(this, :jm_deselectAll, [])
                    (jloop_n78301 = fn jloop_n78301, l_index ->
                      if (l_index < JR.alength(l_selectedTreePathArray)) do
                        JR.lset(f, :defaultMutableTreeNode, JR.call(l_list, :jm_get, [l_index]))
                        if JR.instance_of(JR.call(JR.lget(f, :defaultMutableTreeNode), :jm_getUserObject, []), CanvasTreeLabel) do
                            MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_SELECT(), JR.lget(f, :defaultMutableTreeNode))))
                        else
                            JR.call(this, :jm_selectGraphicItem, [JR.lget(f, :defaultMutableTreeNode)])
                        end
                        jloop_n78301.(jloop_n78301, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n78301.(jloop_n78301, 0))
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "workAreaJTreeMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_itemJPopupMenuPopupMenuWillBecomeInvisible(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_itemJPopupMenuPopupMenuWillBecomeVisible(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_copyJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_copy(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "copyJMenuItemMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_deleteJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_selectedTreePathArray = JR.call(JR.get(this, :workAreaJTree), :jm_getSelectionPaths, [])
            (jloop_n79138 = fn jloop_n79138, l_index ->
              if (l_index < JR.alength(l_selectedTreePathArray)) do
                l_treePath = JR.aget(l_selectedTreePathArray, l_index)
                JR.call(this, :jm_remove, [l_treePath])
                JR.call(this, :jm_updateTree, [])
                JR.call(this, :jm_expand, [])
                JR.call(this, :jm_repaint, [])
                jloop_n79138.(jloop_n79138, JR.int32(l_index + 1))
              end
            end
            jloop_n79138.(jloop_n79138, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "deleteJMenuItemMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_workAreaPropertiesJPanelMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


