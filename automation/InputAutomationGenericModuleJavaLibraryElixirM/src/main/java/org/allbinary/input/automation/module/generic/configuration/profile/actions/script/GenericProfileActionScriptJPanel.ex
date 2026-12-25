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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

defmodule GenericProfileActionScriptJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [JTreeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGenericProfileActionScript), do: GenericProfileActionScript
  def jparam_type(:jm_setActionScriptJTree), do: JTree
  def jparam_type(:jm_actionScriptJTreeMouseReleased), do: J.MouseEvent
  def jparam_type(:jm_actionScriptJTreeMouseClicked), do: J.MouseEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :defaultMutableTreeNode, nil)
    JR.put(this, :genericProfileActionScript, nil)
    JR.put(this, :actionScriptJTree, nil)
    JR.put(this, :jScrollPane1, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :defaultMutableTreeNode, DefaultMutableTreeNode.jnew("Root"))
        
        
        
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
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
    end)
  end


  def jm_updateJTree(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_defaultTreeModel = DefaultTreeModel.jnew(JR.call(this, :jm_getGenericProfileActionScript, []))
        JR.call(JR.call(this, :jm_getActionScriptJTree, []), :jm_setModel, [l_defaultTreeModel])
        JR.call(this, :jm_repaint, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Updated UI", this, "updateJTree"])
    end)
  end


  def jm_getGenericProfileActionScript(this) do
    _ = this
    JR.get(this, :genericProfileActionScript)
  end


  def jm_setGenericProfileActionScript(this, p_genericProfileActionScript) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionScript, p_genericProfileActionScript)
    end)
  end


  def jm_getActionScriptJTree(this) do
    _ = this
    JR.get(this, :actionScriptJTree)
  end


  def jm_setActionScriptJTree(this, p_actionScriptJTree) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :actionScriptJTree, p_actionScriptJTree)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jScrollPane1, JScrollPane.jnew())
        JR.rput(this, :actionScriptJTree, JTree.jnew())
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :actionScriptJTree), :jm_setPreferredSize, [Dimension.jnew(500, 500)])
        JR.call(JR.get(this, :actionScriptJTree), :jm_addMouseListener, [GenericProfileActionScriptJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jScrollPane1), :jm_setViewportView, [JR.get(this, :actionScriptJTree)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :jScrollPane1)])
    end)
  end


  def jm_actionScriptJTreeMouseReleased(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_button = JR.call(p_evt, :jm_getButton, [])
        if (l_button == J.MouseEvent.jstatic_BUTTON3()) do
            l_treePath = JR.call(JR.call(this, :jm_getActionScriptJTree, []), :jm_getSelectionPath, [])
            if (l_treePath != nil) do
                l_anyType = JR.call(l_treePath, :jm_getLastPathComponent, [])
                if JR.instance_of(l_anyType, CustomTreeNodeInterface) do
                    l_customTreeNodeInterface = l_anyType
                    l_jPopupMenu = JR.call(l_customTreeNodeInterface, :jm_getJPopupMenu, [])
                    JR.call(l_jPopupMenu, :jm_show, [JR.call(p_evt, :jm_getSource, []), JR.call(p_evt, :jm_getX, []), JR.call(p_evt, :jm_getY, [])])
                end
            end
        end
    end)
  end


  def jm_actionScriptJTreeMouseClicked(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


