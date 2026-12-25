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
# package org.allbinary.input.automation.actions.script.condition

defmodule TimeIntervalActionScriptConditionJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTimeIntervalJTextField), do: JTextField
  def jparam_type(:jm_setTimeIntervalActionJDialog), do: JDialog
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_timeIntervalActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :timeIntervalActionScriptConditionInterface, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :okJButton, nil)
    JR.put(this, :timeIntervalActionJButton, nil)
    JR.put(this, :timeIntervalActionJDialog, nil)
    JR.put(this, :timeIntervalJTextField, nil)
    JR.put(this, :titleJLabel, nil)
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


  def jnew(p_timeIntervalActionScriptConditionInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_timeIntervalActionScriptConditionInterface)
    this
  end

  def jinit(this, p_timeIntervalActionScriptConditionInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :timeIntervalActionScriptConditionInterface, p_timeIntervalActionScriptConditionInterface)
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getTimeIntervalJTextField, []), :jm_setText, [JR.str(JR.get(JR.call(JR.get(this, :timeIntervalActionScriptConditionInterface), :jm_getTimeDelayHelper, []), :delay))])
        JR.call(JR.get(this, :timeIntervalActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.call(JR.get(this, :timeIntervalActionScriptConditionInterface), :jm_getTimeDelayHelper, []), :delay, JR.box_integer(JR.call(JR.call(this, :jm_getTimeIntervalJTextField, []), :jm_getText, []), 32))
        JR.call(JR.get(this, :timeIntervalActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_getTimeIntervalJTextField(this) do
    _ = this
    JR.get(this, :timeIntervalJTextField)
  end


  def jm_setTimeIntervalJTextField(this, p_timeIntervalJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeIntervalJTextField, p_timeIntervalJTextField)
    end)
  end


  def jm_getTimeIntervalActionJDialog(this) do
    _ = this
    JR.get(this, :timeIntervalActionJDialog)
  end


  def jm_setTimeIntervalActionJDialog(this, p_timeIntervalActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeIntervalActionJDialog, p_timeIntervalActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeIntervalActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :timeIntervalJTextField, JTextField.jnew())
        JR.rput(this, :timeIntervalActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :timeIntervalActionJDialog), :jm_setMinimumSize, [Dimension.jnew(250, 150)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["Time Interval Condition Options"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Time (ms):"])
        l_timeIntervalActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :timeIntervalActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :timeIntervalActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_timeIntervalActionJDialogLayout])
        JR.call(l_timeIntervalActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [82, 82, 82]), :jm_addComponent, [JR.get(this, :okJButton)])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [32, 32, 32]), :jm_addGroup, [JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addGap, [16, 16, 16]), :jm_addComponent, [JR.get(this, :timeIntervalJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 85, J.Short.jstatic_MAX_VALUE()])]), :jm_addComponent, [JR.get(this, :titleJLabel)])])])]), :jm_addContainerGap, [36, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_timeIntervalActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addGap, [20, 20, 20]), :jm_addGroup, [JR.call(JR.call(JR.call(l_timeIntervalActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :timeIntervalJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGap, [15, 15, 15]), :jm_addComponent, [JR.get(this, :okJButton)]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :timeIntervalActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :timeIntervalActionJButton), :jm_addActionListener, [TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Time Interval:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :timeIntervalActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :timeIntervalActionJButton)])])])
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_update(this)
        JR.call(JR.call(this, :jm_getTimeIntervalActionJDialog, []), :jm_setVisible, [false])
    end)
  end


  def jm_timeIntervalActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getTimeIntervalActionJDialog, []), :jm_setVisible, [true])
    end)
  end
end


