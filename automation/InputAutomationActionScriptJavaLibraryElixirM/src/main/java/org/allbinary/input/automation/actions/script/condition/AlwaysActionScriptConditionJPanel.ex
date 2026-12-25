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

defmodule AlwaysActionScriptConditionJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAlwaysActionJDialog), do: JDialog
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_alwaysActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :alwaysActionScriptConditionInterface, nil)
    JR.put(this, :alwaysActionJButton, nil)
    JR.put(this, :alwaysActionJDialog, nil)
    JR.put(this, :alwaysJComboBox, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :okJButton, nil)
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


  def jnew(p_alwaysActionScriptConditionInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_alwaysActionScriptConditionInterface)
    this
  end

  def jinit(this, p_alwaysActionScriptConditionInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :alwaysActionScriptConditionInterface, p_alwaysActionScriptConditionInterface)
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :alwaysActionScriptConditionInterface), :jm_isIsOn, []) do
            JR.call(JR.get(this, :alwaysJComboBox), :jm_setSelectedIndex, [0])
        else
            JR.call(JR.get(this, :alwaysJComboBox), :jm_setSelectedIndex, [1])
        end
        JR.call(JR.get(this, :alwaysActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :alwaysJComboBox), :jm_getSelectedIndex, []) == 0) do
            JR.call(JR.get(this, :alwaysActionScriptConditionInterface), :jm_setIsOn, [true])
        else
            JR.call(JR.get(this, :alwaysActionScriptConditionInterface), :jm_setIsOn, [false])
        end
        JR.call(JR.get(this, :alwaysActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_getAlwaysActionJDialog(this) do
    _ = this
    JR.get(this, :alwaysActionJDialog)
  end


  def jm_setAlwaysActionJDialog(this, p_alwaysActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :alwaysActionJDialog, p_alwaysActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :alwaysActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :alwaysJComboBox, JComboBox.jnew())
        JR.rput(this, :alwaysActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :alwaysActionJDialog), :jm_setMinimumSize, [Dimension.jnew(250, 150)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["Always Condition Options"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [AlwaysActionScriptConditionJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["On:"])
        JR.call(JR.get(this, :alwaysJComboBox), :jm_setModel, [DefaultComboBoxModel.jnew(JR.afrom(["true", "false"]))])
        l_alwaysActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :alwaysActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :alwaysActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_alwaysActionJDialogLayout])
        JR.call(l_alwaysActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [47, 47, 47]), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :alwaysJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addComponent, [JR.get(this, :titleJLabel)])])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [79, 79, 79]), :jm_addComponent, [JR.get(this, :okJButton)])])]), :jm_addContainerGap, [45, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_alwaysActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addGap, [20, 20, 20]), :jm_addGroup, [JR.call(JR.call(JR.call(l_alwaysActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :alwaysJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel2)])]), :jm_addGap, [15, 15, 15]), :jm_addComponent, [JR.get(this, :okJButton)]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :alwaysActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :alwaysActionJButton), :jm_addActionListener, [AlwaysActionScriptConditionJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Always:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 33, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :alwaysActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :alwaysActionJButton)])])])
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_update(this)
        JR.call(JR.call(this, :jm_getAlwaysActionJDialog, []), :jm_setVisible, [false])
    end)
  end


  def jm_alwaysActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getAlwaysActionJDialog, []), :jm_setVisible, [true])
    end)
  end
end


