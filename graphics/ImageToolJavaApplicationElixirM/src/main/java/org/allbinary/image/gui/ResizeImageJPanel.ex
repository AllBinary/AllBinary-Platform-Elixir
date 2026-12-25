# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.gui

defmodule ResizeImageJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [ImageProcessorInputCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageProcessorInput), do: ImageProcessorInput
  def jparam_type(:jm_aboveJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_updateJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_adjustFor16AboveJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_adjustFor16BelowJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageProcessorInput, nil)
    JR.put(this, :aboveJButton, nil)
    JR.put(this, :adjustFor16AboveJButton, nil)
    JR.put(this, :adjustFor16BelowJButton, nil)
    JR.put(this, :floatPercentJTextField, nil)
    JR.put(this, :jComboBox1, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLabel3, nil)
    JR.put(this, :jTextField1, nil)
    JR.put(this, :jTextField2, nil)
    JR.put(this, :updateJButton, nil)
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


  def jnew(p_imageProcessorInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageProcessorInput)
    this
  end

  def jinit(this, p_imageProcessorInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JPanel.jinit(this)
        ResizeImageJPanel.jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :imageProcessorInput, p_imageProcessorInput)
        l_numberStringArray = JR.anew(101, nil)
        JR.aset(l_numberStringArray, 0, JR.str(-1))
        (jloop_n71727 = fn jloop_n71727, l_index ->
          if (l_index < 100) do
            JR.aset(l_numberStringArray, l_index, JR.str(l_index))
            jloop_n71727.(jloop_n71727, JR.int32(l_index + 1))
          end
        end
        jloop_n71727.(jloop_n71727, 1))
        JR.call(JR.get(this, :jComboBox1), :jm_setModel, [DefaultComboBoxModel.jnew(l_numberStringArray)])
        l_araster = JR.call(JR.aget(JR.call(JR.get(this, :imageProcessorInput), :jm_getBufferedImageArray, []), 0), :jm_getAlphaRaster, [])
        if (l_araster == nil) do
            IO.puts(JR.str("there is no Alpha channel!!!!!!!!!"))
        else
            IO.puts(JR.str("Alpha channel found !"))
        end
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ResizeImageJPanel_Anon_process_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ResizeImageJPanel_Anon_update_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_updateFor16Above(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ResizeImageJPanel_Anon_updateFor16Above_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_updateFor16Below(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ResizeImageJPanel_Anon_updateFor16Below_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_getImageProcessorInput(this) do
    _ = this
    JR.get(this, :imageProcessorInput)
  end


  def jm_setImageProcessorInput(this, p_imageProcessorInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageProcessorInput, p_imageProcessorInput)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.rput(this, :jComboBox1, JComboBox.jnew())
        JR.rput(this, :aboveJButton, JButton.jnew())
        JR.rput(this, :jTextField1, JTextField.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :jLabel3, JLabel.jnew())
        JR.rput(this, :jTextField2, JTextField.jnew())
        JR.rput(this, :updateJButton, JButton.jnew())
        JR.rput(this, :floatPercentJTextField, JTextField.jnew())
        JR.rput(this, :adjustFor16AboveJButton, JButton.jnew())
        JR.rput(this, :adjustFor16BelowJButton, JButton.jnew())
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Percent:"])
        JR.call(JR.get(this, :jComboBox1), :jm_setModel, [DefaultComboBoxModel.jnew(JR.afrom(["Item 1", "Item 2", "Item 3", "Item 4"]))])
        JR.call(JR.get(this, :aboveJButton), :jm_setText, ["Process"])
        JR.call(JR.get(this, :aboveJButton), :jm_addActionListener, [ResizeImageJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Width:"])
        JR.call(JR.get(this, :jLabel3), :jm_setText, ["Height:"])
        JR.call(JR.get(this, :updateJButton), :jm_setText, ["Update"])
        JR.call(JR.get(this, :updateJButton), :jm_addActionListener, [ResizeImageJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :floatPercentJTextField), :jm_setText, ["-1.000000"])
        JR.call(JR.get(this, :floatPercentJTextField), :jm_setMinimumSize, [Dimension.jnew(120, 22)])
        JR.call(JR.get(this, :adjustFor16AboveJButton), :jm_setText, ["Adjust for 16 Above"])
        JR.call(JR.get(this, :adjustFor16AboveJButton), :jm_addActionListener, [ResizeImageJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :adjustFor16BelowJButton), :jm_setText, ["Adjust for 16 Below"])
        JR.call(JR.get(this, :adjustFor16BelowJButton), :jm_addActionListener, [ResizeImageJPanel_Anon_initComponents_4.jnew(this)])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :jLabel3)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addComponent, [JR.get(this, :jComboBox1), 0, GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jTextField1)]), :jm_addComponent, [JR.get(this, :jTextField2)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :UNRELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :floatPercentJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :adjustFor16AboveJButton)]), :jm_addComponent, [JR.get(this, :adjustFor16BelowJButton)])]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :updateJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :aboveJButton)]), :jm_addGap, [0, 250, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :jComboBox1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :floatPercentJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jTextField1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :adjustFor16AboveJButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addComponent, [JR.get(this, :jTextField2), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :adjustFor16BelowJButton)])]), :jm_addGap, [18, 18, 18]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :aboveJButton)]), :jm_addComponent, [JR.get(this, :updateJButton)])]), :jm_addContainerGap, [175, J.Short.jstatic_MAX_VALUE()])])])
    end)
  end


  def jm_aboveJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_process, [])
    end)
  end


  def jm_updateJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_adjustFor16AboveJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_updateFor16Above, [])
    end)
  end


  def jm_adjustFor16BelowJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_updateFor16Below, [])
    end)
  end
end


