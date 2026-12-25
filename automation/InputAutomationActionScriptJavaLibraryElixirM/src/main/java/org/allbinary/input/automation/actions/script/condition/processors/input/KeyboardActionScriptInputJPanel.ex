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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule KeyboardActionScriptInputJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setKeyActionJDialog), do: JDialog
  def jparam_type(:jm_prependText), do: J.Integer
  def jparam_type(:jm_keyIntegerJComboBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_sequenceJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_simultaneousJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_keyNameJComboBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_keyActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_normalJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_releaseJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_pressJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :keyActionScriptInputInterface, nil)
    JR.put(this, :addKeyJLabel, nil)
    JR.put(this, :delayBetweenJLabel, nil)
    JR.put(this, :delayJTextField, nil)
    JR.put(this, :holdTimeJLabel, nil)
    JR.put(this, :inputAutomationTypeJComboBox, nil)
    JR.put(this, :inputTypeJLabel, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :keyActionJButton, nil)
    JR.put(this, :keyActionJDialog, nil)
    JR.put(this, :keyIntegerJComboBox, nil)
    JR.put(this, :keyNameJComboBox, nil)
    JR.put(this, :normalJRadioButton, nil)
    JR.put(this, :okJButton, nil)
    JR.put(this, :pressJRadioButton, nil)
    JR.put(this, :releaseJRadioButton, nil)
    JR.put(this, :sequenceJRadioButton, nil)
    JR.put(this, :simultaneousJRadioButton, nil)
    JR.put(this, :testJLabel, nil)
    JR.put(this, :textJTextField, nil)
    JR.put(this, :timeJTextField, nil)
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


  def jnew(p_keyActionScriptInputInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keyActionScriptInputInterface)
    this
  end

  def jinit(this, p_keyActionScriptInputInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :keyActionScriptInputInterface, p_keyActionScriptInputInterface)
        l_defaultComboBoxModel = DefaultComboBoxModel.jnew()
        JR.call(l_defaultComboBoxModel, :jm_addElement, [TempInputRobotNames.jstatic_DX_NAME()])
        JR.call(l_defaultComboBoxModel, :jm_addElement, [InputRobot.jstatic_NAME()])
        JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_setModel, [l_defaultComboBoxModel])
        JR.call(JR.get(this, :keyNameJComboBox), :jm_setModel, [KeyNameDefaultComboBoxModelFactory.jm_getInstance()])
        JR.call(JR.get(this, :keyIntegerJComboBox), :jm_setModel, [KeyCharDefaultComboBoxModelFactory.jm_getInstance()])
        if JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_isNormal, []) do
            JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [true])
            JR.call(JR.get(this, :pressJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :releaseJRadioButton), :jm_setSelected, [false])
        else
            if JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_isPress, []) do
            JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :pressJRadioButton), :jm_setSelected, [true])
            JR.call(JR.get(this, :releaseJRadioButton), :jm_setSelected, [false])
        else
            if JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_isRelease, []) do
            JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :pressJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :releaseJRadioButton), :jm_setSelected, [true])
        end
        end
        end
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputTypeComboBoxModel = JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_getModel, [])
        JR.call(l_inputTypeComboBoxModel, :jm_setSelectedItem, [JR.call(JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_getInputRobotInterface, []), :jm_getName, [])])
        JR.call(JR.get(this, :textJTextField), :jm_setText, [JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_getText, [])])
        JR.call(JR.get(this, :delayJTextField), :jm_setText, [JR.str(JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_getDelayBetweenKeys, []))])
        JR.call(JR.get(this, :timeJTextField), :jm_setText, [JR.str(JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_getTime, []))])
        JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_log, [])
    end)
  end


  def jm_updateInputType(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_comboBoxModel = JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_getModel, [])
        l_selectedItem = JR.call(l_comboBoxModel, :jm_getSelectedItem, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_selectedItem]) do
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setInputRobotInterface, [JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [l_selectedItem])])
        end
    end)
  end


  def jm_getSelectedKey(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_comboBoxModel = JR.call(JR.get(this, :keyNameJComboBox), :jm_getModel, [])
        l_selectedItem = JR.call(l_comboBoxModel, :jm_getSelectedItem, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_selectedItem]) do
            throw({:jreturn, JR.call(KeySingletonFactory.jm_getHashtable(), :jm_get, [l_selectedItem])})
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_updateKeys(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_text = JR.call(JR.get(this, :textJTextField), :jm_getText, [])
        JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setText, [l_text])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateInputType(this)
        __MODULE__.jm_updateKeys(this)
        JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setTime, [JR.call(JR.box_integer(JR.call(JR.get(this, :timeJTextField), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_log, [])
    end)
  end


  def jm_getKeyActionJDialog(this) do
    _ = this
    JR.get(this, :keyActionJDialog)
  end


  def jm_setKeyActionJDialog(this, p_keyActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :keyActionJDialog, p_keyActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :keyActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :addKeyJLabel, JLabel.jnew())
        JR.rput(this, :keyNameJComboBox, JComboBox.jnew())
        JR.rput(this, :timeJTextField, JTextField.jnew())
        JR.rput(this, :holdTimeJLabel, JLabel.jnew())
        JR.rput(this, :inputAutomationTypeJComboBox, JComboBox.jnew())
        JR.rput(this, :inputTypeJLabel, JLabel.jnew())
        JR.rput(this, :delayJTextField, JTextField.jnew())
        JR.rput(this, :delayBetweenJLabel, JLabel.jnew())
        JR.rput(this, :testJLabel, JLabel.jnew())
        JR.rput(this, :textJTextField, JTextField.jnew())
        JR.rput(this, :pressJRadioButton, JRadioButton.jnew())
        JR.rput(this, :releaseJRadioButton, JRadioButton.jnew())
        JR.rput(this, :normalJRadioButton, JRadioButton.jnew())
        JR.rput(this, :simultaneousJRadioButton, JRadioButton.jnew())
        JR.rput(this, :sequenceJRadioButton, JRadioButton.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :keyIntegerJComboBox, JComboBox.jnew())
        JR.rput(this, :keyActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :keyActionJDialog), :jm_setMinimumSize, [Dimension.jnew(255, 280)])
        JR.call(JR.get(this, :titleJLabel), :jm_setHorizontalAlignment, [SwingConstants.jstatic_CENTER()])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["Keyboard Input Options"])
        JR.call(JR.get(this, :addKeyJLabel), :jm_setText, ["Add Key:"])
        JR.call(JR.get(this, :keyNameJComboBox), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :timeJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :holdTimeJLabel), :jm_setText, ["Hold Time (ms):"])
        JR.call(JR.get(this, :inputTypeJLabel), :jm_setText, ["Input Type:"])
        JR.call(JR.get(this, :delayJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :delayBetweenJLabel), :jm_setText, ["Delay Between Keys (ms):"])
        JR.call(JR.get(this, :testJLabel), :jm_setText, ["Text:"])
        JR.call(JR.get(this, :textJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :pressJRadioButton), :jm_setText, ["Press"])
        JR.call(JR.get(this, :pressJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :pressJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :pressJRadioButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :releaseJRadioButton), :jm_setText, ["Release"])
        JR.call(JR.get(this, :releaseJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :releaseJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :releaseJRadioButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [true])
        JR.call(JR.get(this, :normalJRadioButton), :jm_setText, ["Normal"])
        JR.call(JR.get(this, :normalJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :normalJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :normalJRadioButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :simultaneousJRadioButton), :jm_setSelected, [true])
        JR.call(JR.get(this, :simultaneousJRadioButton), :jm_setText, ["Simultaneous"])
        JR.call(JR.get(this, :simultaneousJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :simultaneousJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :simultaneousJRadioButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :sequenceJRadioButton), :jm_setText, ["Sequence"])
        JR.call(JR.get(this, :sequenceJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :sequenceJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :sequenceJRadioButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_setHorizontalTextPosition, [SwingConstants.jstatic_CENTER()])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :jPanel1), :jm_add, [JR.get(this, :okJButton)])
        JR.call(JR.get(this, :keyIntegerJComboBox), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_8.jnew(this)])
        l_keyActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :keyActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :keyActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_keyActionJDialogLayout])
        JR.call(l_keyActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addComponent, [JR.get(this, :addKeyJLabel), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :inputTypeJLabel), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), 0, 148, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :textJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 148, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :keyNameJComboBox), 0, 101, J.Short.jstatic_MAX_VALUE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :keyIntegerJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()])])])]), :jm_addComponent, [JR.get(this, :testJLabel), GroupLayout.jstatic_PREFERRED_SIZE(), 60, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :normalJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :pressJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :releaseJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 48, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :holdTimeJLabel)]), :jm_addGap, [22, 22, 22]), :jm_addComponent, [JR.get(this, :timeJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 113, J.Short.jstatic_MAX_VALUE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :delayBetweenJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 15, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :delayJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 68, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :simultaneousJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :sequenceJRadioButton)])])]), :jm_addContainerGap, [])]), :jm_addComponent, [JR.get(this, :titleJLabel), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 229, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), 229, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_keyActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :inputTypeJLabel)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :addKeyJLabel)]), :jm_addComponent, [JR.get(this, :keyIntegerJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :keyNameJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :testJLabel)]), :jm_addComponent, [JR.get(this, :textJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :pressJRadioButton)]), :jm_addComponent, [JR.get(this, :normalJRadioButton)]), :jm_addComponent, [JR.get(this, :releaseJRadioButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :holdTimeJLabel)]), :jm_addComponent, [JR.get(this, :timeJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :delayBetweenJLabel)]), :jm_addComponent, [JR.get(this, :delayJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_keyActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :simultaneousJRadioButton)]), :jm_addComponent, [JR.get(this, :sequenceJRadioButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :keyActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :keyActionJButton), :jm_addActionListener, [KeyboardActionScriptInputJPanel_Anon_initComponents_9.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Key:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 49, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :keyActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :keyActionJButton)])])])
    end)
  end


  def jm_prependText(this, p_integer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_integer != nil) do
            l_newKey = "&\#" <> JR.str(JR.call(p_integer, :jm_toString, [])) <> ";"
            JR.call(JR.get(this, :textJTextField), :jm_setText, [JR.str(l_newKey) <> JR.str(JR.call(JR.get(this, :textJTextField), :jm_getText, []))])
        end
    end)
  end


  def jm_keyIntegerJComboBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :keyIntegerJComboBox), :jm_getSelectedIndex, [])
        JR.call(JR.get(this, :keyNameJComboBox), :jm_setSelectedIndex, [JR.call(JR.get(this, :keyIntegerJComboBox), :jm_getSelectedIndex, [])])
    end)
  end


  def jm_sequenceJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :sequenceJRadioButton), :jm_isSelected, []) do
            JR.call(JR.get(this, :delayJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ONE)])
            JR.call(JR.get(this, :simultaneousJRadioButton), :jm_setSelected, [false])
        end
    end)
  end


  def jm_simultaneousJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :simultaneousJRadioButton), :jm_isSelected, []) do
            JR.call(JR.get(this, :delayJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
            JR.call(JR.get(this, :sequenceJRadioButton), :jm_setSelected, [false])
        end
    end)
  end


  def jm_keyNameJComboBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_integer = __MODULE__.jm_getSelectedKey(this)
        __MODULE__.jm_prependText(this, l_integer)
        JR.call(JR.get(this, :keyIntegerJComboBox), :jm_setSelectedIndex, [JR.call(JR.get(this, :keyNameJComboBox), :jm_getSelectedIndex, [])])
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_update(this)
            JR.call(JR.call(this, :jm_getKeyActionJDialog, []), :jm_setVisible, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "okButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_keyActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getKeyActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_normalJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :normalJRadioButton), :jm_isSelected, []) do
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setNormal, [])
            JR.call(JR.get(this, :pressJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :releaseJRadioButton), :jm_setSelected, [false])
        end
    end)
  end


  def jm_releaseJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :releaseJRadioButton), :jm_isSelected, []) do
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setRelease, [true])
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setPress, [false])
            JR.call(JR.get(this, :pressJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [false])
        end
    end)
  end


  def jm_pressJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :pressJRadioButton), :jm_isSelected, []) do
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setPress, [true])
            JR.call(JR.get(this, :keyActionScriptInputInterface), :jm_setRelease, [false])
            JR.call(JR.get(this, :releaseJRadioButton), :jm_setSelected, [false])
            JR.call(JR.get(this, :normalJRadioButton), :jm_setSelected, [false])
        end
    end)
  end
end


