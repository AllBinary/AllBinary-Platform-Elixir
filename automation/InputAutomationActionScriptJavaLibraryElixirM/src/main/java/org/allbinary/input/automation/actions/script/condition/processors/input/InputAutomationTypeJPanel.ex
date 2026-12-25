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

defmodule InputAutomationTypeJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputAutomationTypeJComboBox), do: JComboBox
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputAutomationTypeJComboBox, nil)
    JR.put(this, :jLabel1, nil)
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


  def jm_getInputAutomationTypeJComboBox(this) do
    _ = this
    JR.get(this, :inputAutomationTypeJComboBox)
  end


  def jm_setInputAutomationTypeJComboBox(this, p_inputAutomationTypeJComboBox) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationTypeJComboBox, p_inputAutomationTypeJComboBox)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationTypeJComboBox, JComboBox.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :inputAutomationTypeJComboBox), :jm_setModel, [DefaultComboBoxModel.jnew(JR.afrom(["DirectX", "DirectX 8", "Low Level", "Java Robot"]))])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Input Type:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), 0, 98, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :inputAutomationTypeJComboBox), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])])
    end)
  end
end


