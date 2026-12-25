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

defmodule ColorAtActionScriptConditionJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setColorAtXJTextField), do: JTextField
  def jparam_type(:jm_setColorAtYJTextField), do: JTextField
  def jparam_type(:jm_setMaxBlueJTextField), do: JTextField
  def jparam_type(:jm_setMaxGreenJTextField), do: JTextField
  def jparam_type(:jm_setMaxRedJTextField), do: JTextField
  def jparam_type(:jm_setMinBlueJTextField), do: JTextField
  def jparam_type(:jm_setMinGreenJTextField), do: JTextField
  def jparam_type(:jm_setMinRedJTextField), do: JTextField
  def jparam_type(:jm_setYJLabel), do: JLabel
  def jparam_type(:jm_setColorAtActionJDialog), do: JDialog
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_colorAtActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :colorAtActionScriptConditionInterface, nil)
    JR.put(this, :blueJLabel, nil)
    JR.put(this, :colorAtActionJButton, nil)
    JR.put(this, :colorAtActionJDialog, nil)
    JR.put(this, :colorAtXJTextField, nil)
    JR.put(this, :colorAtYJTextField, nil)
    JR.put(this, :colorRangeJLabel, nil)
    JR.put(this, :greenJLabel, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :locationJLabel, nil)
    JR.put(this, :maxBlueJTextField, nil)
    JR.put(this, :maxGreenJTextField, nil)
    JR.put(this, :maxJLabel, nil)
    JR.put(this, :maxRedJTextField, nil)
    JR.put(this, :minBlueJTextField, nil)
    JR.put(this, :minGreenJTextField, nil)
    JR.put(this, :minJLabel, nil)
    JR.put(this, :minRedJTextField, nil)
    JR.put(this, :okJButton, nil)
    JR.put(this, :redJLabel, nil)
    JR.put(this, :titleJLabel, nil)
    JR.put(this, :xJLabel, nil)
    JR.put(this, :yJLabel, nil)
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


  def jnew(p_colorAtActionScriptConditionInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_colorAtActionScriptConditionInterface)
    this
  end

  def jinit(this, p_colorAtActionScriptConditionInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :colorAtActionScriptConditionInterface, p_colorAtActionScriptConditionInterface)
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_colorRangeInterface = JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getColorRangeInterface, [])
        JR.call(JR.call(this, :jm_getMinRedJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMinRed, []))])
        JR.call(JR.call(this, :jm_getMaxRedJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMaxRed, []))])
        JR.call(JR.call(this, :jm_getMinGreenJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMinGreen, []))])
        JR.call(JR.call(this, :jm_getMaxGreenJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMaxGreen, []))])
        JR.call(JR.call(this, :jm_getMinBlueJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMinBlue, []))])
        JR.call(JR.call(this, :jm_getMaxBlueJTextField, []), :jm_setText, [JR.str(JR.call(l_colorRangeInterface, :jm_getMaxBlue, []))])
        JR.call(JR.call(this, :jm_getColorAtXJTextField, []), :jm_setText, [JR.str(JR.get(JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getPoint, []), :x))])
        JR.call(JR.call(this, :jm_getColorAtYJTextField, []), :jm_setText, [JR.str(JR.get(JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getPoint, []), :y))])
        JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_colorRangeInterface = JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getColorRangeInterface, [])
        JR.call(l_colorRangeInterface, :jm_setMinRed, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMinRedJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxRed, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMaxRedJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMinGreen, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMinGreenJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxGreen, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMaxGreenJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMinBlue, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMinBlueJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxBlue, [JR.call(JR.box_integer(JR.call(JR.call(this, :jm_getMaxBlueJTextField, []), :jm_getText, []), 32), :jm_intValue, [])])
        l_xString = JR.call(JR.call(this, :jm_getColorAtXJTextField, []), :jm_getText, [])
        if (!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_xString]) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [l_xString])) do
            JR.put(JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getPoint, []), :x, JR.parse_integer(l_xString, 10, 32))
        end
        l_yString = JR.call(JR.call(this, :jm_getColorAtYJTextField, []), :jm_getText, [])
        if (!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_yString]) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [l_yString])) do
            JR.put(JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_getPoint, []), :y, JR.parse_integer(l_xString, 10, 32))
        end
        JR.call(JR.get(this, :colorAtActionScriptConditionInterface), :jm_log, [])
    end)
  end


  def jm_getColorAtXJTextField(this) do
    _ = this
    JR.get(this, :colorAtXJTextField)
  end


  def jm_setColorAtXJTextField(this, p_colorAtXJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAtXJTextField, p_colorAtXJTextField)
    end)
  end


  def jm_getColorAtYJTextField(this) do
    _ = this
    JR.get(this, :colorAtYJTextField)
  end


  def jm_setColorAtYJTextField(this, p_colorAtYJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAtYJTextField, p_colorAtYJTextField)
    end)
  end


  def jm_getMaxBlueJTextField(this) do
    _ = this
    JR.get(this, :maxBlueJTextField)
  end


  def jm_setMaxBlueJTextField(this, p_maxBlueJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxBlueJTextField, p_maxBlueJTextField)
    end)
  end


  def jm_getMaxGreenJTextField(this) do
    _ = this
    JR.get(this, :maxGreenJTextField)
  end


  def jm_setMaxGreenJTextField(this, p_maxGreenJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxGreenJTextField, p_maxGreenJTextField)
    end)
  end


  def jm_getMaxRedJTextField(this) do
    _ = this
    JR.get(this, :maxRedJTextField)
  end


  def jm_setMaxRedJTextField(this, p_maxRedJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxRedJTextField, p_maxRedJTextField)
    end)
  end


  def jm_getMinBlueJTextField(this) do
    _ = this
    JR.get(this, :minBlueJTextField)
  end


  def jm_setMinBlueJTextField(this, p_minBlueJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minBlueJTextField, p_minBlueJTextField)
    end)
  end


  def jm_getMinGreenJTextField(this) do
    _ = this
    JR.get(this, :minGreenJTextField)
  end


  def jm_setMinGreenJTextField(this, p_minGreenJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minGreenJTextField, p_minGreenJTextField)
    end)
  end


  def jm_getMinRedJTextField(this) do
    _ = this
    JR.get(this, :minRedJTextField)
  end


  def jm_setMinRedJTextField(this, p_minRedJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minRedJTextField, p_minRedJTextField)
    end)
  end


  def jm_getYJLabel(this) do
    _ = this
    JR.get(this, :yJLabel)
  end


  def jm_setYJLabel(this, p_yJLabel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :yJLabel, p_yJLabel)
    end)
  end


  def jm_getColorAtActionJDialog(this) do
    _ = this
    JR.get(this, :colorAtActionJDialog)
  end


  def jm_setColorAtActionJDialog(this, p_colorAtActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAtActionJDialog, p_colorAtActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAtActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :locationJLabel, JLabel.jnew())
        JR.rput(this, :colorAtXJTextField, JTextField.jnew())
        JR.rput(this, :xJLabel, JLabel.jnew())
        JR.rput(this, :yJLabel, JLabel.jnew())
        JR.rput(this, :colorAtYJTextField, JTextField.jnew())
        JR.rput(this, :colorRangeJLabel, JLabel.jnew())
        JR.rput(this, :redJLabel, JLabel.jnew())
        JR.rput(this, :minJLabel, JLabel.jnew())
        JR.rput(this, :maxJLabel, JLabel.jnew())
        JR.rput(this, :greenJLabel, JLabel.jnew())
        JR.rput(this, :blueJLabel, JLabel.jnew())
        JR.rput(this, :minRedJTextField, JTextField.jnew())
        JR.rput(this, :maxRedJTextField, JTextField.jnew())
        JR.rput(this, :maxGreenJTextField, JTextField.jnew())
        JR.rput(this, :minBlueJTextField, JTextField.jnew())
        JR.rput(this, :maxBlueJTextField, JTextField.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :minGreenJTextField, JTextField.jnew())
        JR.rput(this, :colorAtActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :colorAtActionJDialog), :jm_setMinimumSize, [Dimension.jnew(350, 250)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["              Color At Action Options            "])
        JR.call(JR.get(this, :locationJLabel), :jm_setText, ["Location:"])
        JR.call(JR.get(this, :xJLabel), :jm_setText, ["X:"])
        JR.call(JR.get(this, :yJLabel), :jm_setText, ["Y:"])
        JR.call(JR.get(this, :colorRangeJLabel), :jm_setText, ["Color Range"])
        JR.call(JR.get(this, :redJLabel), :jm_setText, ["Red:"])
        JR.call(JR.get(this, :minJLabel), :jm_setText, ["Minimum"])
        JR.call(JR.get(this, :maxJLabel), :jm_setText, ["Maximum"])
        JR.call(JR.get(this, :greenJLabel), :jm_setText, ["Green:"])
        JR.call(JR.get(this, :blueJLabel), :jm_setText, ["Blue:"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [ColorAtActionScriptConditionJPanel_Anon_initComponents_1.jnew(this)])
        l_colorAtActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :colorAtActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :colorAtActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_colorAtActionJDialogLayout])
        JR.call(l_colorAtActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :okJButton)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :blueJLabel)]), :jm_addComponent, [JR.get(this, :greenJLabel)]), :jm_addComponent, [JR.get(this, :redJLabel)]), :jm_addComponent, [JR.get(this, :colorRangeJLabel)])]), :jm_addGap, [29, 29, 29])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :locationJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :xJLabel)]), :jm_addGap, [18, 18, 18])])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :minBlueJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 40, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :minGreenJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 40, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :minJLabel), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :minRedJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 40, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :colorAtXJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 40, J.Short.jstatic_MAX_VALUE()])]), :jm_addGap, [16, 16, 16])])]), :jm_addGap, [6, 6, 6]), :jm_addComponent, [JR.get(this, :yJLabel)]), :jm_addGap, [24, 24, 24]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :maxJLabel), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [1, 1, 1]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addComponent, [JR.get(this, :maxBlueJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :maxRedJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 43, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :maxGreenJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_PREFERRED_SIZE(), 43, GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addComponent, [JR.get(this, :colorAtYJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 44, J.Short.jstatic_MAX_VALUE()])]), :jm_addGap, [22, 22, 22])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addGap, [33, 33, 33])])])])])
        JR.call(l_colorAtActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [15, 15, 15]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :xJLabel)]), :jm_addComponent, [JR.get(this, :locationJLabel)]), :jm_addComponent, [JR.get(this, :colorAtXJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :yJLabel)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :minJLabel)]), :jm_addComponent, [JR.get(this, :colorRangeJLabel)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :minRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :redJLabel)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :greenJLabel)]), :jm_addComponent, [JR.get(this, :minGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :blueJLabel)]), :jm_addComponent, [JR.get(this, :minBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 17, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :okJButton)])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_colorAtActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [14, 14, 14]), :jm_addComponent, [JR.get(this, :colorAtYJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :maxJLabel)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :maxRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :maxGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :maxBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setPreferredSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :colorAtActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :colorAtActionJButton), :jm_addActionListener, [ColorAtActionScriptConditionJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Color At:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 15, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :colorAtActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :colorAtActionJButton)])])])
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_update(this)
        JR.call(JR.call(this, :jm_getColorAtActionJDialog, []), :jm_setVisible, [false])
    end)
  end


  def jm_colorAtActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getColorAtActionJDialog, []), :jm_setVisible, [true])
    end)
  end
end


