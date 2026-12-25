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
# package org.allbinary.image.gui

defmodule MirrorSpriteImageJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [ImageProcessorInputCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_generateJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_imageHeightIsFrameSizeJCheckBoxActionPerformed), do: ActionEvent
  def jparam_type(:jm_setImageProcessorInput), do: ImageProcessorInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageStrings, nil)
    JR.put(this, :imageProcessorInput, nil)
    JR.put(this, :result, nil)
    JR.put(this, :generateJButton, nil)
    JR.put(this, :horizontalJCheckBox, nil)
    JR.put(this, :imageHeightIsFrameSizeJCheckBox, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLayeredPane1, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :jPanel2, nil)
    JR.put(this, :jPanel3, nil)
    JR.put(this, :verticleJCheckBox, nil)
    JR.put(this, :writeOverOriginalJCheckBox, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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
        MirrorSpriteImageJPanel.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :imageProcessorInput, p_imageProcessorInput)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(MirrorSpriteImageJPanel_Anon_process_1.jnew(this), :jm_start, [])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jLayeredPane1, JLayeredPane.jnew())
        JR.rput(this, :jPanel1, MirrorSpriteImageJPanel_Anon_initComponents_1.jnew(this))
        JR.rput(this, :jPanel2, JPanel.jnew())
        JR.rput(this, :imageHeightIsFrameSizeJCheckBox, JCheckBox.jnew())
        JR.rput(this, :horizontalJCheckBox, JCheckBox.jnew())
        JR.rput(this, :verticleJCheckBox, JCheckBox.jnew())
        JR.rput(this, :writeOverOriginalJCheckBox, JCheckBox.jnew())
        JR.rput(this, :generateJButton, JButton.jnew())
        JR.rput(this, :jPanel3, JPanel.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        l_jPanel1Layout = GroupLayout.jnew(JR.get(this, :jPanel1))
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [l_jPanel1Layout])
        JR.call(l_jPanel1Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [0, 507, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_jPanel1Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [0, 230, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :imageHeightIsFrameSizeJCheckBox), :jm_setSelected, [true])
        JR.call(JR.get(this, :imageHeightIsFrameSizeJCheckBox), :jm_setText, ["Image Height Is Frame Size"])
        JR.call(JR.get(this, :imageHeightIsFrameSizeJCheckBox), :jm_setEnabled, [false])
        JR.call(JR.get(this, :imageHeightIsFrameSizeJCheckBox), :jm_addActionListener, [MirrorSpriteImageJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :horizontalJCheckBox), :jm_setSelected, [true])
        JR.call(JR.get(this, :horizontalJCheckBox), :jm_setText, ["Horizontal"])
        JR.call(JR.get(this, :horizontalJCheckBox), :jm_setEnabled, [false])
        JR.call(JR.get(this, :verticleJCheckBox), :jm_setText, ["Verticle"])
        JR.call(JR.get(this, :verticleJCheckBox), :jm_setEnabled, [false])
        JR.call(JR.get(this, :writeOverOriginalJCheckBox), :jm_setText, ["Write Over Original"])
        JR.call(JR.get(this, :generateJButton), :jm_setText, ["Generate"])
        JR.call(JR.get(this, :generateJButton), :jm_addActionListener, [MirrorSpriteImageJPanel_Anon_initComponents_3.jnew(this)])
        l_jPanel2Layout = GroupLayout.jnew(JR.get(this, :jPanel2))
        JR.call(JR.get(this, :jPanel2), :jm_setLayout, [l_jPanel2Layout])
        JR.call(l_jPanel2Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createSequentialGroup, []), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_add, [JR.get(this, :verticleJCheckBox)]), :jm_addPreferredGap, [LayoutStyle.jstatic_UNRELATED()]), :jm_add, [JR.get(this, :horizontalJCheckBox)]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.get(this, :imageHeightIsFrameSizeJCheckBox)]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.get(this, :writeOverOriginalJCheckBox)]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.get(this, :generateJButton)])])])
        JR.call(l_jPanel2Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createSequentialGroup, []), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel2Layout, :jm_createParallelGroup, [GroupLayout.jstatic_BASELINE()]), :jm_add, [JR.get(this, :imageHeightIsFrameSizeJCheckBox), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_add, [JR.get(this, :horizontalJCheckBox)]), :jm_add, [JR.get(this, :verticleJCheckBox)]), :jm_add, [JR.get(this, :writeOverOriginalJCheckBox)]), :jm_add, [JR.get(this, :generateJButton), GroupLayout.jstatic_PREFERRED_SIZE(), 25, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addContainerGap, [])])])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Results:"])
        l_jPanel3Layout = GroupLayout.jnew(JR.get(this, :jPanel3))
        JR.call(JR.get(this, :jPanel3), :jm_setLayout, [l_jPanel3Layout])
        JR.call(l_jPanel3Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel3Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(l_jPanel3Layout, :jm_createSequentialGroup, []), :jm_add, [JR.get(this, :jLabel2)]), :jm_addContainerGap, [448, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_jPanel3Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel3Layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.get(this, :jLabel2)])])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [GroupLayout.jstatic_TRAILING(), JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_add, [JR.get(this, :jPanel3), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addContainerGap, [])]), :jm_add, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_add, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_add, [JR.get(this, :jPanel2), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_add, [JR.get(this, :jPanel2), GroupLayout.jstatic_PREFERRED_SIZE(), 25, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.get(this, :jPanel3), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.get(this, :jPanel1), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
    end)
  end


  def jm_generateJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_process, [])
    end)
  end


  def jm_imageHeightIsFrameSizeJCheckBoxActionPerformed(this, p_evt) do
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
end


