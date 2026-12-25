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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

defmodule GenericProfileActionJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGenericProfileAction), do: GenericProfileAction
  def jparam_type(:jm_setGenericProfileActionScriptJPanel), do: GenericProfileActionScriptJPanel
  def jparam_type(:jm_newTimeIntervalJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_newAlwaysJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_newColorAtJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :genericProfileAction, nil)
    JR.put(this, :genericProfileActionScriptJPanel, nil)
    JR.put(this, :blankProfileActionScriptJPanel, nil)
    JR.put(this, :genericProfileActionScriptJScrollPane, nil)
    JR.put(this, :ifJLabel, nil)
    JR.put(this, :newAlwaysJButton, nil)
    JR.put(this, :newColorAtJButton, nil)
    JR.put(this, :newTimeIntervalJButton, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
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


  def jm_updateProfileActionUI(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :blankProfileActionScriptJPanel), :jm_removeAll, [])
        l_genericProfileActionScriptJPanel = GenericProfileActionScriptJPanel.jnew()
        JR.call(JTreeInterfaceFactory.jm_getInstance(), :jm_set, [l_genericProfileActionScriptJPanel])
        JR.call(this, :jm_setGenericProfileActionScriptJPanel, [l_genericProfileActionScriptJPanel])
        JR.call(JR.call(this, :jm_getGenericProfileActionScriptJPanel, []), :jm_setGenericProfileActionScript, [JR.call(JR.call(this, :jm_getGenericProfileAction, []), :jm_getGenericProfileActionScript, [])])
        JR.call(JR.call(this, :jm_getGenericProfileActionScriptJPanel, []), :jm_updateJTree, [])
        l_layout = JR.call(JR.get(this, :blankProfileActionScriptJPanel), :jm_getLayout, [])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 395, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(this, :jm_getGenericProfileActionScriptJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 256, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(this, :jm_getGenericProfileActionScriptJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Updated UI", this, "updateUI"])
    end)
  end


  def jm_getGenericProfileAction(this) do
    _ = this
    JR.get(this, :genericProfileAction)
  end


  def jm_setGenericProfileAction(this, p_genericProfileAction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileAction, p_genericProfileAction)
    end)
  end


  def jm_getGenericProfileActionScriptJPanel(this) do
    _ = this
    JR.get(this, :genericProfileActionScriptJPanel)
  end


  def jm_setGenericProfileActionScriptJPanel(this, p_genericProfileActionScriptJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionScriptJPanel, p_genericProfileActionScriptJPanel)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionScriptJScrollPane, JScrollPane.jnew())
        JR.rput(this, :blankProfileActionScriptJPanel, JPanel.jnew())
        JR.rput(this, :ifJLabel, JLabel.jnew())
        JR.rput(this, :newColorAtJButton, JButton.jnew())
        JR.rput(this, :newTimeIntervalJButton, JButton.jnew())
        JR.rput(this, :newAlwaysJButton, JButton.jnew())
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(440, 275)])
        JR.implicit(this, __MODULE__, :jm_setPreferredSize, [Dimension.jnew(440, 275)])
        JR.call(JR.get(this, :genericProfileActionScriptJScrollPane), :jm_setPreferredSize, [Dimension.jnew(474, 270)])
        JR.call(JR.get(this, :blankProfileActionScriptJPanel), :jm_setMinimumSize, [Dimension.jnew(400, 200)])
        l_blankProfileActionScriptJPanelLayout = GroupLayout.jnew(JR.get(this, :blankProfileActionScriptJPanel))
        JR.call(JR.get(this, :blankProfileActionScriptJPanel), :jm_setLayout, [l_blankProfileActionScriptJPanelLayout])
        JR.call(l_blankProfileActionScriptJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_blankProfileActionScriptJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 9996, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_blankProfileActionScriptJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_blankProfileActionScriptJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 9967, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :genericProfileActionScriptJScrollPane), :jm_setViewportView, [JR.get(this, :blankProfileActionScriptJPanel)])
        JR.call(JR.get(this, :ifJLabel), :jm_setText, ["Conditions:"])
        JR.call(JR.get(this, :newColorAtJButton), :jm_setText, ["Color Range At"])
        JR.call(JR.get(this, :newColorAtJButton), :jm_addActionListener, [GenericProfileActionJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :newTimeIntervalJButton), :jm_setText, ["Time Interval"])
        JR.call(JR.get(this, :newTimeIntervalJButton), :jm_addActionListener, [GenericProfileActionJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :newAlwaysJButton), :jm_setText, ["Always On/Off"])
        JR.call(JR.get(this, :newAlwaysJButton), :jm_addActionListener, [GenericProfileActionJPanel_Anon_initComponents_3.jnew(this)])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :ifJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :newColorAtJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :newTimeIntervalJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :newAlwaysJButton)]), :jm_addContainerGap, [61, J.Short.jstatic_MAX_VALUE()])]), :jm_addComponent, [JR.get(this, :genericProfileActionScriptJScrollPane), GroupLayout.jstatic_DEFAULT_SIZE(), 440, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :ifJLabel), GroupLayout.jstatic_PREFERRED_SIZE(), 14, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :newColorAtJButton)]), :jm_addComponent, [JR.get(this, :newTimeIntervalJButton)]), :jm_addComponent, [JR.get(this, :newAlwaysJButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :genericProfileActionScriptJScrollPane), GroupLayout.jstatic_DEFAULT_SIZE(), 246, J.Short.jstatic_MAX_VALUE()])])])
    end)
  end


  def jm_newTimeIntervalJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed"])
        JR.call(JR.call(JR.call(this, :jm_getGenericProfileAction, []), :jm_getGenericProfileActionScript, []), :jm_addCondition, [TimeIntervalActionScriptCondition.jnew()])
        JR.call(this, :jm_updateProfileActionUI, [])
    end)
  end


  def jm_newAlwaysJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed"])
        JR.call(JR.call(JR.call(this, :jm_getGenericProfileAction, []), :jm_getGenericProfileActionScript, []), :jm_addCondition, [AlwaysActionScriptCondition.jnew()])
        JR.call(this, :jm_updateProfileActionUI, [])
    end)
  end


  def jm_newColorAtJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["New Color At Action Condition", this, "newColorAtJButtonActionPerformed"])
        JR.call(JR.call(JR.call(this, :jm_getGenericProfileAction, []), :jm_getGenericProfileActionScript, []), :jm_addCondition, [ColorAtActionScriptCondition.jnew()])
        JR.call(this, :jm_updateProfileActionUI, [])
    end)
  end
end


