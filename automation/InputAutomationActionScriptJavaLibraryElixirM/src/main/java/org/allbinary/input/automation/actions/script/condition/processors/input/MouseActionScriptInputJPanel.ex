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

defmodule MouseActionScriptInputJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMouseActionJDialog), do: JDialog
  def jparam_type(:jm_button2JCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_mouseActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :mouseActionScriptInputInterface, nil)
    JR.put(this, :button1JCheckBox, nil)
    JR.put(this, :button2JCheckBox, nil)
    JR.put(this, :inputAutomationTypeJComboBox, nil)
    JR.put(this, :inputTypeJLabel, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLabel3, nil)
    JR.put(this, :jLabel4, nil)
    JR.put(this, :jLabel5, nil)
    JR.put(this, :jLabel6, nil)
    JR.put(this, :mouseActionJButton, nil)
    JR.put(this, :mouseActionJDialog, nil)
    JR.put(this, :mouseDelayJTextField, nil)
    JR.put(this, :mouseXJTextField, nil)
    JR.put(this, :mouseYJTextField, nil)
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


  def jnew(p_mouseActionScriptInputInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_mouseActionScriptInputInterface)
    this
  end

  def jinit(this, p_mouseActionScriptInputInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_mouseActionScriptInputInterface), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :mouseActionScriptInputInterface, p_mouseActionScriptInputInterface)
        l_defaultComboBoxModel = DefaultComboBoxModel.jnew()
        JR.call(l_defaultComboBoxModel, :jm_addElement, [TempInputRobotNames.jstatic_LOW_NAME()])
        JR.call(l_defaultComboBoxModel, :jm_addElement, [TempInputRobotNames.jstatic_SYS_NAME()])
        JR.call(l_defaultComboBoxModel, :jm_addElement, [InputRobot.jstatic_NAME()])
        JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_setModel, [l_defaultComboBoxModel])
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputTypeComboBoxModel = JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_getModel, [])
        JR.call(l_inputTypeComboBoxModel, :jm_setSelectedItem, [JR.call(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getInputRobotInterface, []), :jm_getName, [])])
        if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())) != 0) do
            JR.call(JR.get(this, :button1JCheckBox), :jm_setSelected, [true])
        else
            JR.call(JR.get(this, :button1JCheckBox), :jm_setSelected, [false])
        end
        if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())) != 0) do
            JR.call(JR.get(this, :button2JCheckBox), :jm_setSelected, [true])
        else
            JR.call(JR.get(this, :button2JCheckBox), :jm_setSelected, [false])
        end
        JR.call(JR.get(this, :mouseDelayJTextField), :jm_setText, [JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getTime, []))])
        JR.call(JR.get(this, :mouseXJTextField), :jm_setText, [JR.str(JR.get(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getPoint, []), :x))])
        JR.call(JR.get(this, :mouseYJTextField), :jm_setText, [JR.str(JR.get(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getPoint, []), :y))])
        JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_log, [])
    end)
  end


  def jm_updateInputType(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_comboBoxModel = JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_getModel, [])
        l_selectedItem = JR.call(l_comboBoxModel, :jm_getSelectedItem, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_selectedItem]) do
            JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setInputRobotInterface, [JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [l_selectedItem])])
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateInputType(this)
        JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setTime, [JR.box_integer(JR.call(JR.get(this, :mouseDelayJTextField), :jm_getText, []), 32)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Button State: " <> JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, [])), this, "update"])
        if JR.call(JR.get(this, :button1JCheckBox), :jm_isSelected, []) do
            if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())) == 0) do
                JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setButtonClicks, [JR.bit_or(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Button 1 Selected: " <> JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, [])), this, "update"])
            end
        else
            if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())) != 0) do
                JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setButtonClicks, [JR.xor(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Button 1 Deselected: " <> JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, [])), this, "update"])
            end
        end
        if JR.call(JR.get(this, :button2JCheckBox), :jm_isSelected, []) do
            if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())) == 0) do
                JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setButtonClicks, [JR.bit_or(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Button 2 Selected: " <> JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, [])), this, "update"])
            end
        else
            if ((JR.bit_and(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())) != 0) do
                JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_setButtonClicks, [JR.xor(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Button 2 Deselected: " <> JR.str(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getButtonClicks, [])), this, "update"])
            end
        end
        l_mouseXString = JR.call(JR.get(this, :mouseXJTextField), :jm_getText, [])
        if (!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_mouseXString]) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [l_mouseXString])) do
            JR.put(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getPoint, []), :x, JR.parse_integer(l_mouseXString, 10, 32))
        end
        l_mouseYString = JR.call(JR.get(this, :mouseYJTextField), :jm_getText, [])
        if (!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_mouseYString]) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [l_mouseYString])) do
            JR.put(JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_getPoint, []), :y, JR.parse_integer(l_mouseYString, 10, 32))
        end
        JR.call(JR.get(this, :mouseActionScriptInputInterface), :jm_log, [])
    end)
  end


  def jm_getMouseActionJDialog(this) do
    _ = this
    JR.get(this, :mouseActionJDialog)
  end


  def jm_setMouseActionJDialog(this, p_mouseActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mouseActionJDialog, p_mouseActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mouseActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :jLabel3, JLabel.jnew())
        JR.rput(this, :button1JCheckBox, JCheckBox.jnew())
        JR.rput(this, :button2JCheckBox, JCheckBox.jnew())
        JR.rput(this, :jLabel4, JLabel.jnew())
        JR.rput(this, :mouseXJTextField, JTextField.jnew())
        JR.rput(this, :jLabel5, JLabel.jnew())
        JR.rput(this, :mouseYJTextField, JTextField.jnew())
        JR.rput(this, :inputTypeJLabel, JLabel.jnew())
        JR.rput(this, :inputAutomationTypeJComboBox, JComboBox.jnew())
        JR.rput(this, :jLabel6, JLabel.jnew())
        JR.rput(this, :mouseDelayJTextField, JTextField.jnew())
        JR.rput(this, :mouseActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :mouseActionJDialog), :jm_setMinimumSize, [Dimension.jnew(275, 185)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["Mouse Input Options"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [MouseActionScriptInputJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Buttons:"])
        JR.call(JR.get(this, :jLabel3), :jm_setText, ["Move To:"])
        JR.call(JR.get(this, :button1JCheckBox), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ONE)])
        JR.call(JR.get(this, :button1JCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :button1JCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :button2JCheckBox), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :TWO)])
        JR.call(JR.get(this, :button2JCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :button2JCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :button2JCheckBox), :jm_addActionListener, [MouseActionScriptInputJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :jLabel4), :jm_setText, ["x:"])
        JR.call(JR.get(this, :mouseXJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :jLabel5), :jm_setText, ["y:"])
        JR.call(JR.get(this, :mouseYJTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :inputTypeJLabel), :jm_setText, ["Input Type:"])
        JR.call(JR.get(this, :jLabel6), :jm_setText, ["Delay:"])
        JR.call(JR.get(this, :mouseDelayJTextField), :jm_setText, ["100"])
        l_mouseActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :mouseActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :mouseActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_mouseActionJDialogLayout])
        JR.call(l_mouseActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :inputTypeJLabel)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addGap, [25, 25, 25])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addComponent, [JR.get(this, :jLabel6)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)])])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :mouseDelayJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 154, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addGap, [45, 45, 45])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), 0, 154, J.Short.jstatic_MAX_VALUE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :button1JCheckBox)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :button2JCheckBox)])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :okJButton)])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 5, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :mouseXJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 59, GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :mouseYJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 62, J.Short.jstatic_MAX_VALUE()])])])])]), :jm_addContainerGap, [])])])
        JR.call(l_mouseActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :inputTypeJLabel)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel2), GroupLayout.jstatic_PREFERRED_SIZE(), 15, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :button1JCheckBox)]), :jm_addComponent, [JR.get(this, :button2JCheckBox)])])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addComponent, [JR.get(this, :mouseDelayJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_mouseActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addComponent, [JR.get(this, :mouseYJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :mouseXJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :okJButton)]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :mouseActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :mouseActionJButton), :jm_addActionListener, [MouseActionScriptInputJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Mouse:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 36, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :mouseActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :mouseActionJButton)])])])
    end)
  end


  def jm_button2JCheckBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_update(this)
            JR.call(JR.call(this, :jm_getMouseActionJDialog, []), :jm_setVisible, [false])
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


  def jm_mouseActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getMouseActionJDialog, []), :jm_setVisible, [true])
    end)
  end
end


