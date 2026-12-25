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
# package org.allbinary.input.automation.module.generic.configuration

defmodule GenericModuleConfigurationJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [GenericModuleConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_savedCaptureJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_screenCaptureJRadioButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_captureMotionAnalysisJCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_captureComparisonJCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_updateProfileUI), do: String
  def jparam_type(:jm_setBlankGenericProfileActionsJPanel), do: JPanel
  def jparam_type(:jm_setGenericProfiles), do: GenericProfiles
  def jparam_type(:jm_setSelectedGenericProfile), do: GenericProfile
  def jparam_type(:jm_genericProfilesJListValueChanged), do: ListSelectionEvent
  def jparam_type(:jm_deleteProfileJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_okNewProfileJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_newProfileJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :genericProfiles, nil)
    JR.put(this, :selectedGenericProfile, nil)
    JR.put(this, :blankGenericProfileActionsJPanel, nil)
    JR.put(this, :buttonGroup2, nil)
    JR.put(this, :captureComparisonJCheckBox, nil)
    JR.put(this, :captureMotionAnalysisJCheckBox, nil)
    JR.put(this, :deleteProfileJButton, nil)
    JR.put(this, :genericJTabbedPane, nil)
    JR.put(this, :genericProfilesJList, nil)
    JR.put(this, :genericProfilesJPanel, nil)
    JR.put(this, :genericProfilesJScrollPane, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLabel3, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :newProfileJButton, nil)
    JR.put(this, :newProfileJDialog, nil)
    JR.put(this, :newProfileNameJLabel, nil)
    JR.put(this, :newProfileNameJTextField, nil)
    JR.put(this, :okNewProfileJButton, nil)
    JR.put(this, :savedCaptureJRadioButton, nil)
    JR.put(this, :screenCaptureJRadioButton, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        __MODULE__.jm_setGenericProfiles(this, GenericProfiles.jnew(GenericProfiles.jstatic_DEFAULT_FILE()))
        __MODULE__.jm_selectFirstElement(this)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newProfileJDialog, JDialog.jnew())
        JR.rput(this, :okNewProfileJButton, JButton.jnew())
        JR.rput(this, :newProfileNameJLabel, JLabel.jnew())
        JR.rput(this, :newProfileNameJTextField, JTextField.jnew())
        JR.rput(this, :buttonGroup2, ButtonGroup.jnew())
        JR.rput(this, :genericJTabbedPane, JTabbedPane.jnew())
        JR.rput(this, :genericProfilesJPanel, JPanel.jnew())
        JR.rput(this, :genericProfilesJScrollPane, JScrollPane.jnew())
        JR.rput(this, :genericProfilesJList, JList.jnew())
        JR.rput(this, :newProfileJButton, JButton.jnew())
        JR.rput(this, :deleteProfileJButton, JButton.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :screenCaptureJRadioButton, JRadioButton.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :savedCaptureJRadioButton, JRadioButton.jnew())
        JR.rput(this, :captureMotionAnalysisJCheckBox, JCheckBox.jnew())
        JR.rput(this, :captureComparisonJCheckBox, JCheckBox.jnew())
        JR.rput(this, :jLabel3, JLabel.jnew())
        JR.rput(this, :blankGenericProfileActionsJPanel, JPanel.jnew())
        JR.call(JR.get(this, :newProfileJDialog), :jm_setMinimumSize, [Dimension.jnew(250, 150)])
        JR.call(JR.get(this, :newProfileJDialog), :jm_setResizable, [false])
        JR.call(JR.get(this, :okNewProfileJButton), :jm_setText, ["Ok"])
        JR.call(JR.get(this, :okNewProfileJButton), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :newProfileNameJLabel), :jm_setText, ["New Profile Name"])
        l_newProfileJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :newProfileJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :newProfileJDialog), :jm_getContentPane, []), :jm_setLayout, [l_newProfileJDialogLayout])
        JR.call(l_newProfileJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_newProfileJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [80, 80, 80]), :jm_addComponent, [JR.get(this, :newProfileNameJLabel)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [30, 30, 30]), :jm_addComponent, [JR.get(this, :newProfileNameJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 180, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [100, 100, 100]), :jm_addComponent, [JR.get(this, :okNewProfileJButton)])])]), :jm_addContainerGap, [35, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_newProfileJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_newProfileJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_newProfileJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [10, 10, 10]), :jm_addComponent, [JR.get(this, :newProfileNameJLabel)]), :jm_addGap, [16, 16, 16]), :jm_addComponent, [JR.get(this, :newProfileNameJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGap, [20, 20, 20]), :jm_addComponent, [JR.get(this, :okNewProfileJButton)])])])
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(400, 300)])
        JR.implicit(this, __MODULE__, :jm_setPreferredSize, [Dimension.jnew(700, 700)])
        JR.call(JR.get(this, :genericJTabbedPane), :jm_setToolTipText, [JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)])
        JR.call(JR.get(this, :genericJTabbedPane), :jm_setMinimumSize, [Dimension.jnew(800, 600)])
        JR.call(JR.get(this, :genericProfilesJPanel), :jm_setMinimumSize, [Dimension.jnew(400, 300)])
        JR.call(JR.get(this, :genericProfilesJPanel), :jm_setPreferredSize, [Dimension.jnew(0, 0)])
        JR.call(JR.get(this, :genericProfilesJList), :jm_addListSelectionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :genericProfilesJScrollPane), :jm_setViewportView, [JR.get(this, :genericProfilesJList)])
        JR.call(JR.get(this, :newProfileJButton), :jm_setText, ["New"])
        JR.call(JR.get(this, :newProfileJButton), :jm_setToolTipText, ["Creates a new profile"])
        JR.call(JR.get(this, :newProfileJButton), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :deleteProfileJButton), :jm_setText, ["Delete"])
        JR.call(JR.get(this, :deleteProfileJButton), :jm_setToolTipText, ["Deletes the selected profile"])
        JR.call(JR.get(this, :deleteProfileJButton), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :jPanel1), :jm_setPreferredSize, [Dimension.jnew(1000, 100)])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setText, ["Screen Captures"])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setToolTipText, ["Records the screen into memory for logical processing"])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Profile Options"])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Process From:"])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setText, ["Saved Images"])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setToolTipText, ["Loads images from files for logical processing.  Usually for debugging your profile actions"])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setText, ["Motion Analysis"])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setToolTipText, ["Uses image comparison and contraints to locate moving objects"])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setText, ["Comparison"])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setToolTipText, ["Compares the last two input images for multi image logic"])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setBorder, [BorderFactory.jm_createEmptyBorder(0, 0, 0, 0)])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setMargin, [Insets.jnew(0, 0, 0, 0)])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_addActionListener, [GenericModuleConfigurationJPanel_Anon_initComponents_8.jnew(this)])
        JR.call(JR.get(this, :jLabel3), :jm_setText, ["Image Processing:"])
        JR.call(JR.get(this, :jLabel3), :jm_setToolTipText, ["Turns on/off various extended image processing"])
        l_jPanel1Layout = GroupLayout.jnew(JR.get(this, :jPanel1))
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [l_jPanel1Layout])
        JR.call(l_jPanel1Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :screenCaptureJRadioButton)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :savedCaptureJRadioButton)]), :jm_addComponent, [JR.get(this, :captureMotionAnalysisJCheckBox)]), :jm_addComponent, [JR.get(this, :captureComparisonJCheckBox)]), :jm_addComponent, [JR.get(this, :jLabel3)])]), :jm_addContainerGap, [22, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_jPanel1Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addGap, [7, 7, 7]), :jm_addComponent, [JR.get(this, :screenCaptureJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :savedCaptureJRadioButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addGap, [7, 7, 7]), :jm_addComponent, [JR.get(this, :captureComparisonJCheckBox)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :captureMotionAnalysisJCheckBox)]), :jm_addContainerGap, [106, J.Short.jstatic_MAX_VALUE()])])])
        l_genericProfilesJPanelLayout = GroupLayout.jnew(JR.get(this, :genericProfilesJPanel))
        JR.call(JR.get(this, :genericProfilesJPanel), :jm_setLayout, [l_genericProfilesJPanelLayout])
        JR.call(l_genericProfilesJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :newProfileJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :deleteProfileJButton)])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :genericProfilesJScrollPane), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), 119, J.Short.jstatic_MAX_VALUE()])])]), :jm_addContainerGap, [])])])
        JR.call(l_genericProfilesJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :newProfileJButton)]), :jm_addComponent, [JR.get(this, :deleteProfileJButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_genericProfilesJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), 246, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :genericProfilesJScrollPane), GroupLayout.jstatic_DEFAULT_SIZE(), 246, J.Short.jstatic_MAX_VALUE()])])])])
        JR.call(JR.get(this, :genericJTabbedPane), :jm_addTab, ["Profiles", JR.get(this, :genericProfilesJPanel)])
        l_blankGenericProfileActionsJPanelLayout = GroupLayout.jnew(JR.get(this, :blankGenericProfileActionsJPanel))
        JR.call(JR.get(this, :blankGenericProfileActionsJPanel), :jm_setLayout, [l_blankGenericProfileActionsJPanelLayout])
        JR.call(l_blankGenericProfileActionsJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_blankGenericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 395, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_blankGenericProfileActionsJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_blankGenericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 275, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :genericJTabbedPane), :jm_addTab, ["Actions", JR.get(this, :blankGenericProfileActionsJPanel)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :genericJTabbedPane)])
    end)
  end


  def jm_savedCaptureJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_isSelected, []) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Selected", this, "savedCaptureJRadioButtonActionPerformed"])
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_add, [GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()])
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_remove, [GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE()])
                JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setSelected, [false])
                JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_save, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "savedCaptureJRadioButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_screenCaptureJRadioButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_isSelected, []) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Selected", this, "screenCaptureJRadioButtonActionPerformed"])
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_add, [GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE()])
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_remove, [GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()])
                JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setSelected, [false])
                JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_save, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "screenCaptureJRadioButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_captureMotionAnalysisJCheckBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_isSelected, []) do
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_add, [GenericProfileDataWorkerType.jstatic_MOTION()])
            else
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_remove, [GenericProfileDataWorkerType.jstatic_MOTION()])
            end
            JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_save, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "captureComparisonJCheckBoxActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_captureComparisonJCheckBoxActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_isSelected, []) do
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_add, [GenericProfileDataWorkerType.jstatic_COMPARISON()])
            else
                JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_remove, [GenericProfileDataWorkerType.jstatic_COMPARISON()])
            end
            JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_save, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "captureComparisonJCheckBoxActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateProfileUI(this, p_profileNameString) when (is_binary(p_profileNameString) or is_nil(p_profileNameString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getBlankGenericProfileActionsJPanel, []), :jm_removeAll, [])
        if (p_profileNameString != nil) do
            l_genericProfileActionsJPanel = GenericProfileActionsJPanel.jnew()
            JR.call(this, :jm_setSelectedGenericProfile, [JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_get, [p_profileNameString])])
            JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_setGenericProfileActions, [GenericProfileActions.jnew(l_genericProfileActionsJPanel, p_profileNameString)])
            JR.call(l_genericProfileActionsJPanel, :jm_setGenericProfileActions, [JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_getGenericProfileActions, [])])
            JR.call(l_genericProfileActionsJPanel, :jm_selectFirstElement, [])
            l_layout = JR.call(JR.call(this, :jm_getBlankGenericProfileActionsJPanel, []), :jm_getLayout, [])
            JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 395, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [l_genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
            JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 256, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [l_genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
            __MODULE__.jm_updateProfileOptions(this)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting Configuration Profile JPanel", this, "updateProfileUI"])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Null Configuration Profile", this, "updateProfileUI"])
        end
    end)
  end

  def jm_updateProfileUI(this, a1), do: JR.scall(JPanel, :jm_updateProfileUI, [this, a1])


  def jm_selectFirstElement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :genericProfilesJList), :jm_setModel, [JR.call(JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_getDefaultListModelHelper, []), :jm_getListModel, [])])
        if (JR.call(JR.call(JR.get(this, :genericProfilesJList), :jm_getModel, []), :jm_getSize, []) > 0) do
            JR.call(JR.get(this, :genericProfilesJList), :jm_setSelectedValue, [JR.call(JR.call(JR.get(this, :genericProfilesJList), :jm_getModel, []), :jm_getElementAt, [0]), true])
            __MODULE__.jm_updateProfileUI(this, JR.call(JR.call(JR.get(this, :genericProfilesJList), :jm_getModel, []), :jm_getElementAt, [0]))
        end
    end)
  end


  def jm_updateProfileOptions(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "updateProfileOptions"])
        l_genericProfile = JR.call(this, :jm_getSelectedGenericProfile, [])
        l_vector = JR.call(l_genericProfile, :jm_getGenericProfileDataWorkerTypeVector, [])
        JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setSelected, [false])
        JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setSelected, [false])
        JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setSelected, [false])
        JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setSelected, [false])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n80374 = fn jloop_n80374, l_index ->
          if (l_index < l_size) do
            l_genericProfileDataWorkerType = JR.call(l_vector, :jm_get, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.call(l_genericProfile, :jm_getName, [])) <> " has GenericProfileDataWorkerType: " <> JR.str(JR.call(l_genericProfileDataWorkerType, :jm_toString, [])), this, "updateProfileOptions"])
            if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE()) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Screen Capture Selected", this, "updateProfileOptions"])
                JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setSelected, [true])
            else
                if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Saved Capture Selected", this, "updateProfileOptions"])
                JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_setSelected, [true])
            else
                if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_COMPARISON()) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Checking Comparison Box", this, "updateProfileOptions"])
                JR.call(JR.get(this, :captureComparisonJCheckBox), :jm_setSelected, [true])
            else
                if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_MOTION()) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Checking Motion Box", this, "updateProfileOptions"])
                JR.call(JR.get(this, :captureMotionAnalysisJCheckBox), :jm_setSelected, [true])
            end
            end
            end
            end
            jloop_n80374.(jloop_n80374, JR.int32(l_index + 1))
          end
        end
        jloop_n80374.(jloop_n80374, 0))
        if (!JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_isSelected, []) && !JR.call(JR.get(this, :savedCaptureJRadioButton), :jm_isSelected, [])) do
            JR.call(JR.get(this, :screenCaptureJRadioButton), :jm_setSelected, [true])
            JR.call(JR.call(this, :jm_getSelectedGenericProfile, []), :jm_add, [GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE()])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, "updateProfileOptions"])
    end)
  end


  def jm_getBlankGenericProfileActionsJPanel(this) do
    _ = this
    JR.get(this, :blankGenericProfileActionsJPanel)
  end


  def jm_setBlankGenericProfileActionsJPanel(this, p_blankGenericProfileActionsJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :blankGenericProfileActionsJPanel, p_blankGenericProfileActionsJPanel)
    end)
  end


  def jm_getGenericProfiles(this) do
    _ = this
    JR.get(this, :genericProfiles)
  end


  def jm_setGenericProfiles(this, p_genericProfiles) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfiles, p_genericProfiles)
    end)
  end


  def jm_getSelectedGenericProfile(this) do
    _ = this
    JR.get(this, :selectedGenericProfile)
  end


  def jm_setSelectedGenericProfile(this, p_selectedGenericProfile) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :selectedGenericProfile, p_selectedGenericProfile)
    end)
  end


  def jm_genericProfilesJListValueChanged(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_profileNameString = JR.call(JR.get(this, :genericProfilesJList), :jm_getSelectedValue, [])
            __MODULE__.jm_updateProfileUI(this, l_profileNameString)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "genericProfilesJListValueChanged", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_deleteProfileJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.get(this, :genericProfilesJList), :jm_getSelectedValues, [])
            (jloop_n81907 = fn jloop_n81907, l_index ->
              if (l_index < JR.alength(l_anyType)) do
                l_nextSelectedValueString = JR.aget(l_anyType, l_index)
                JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_remove, [l_nextSelectedValueString])
                jloop_n81907.(jloop_n81907, JR.int32(l_index + 1))
              end
            end
            jloop_n81907.(jloop_n81907, 0))
            __MODULE__.jm_selectFirstElement(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "deleteProfileJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_okNewProfileJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_newProfileName = JR.call(JR.get(this, :newProfileNameJTextField), :jm_getText, [])
            JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_add, [l_newProfileName])
            JR.call(JR.get(this, :genericProfilesJList), :jm_setModel, [JR.call(JR.call(__MODULE__.jm_getGenericProfiles(this), :jm_getDefaultListModelHelper, []), :jm_getListModel, [])])
            JR.call(JR.get(this, :genericProfilesJList), :jm_setSelectedValue, [l_newProfileName, true])
            JR.call(JR.get(this, :newProfileJDialog), :jm_setVisible, [false])
            __MODULE__.jm_updateProfileUI(this, l_newProfileName)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "okNewProfileJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_newProfileJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :newProfileJDialog), :jm_setVisible, [true])
    end)
  end
end


