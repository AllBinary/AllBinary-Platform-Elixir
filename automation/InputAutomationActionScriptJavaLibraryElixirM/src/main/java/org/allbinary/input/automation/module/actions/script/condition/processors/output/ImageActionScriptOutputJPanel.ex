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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ImageActionScriptOutputJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCapturedImageActionJDialog), do: JDialog
  def jparam_type(:jm_displayJCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_capturedImageActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :capturedImageActionScriptOutputInterface, nil)
    JR.put(this, :capturedImageActionJButton, nil)
    JR.put(this, :capturedImageActionJDialog, nil)
    JR.put(this, :displayJCheckBox, nil)
    JR.put(this, :itemTypesJList, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jScrollPane1, nil)
    JR.put(this, :okJButton, nil)
    JR.put(this, :saveJCheckBox, nil)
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


  def jnew(p_capturedImageActionScriptOutputInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_capturedImageActionScriptOutputInterface)
    this
  end

  def jinit(this, p_capturedImageActionScriptOutputInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :capturedImageActionScriptOutputInterface, p_capturedImageActionScriptOutputInterface)
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        __MODULE__.jm_setImageTypeJlistModel(this)
        l_imageTypes = JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_getImageTypes, [])
        l_vector = JR.call(l_imageTypes, :jm_getVector, [])
        l_selectedArray = JR.anew(JR.call(l_vector, :jm_size, []), 0, "I")
        l_size = JR.call(l_vector, :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_imageType = JR.call(l_vector, :jm_get, [JR.lget(f, :index)])
            JR.aset(l_selectedArray, JR.lpostinc(f, :index, 1, :int32), JR.call(l_imageType, :jm_getIndex, []))
        end)
        JR.call(JR.get(this, :itemTypesJList), :jm_setSelectedIndices, [l_selectedArray])
        if JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_isSaved, []) do
            JR.call(JR.get(this, :saveJCheckBox), :jm_setSelected, [true])
        end
        if JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_isSaved, []) do
            JR.call(JR.get(this, :displayJCheckBox), :jm_setSelected, [true])
        end
        JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_log, [])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anyType = JR.call(JR.get(this, :itemTypesJList), :jm_getSelectedValues, [])
        l_imageTypes = ImageTypes.jm_valueOf(l_anyType)
        JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_setImageTypes, [l_imageTypes])
        if JR.call(JR.get(this, :saveJCheckBox), :jm_isSelected, []) do
            JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_setSaved, [true])
        else
            JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_setSaved, [false])
        end
        if JR.call(JR.get(this, :displayJCheckBox), :jm_isSelected, []) do
            JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_setDisplay, [true])
        else
            JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_setDisplay, [false])
        end
        JR.call(JR.get(this, :capturedImageActionScriptOutputInterface), :jm_log, [])
    end)
  end


  def jm_setImageTypeJlistModel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_defaultListModel = DefaultListModel.jnew()
        l_vector = InputImageType.jm_getAllAsVector()
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n70483 = fn jloop_n70483, l_index ->
          if (l_index < l_size) do
            l_imageType = JR.call(l_vector, :jm_get, [l_index])
            JR.call(l_defaultListModel, :jm_addElement, [JR.call(l_imageType, :jm_getName, [])])
            jloop_n70483.(jloop_n70483, JR.int32(l_index + 1))
          end
        end
        jloop_n70483.(jloop_n70483, 0))
        JR.call(JR.get(this, :itemTypesJList), :jm_setModel, [l_defaultListModel])
    end)
  end


  def jm_getCapturedImageActionJDialog(this) do
    _ = this
    JR.get(this, :capturedImageActionJDialog)
  end


  def jm_setCapturedImageActionJDialog(this, p_capturedImageActionJDialog) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :capturedImageActionJDialog, p_capturedImageActionJDialog)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :capturedImageActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :saveJCheckBox, JCheckBox.jnew())
        JR.rput(this, :displayJCheckBox, JCheckBox.jnew())
        JR.rput(this, :jScrollPane1, JScrollPane.jnew())
        JR.rput(this, :itemTypesJList, JList.jnew())
        JR.rput(this, :capturedImageActionJButton, JButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.call(JR.get(this, :capturedImageActionJDialog), :jm_setMinimumSize, [Dimension.jnew(250, 250)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["Image Output Options"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [ImageActionScriptOutputJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :saveJCheckBox), :jm_setText, ["Save To File"])
        JR.call(JR.get(this, :saveJCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :saveJCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :displayJCheckBox), :jm_setText, ["Display"])
        JR.call(JR.get(this, :displayJCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :displayJCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :displayJCheckBox), :jm_addActionListener, [ImageActionScriptOutputJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :itemTypesJList), :jm_setModel, [ImageActionScriptOutputJPanel_Anon_initComponents_3.jnew()])
        JR.call(JR.get(this, :jScrollPane1), :jm_setViewportView, [JR.get(this, :itemTypesJList)])
        l_capturedImageActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :capturedImageActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :capturedImageActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_capturedImageActionJDialogLayout])
        JR.call(l_capturedImageActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [61, 61, 61]), :jm_addComponent, [JR.get(this, :titleJLabel)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :displayJCheckBox)]), :jm_addComponent, [JR.get(this, :saveJCheckBox), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [84, 84, 84]), :jm_addComponent, [JR.get(this, :okJButton)])])])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :jScrollPane1), GroupLayout.jstatic_DEFAULT_SIZE(), 216, J.Short.jstatic_MAX_VALUE()])])]), :jm_addContainerGap, [])])])
        JR.call(l_capturedImageActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_capturedImageActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :titleJLabel)]), :jm_addGap, [5, 5, 5]), :jm_addComponent, [JR.get(this, :jScrollPane1), GroupLayout.jstatic_DEFAULT_SIZE(), 105, J.Short.jstatic_MAX_VALUE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :saveJCheckBox)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :displayJCheckBox)]), :jm_addGap, [9, 9, 9]), :jm_addComponent, [JR.get(this, :okJButton)]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(100, 0)])
        JR.call(JR.get(this, :capturedImageActionJButton), :jm_setText, ["Edit"])
        JR.call(JR.get(this, :capturedImageActionJButton), :jm_addActionListener, [ImageActionScriptOutputJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Capture Image:"])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :capturedImageActionJButton)])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :capturedImageActionJButton)])])])
    end)
  end


  def jm_displayJCheckBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_update(this)
        JR.call(JR.call(this, :jm_getCapturedImageActionJDialog, []), :jm_setVisible, [false])
    end)
  end


  def jm_capturedImageActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getCapturedImageActionJDialog, []), :jm_setVisible, [true])
    end)
  end
end


