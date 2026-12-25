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

defmodule ActionScriptItemJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setNewActionScriptInputJPanel), do: JPanel
  def jparam_type(:jm_setRemoveJPanel), do: JPanel
  def jparam_type(:jm_setScriptItemJPanel), do: JPanel
  def jparam_type(:jm_setNewActionScriptConditionJPanel), do: JPanel
  def jparam_type(:jm_setChildActionScriptConditionJPanel), do: JPanel
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :childActionScriptConditionJPanel, nil)
    JR.put(this, :newActionScriptConditionJPanel, nil)
    JR.put(this, :newActionScriptInputJPanel, nil)
    JR.put(this, :removeJPanel, nil)
    JR.put(this, :scriptItemJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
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
        __MODULE__.jm_initComponents(this)
    end)
  end


  def jm_getNewActionScriptInputJPanel(this) do
    _ = this
    JR.get(this, :newActionScriptInputJPanel)
  end


  def jm_setNewActionScriptInputJPanel(this, p_newActionScriptInputJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newActionScriptInputJPanel, p_newActionScriptInputJPanel)
    end)
  end


  def jm_getRemoveJPanel(this) do
    _ = this
    JR.get(this, :removeJPanel)
  end


  def jm_setRemoveJPanel(this, p_removeJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :removeJPanel, p_removeJPanel)
    end)
  end


  def jm_getScriptItemJPanel(this) do
    _ = this
    JR.get(this, :scriptItemJPanel)
  end


  def jm_setScriptItemJPanel(this, p_scriptItemJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scriptItemJPanel, p_scriptItemJPanel)
    end)
  end


  def jm_getNewActionScriptConditionJPanel(this) do
    _ = this
    JR.get(this, :newActionScriptConditionJPanel)
  end


  def jm_setNewActionScriptConditionJPanel(this, p_newActionScriptConditionJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newActionScriptConditionJPanel, p_newActionScriptConditionJPanel)
    end)
  end


  def jm_getChildActionScriptConditionJPanel(this) do
    _ = this
    JR.get(this, :childActionScriptConditionJPanel)
  end


  def jm_setChildActionScriptConditionJPanel(this, p_childActionScriptConditionJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :childActionScriptConditionJPanel, p_childActionScriptConditionJPanel)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newActionScriptInputJPanel, JPanel.jnew())
        JR.rput(this, :childActionScriptConditionJPanel, JPanel.jnew())
        JR.rput(this, :newActionScriptConditionJPanel, JPanel.jnew())
        JR.rput(this, :scriptItemJPanel, JPanel.jnew())
        JR.rput(this, :removeJPanel, JPanel.jnew())
        JR.call(JR.get(this, :newActionScriptInputJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        l_childActionScriptConditionJPanelLayout = GroupLayout.jnew(JR.get(this, :childActionScriptConditionJPanel))
        JR.call(JR.get(this, :childActionScriptConditionJPanel), :jm_setLayout, [l_childActionScriptConditionJPanelLayout])
        JR.call(l_childActionScriptConditionJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_childActionScriptConditionJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 229, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_childActionScriptConditionJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_childActionScriptConditionJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 8, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :newActionScriptConditionJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :scriptItemJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(JR.get(this, :removeJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(JR.get(this, :removeJPanel), :jm_setMinimumSize, [Dimension.jnew(30, 20)])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :scriptItemJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), 167, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :removeJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), 56, J.Short.jstatic_MAX_VALUE()])]), :jm_addComponent, [JR.get(this, :newActionScriptInputJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), 229, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :newActionScriptConditionJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), 229, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :childActionScriptConditionJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :scriptItemJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), 31, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :removeJPanel), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 31, J.Short.jstatic_MAX_VALUE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :childActionScriptConditionJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :newActionScriptConditionJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), 28, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :newActionScriptInputJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), 30, GroupLayout.jstatic_PREFERRED_SIZE()])])])
    end)
  end
end


