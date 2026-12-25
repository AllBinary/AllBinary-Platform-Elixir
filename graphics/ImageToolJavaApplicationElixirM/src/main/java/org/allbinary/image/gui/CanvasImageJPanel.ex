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

defmodule CanvasImageJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [ImageProcessedVisitor]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_writeOverOriginalJCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_generateJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_widthReductionTextFieldActionPerformed), do: ActionEvent
  def jparam_type(:jm_widthReductionTextField1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_setImageProcessorInput), do: ImageProcessorInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :imageStrings, nil)
    JR.put(this, :imageProcessorInput, nil)
    JR.put(this, :result, nil)
    JR.put(this, :generateJButton, nil)
    JR.put(this, :heightReductionTextField, nil)
    JR.put(this, :heightReductionTextField1, nil)
    JR.put(this, :jLabel4, nil)
    JR.put(this, :jLabel5, nil)
    JR.put(this, :jLabel6, nil)
    JR.put(this, :jLabel7, nil)
    JR.put(this, :jLabel8, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :jPanel2, nil)
    JR.put(this, :widthReductionTextField, nil)
    JR.put(this, :widthReductionTextField1, nil)
    JR.put(this, :writeOverOriginalJCheckBox, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :imageStrings, ImageStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        CanvasImageJPanel.jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :imageProcessorInput, p_imageProcessorInput)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(CanvasImageJPanel_Anon_process_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :writeOverOriginalJCheckBox, JCheckBox.jnew())
        JR.rput(this, :jPanel1, CanvasImageJPanel_Anon_initComponents_1.jnew(this))
        JR.rput(this, :generateJButton, JButton.jnew())
        JR.rput(this, :jLabel4, JLabel.jnew())
        JR.rput(this, :jPanel2, JPanel.jnew())
        JR.rput(this, :jLabel5, JLabel.jnew())
        JR.rput(this, :widthReductionTextField, JTextField.jnew())
        JR.rput(this, :jLabel6, JLabel.jnew())
        JR.rput(this, :heightReductionTextField, JTextField.jnew())
        JR.rput(this, :widthReductionTextField1, JTextField.jnew())
        JR.rput(this, :jLabel7, JLabel.jnew())
        JR.rput(this, :jLabel8, JLabel.jnew())
        JR.rput(this, :heightReductionTextField1, JTextField.jnew())
        JR.call(JR.get(this, :writeOverOriginalJCheckBox), :jm_setSelected, [true])
        JR.call(JR.get(this, :writeOverOriginalJCheckBox), :jm_setText, ["Write Over Original"])
        JR.call(JR.get(this, :writeOverOriginalJCheckBox), :jm_addActionListener, [CanvasImageJPanel_Anon_initComponents_2.jnew(this)])
        l_jPanel1Layout = GroupLayout.jnew(JR.get(this, :jPanel1))
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [l_jPanel1Layout])
        JR.call(l_jPanel1Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 0, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_jPanel1Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 196, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :generateJButton), :jm_setText, ["Generate"])
        JR.call(JR.get(this, :generateJButton), :jm_addActionListener, [CanvasImageJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :jLabel4), :jm_setText, ["Results:"])
        JR.call(JR.get(this, :jLabel5), :jm_setText, ["Right:"])
        JR.call(JR.get(this, :widthReductionTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :widthReductionTextField), :jm_addActionListener, [CanvasImageJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :jLabel6), :jm_setText, ["Bottom"])
        JR.call(JR.get(this, :heightReductionTextField), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :widthReductionTextField1), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :widthReductionTextField1), :jm_addActionListener, [CanvasImageJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :jLabel7), :jm_setText, ["Top"])
        JR.call(JR.get(this, :jLabel8), :jm_setText, ["Left:"])
        JR.call(JR.get(this, :heightReductionTextField1), :jm_setText, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        l_jPanel2Layout = GroupLayout.jnew(JR.get(this, :jPanel2))
        JR.call(JR.get(this, :jPanel2), :jm_setLayout, [l_jPanel2Layout])
        JR.call(l_jPanel2Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :jLabel8)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :widthReductionTextField1), GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :widthReductionTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel7)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :heightReductionTextField1), GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :heightReductionTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [140, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_jPanel2Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createSequentialGroup, []), :jm_addGap, [0, 16, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addComponent, [JR.get(this, :heightReductionTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel8)]), :jm_addComponent, [JR.get(this, :widthReductionTextField1), GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel7)]), :jm_addComponent, [JR.get(this, :heightReductionTextField1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addComponent, [JR.get(this, :widthReductionTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE()])])])])])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jPanel2), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addGap, [78, 78, 78])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :writeOverOriginalJCheckBox)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :generateJButton)])])]), :jm_addGap, [0, 0, J.Short.jstatic_MAX_VALUE()])])]), :jm_addContainerGap, [])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jPanel2), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :generateJButton)]), :jm_addComponent, [JR.get(this, :writeOverOriginalJCheckBox)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
    end)
  end


  def jm_writeOverOriginalJCheckBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_generateJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_process, [])
    end)
  end


  def jm_widthReductionTextFieldActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_widthReductionTextField1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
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


  def jm_visit(this, p_generatedBufferedImage, p_name, p_index) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :VISIT), this, JR.get(JR.get(this, :commonStrings), :VISIT)])
        JR.rput(this, :result, p_generatedBufferedImage)
        JR.call(JR.call(this, :jm_getParent, []), :jm_repaint, [])
        JR.lset(f, :file, JR.aget(JR.call(JR.get(this, :imageProcessorInput), :jm_getFiles, []), p_index))
        if !JR.call(JR.get(this, :writeOverOriginalJCheckBox), :jm_isSelected, []) do
            JR.lset(f, :filePath, JR.call(JR.lget(f, :file), :jm_getAbsolutePath, []))
            l_extensionIndex = JR.index_of(JR.lget(f, :filePath), JR.get(JR.get(this, :imageStrings), :PNG_EXTENSION))
            JR.lset(f, :filePath, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.substring(JR.lget(f, :filePath), 0, l_extensionIndex)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)]), :jm_append, [p_name]), :jm_append, [JR.get(JR.get(this, :imageStrings), :PNG_EXTENSION)]), :jm_toString, []))
            JR.lset(f, :file, J.File.jnew(JR.lget(f, :filePath)))
        end
        l_isWritten = ImageIO.jm_write(JR.get(this, :result), JR.get(JR.get(this, :imageStrings), :PNG), JR.lget(f, :file))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["File: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :file)])]), :jm_append, [" Wrote: "]), :jm_appendboolean, [l_isWritten]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
    end)
  end

  def jm_visit(this, a1, a2, a3), do: JR.scall(JPanel, :jm_visit, [this, a1, a2, a3])
end


