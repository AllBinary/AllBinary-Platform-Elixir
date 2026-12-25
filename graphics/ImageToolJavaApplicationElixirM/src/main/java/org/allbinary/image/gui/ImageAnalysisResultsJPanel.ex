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

defmodule ImageAnalysisResultsJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateImageColorRangeResults), do: ImageAnalysisResults
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :avgBlueJTextField, nil)
    JR.put(this, :avgGreenJTextField, nil)
    JR.put(this, :avgRedJTextField, nil)
    JR.put(this, :jComboBox1, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel10, nil)
    JR.put(this, :jLabel11, nil)
    JR.put(this, :jLabel12, nil)
    JR.put(this, :jLabel13, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLabel3, nil)
    JR.put(this, :jLabel4, nil)
    JR.put(this, :jLabel5, nil)
    JR.put(this, :jLabel6, nil)
    JR.put(this, :jLabel7, nil)
    JR.put(this, :jLabel8, nil)
    JR.put(this, :jLabel9, nil)
    JR.put(this, :matchingPixelsJTextField, nil)
    JR.put(this, :maxBlueJTextField, nil)
    JR.put(this, :maxGreenJTextField, nil)
    JR.put(this, :maxRedJTextField, nil)
    JR.put(this, :minBlueJTextField, nil)
    JR.put(this, :minGreenJTextField, nil)
    JR.put(this, :minRedJTextField, nil)
    JR.put(this, :percentMatchingJTextField, nil)
    JR.put(this, :totalPixelsJTextField, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_imageAnalysisResultsArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageAnalysisResultsArray)
    this
  end

  def jinit(this, p_imageAnalysisResultsArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        l_imageAnalysisResults = JR.aget(p_imageAnalysisResultsArray, 0)
        __MODULE__.jm_updateImageColorRangeResults(this, l_imageAnalysisResults)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :jLabel3, JLabel.jnew())
        JR.rput(this, :percentMatchingJTextField, JTextField.jnew())
        JR.rput(this, :totalPixelsJTextField, JTextField.jnew())
        JR.rput(this, :matchingPixelsJTextField, JTextField.jnew())
        JR.rput(this, :jComboBox1, JComboBox.jnew())
        JR.rput(this, :jLabel4, JLabel.jnew())
        JR.rput(this, :jLabel5, JLabel.jnew())
        JR.rput(this, :jLabel6, JLabel.jnew())
        JR.rput(this, :jLabel7, JLabel.jnew())
        JR.rput(this, :avgRedJTextField, JTextField.jnew())
        JR.rput(this, :avgGreenJTextField, JTextField.jnew())
        JR.rput(this, :avgBlueJTextField, JTextField.jnew())
        JR.rput(this, :minGreenJTextField, JTextField.jnew())
        JR.rput(this, :jLabel8, JLabel.jnew())
        JR.rput(this, :jLabel9, JLabel.jnew())
        JR.rput(this, :jLabel10, JLabel.jnew())
        JR.rput(this, :minRedJTextField, JTextField.jnew())
        JR.rput(this, :minBlueJTextField, JTextField.jnew())
        JR.rput(this, :jLabel11, JLabel.jnew())
        JR.rput(this, :jLabel12, JLabel.jnew())
        JR.rput(this, :jLabel13, JLabel.jnew())
        JR.rput(this, :maxRedJTextField, JTextField.jnew())
        JR.rput(this, :maxGreenJTextField, JTextField.jnew())
        JR.rput(this, :maxBlueJTextField, JTextField.jnew())
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Matching Pixels:"])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Total Pixels:"])
        JR.call(JR.get(this, :jLabel3), :jm_setText, ["Percent Matching:"])
        JR.call(JR.get(this, :percentMatchingJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :totalPixelsJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :matchingPixelsJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :jComboBox1), :jm_setModel, [DefaultComboBoxModel.jnew(JR.afrom([JR.get(CommonPhoneStrings.jm_getInstance(), :ONE)]))])
        JR.call(JR.get(this, :jComboBox1), :jm_setEnabled, [false])
        JR.call(JR.get(this, :jLabel4), :jm_setText, ["Image:"])
        JR.call(JR.get(this, :jLabel5), :jm_setText, ["Average Red:"])
        JR.call(JR.get(this, :jLabel6), :jm_setText, ["Average Green:"])
        JR.call(JR.get(this, :jLabel7), :jm_setText, ["Average Blue:"])
        JR.call(JR.get(this, :avgRedJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :avgGreenJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :avgBlueJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :minGreenJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :jLabel8), :jm_setText, ["Min Red:"])
        JR.call(JR.get(this, :jLabel9), :jm_setText, ["Min Green:"])
        JR.call(JR.get(this, :jLabel10), :jm_setText, ["Min Blue:"])
        JR.call(JR.get(this, :minRedJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :minBlueJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :jLabel11), :jm_setText, ["Max Red:"])
        JR.call(JR.get(this, :jLabel12), :jm_setText, ["Max Green:"])
        JR.call(JR.get(this, :jLabel13), :jm_setText, ["Max Blue:"])
        JR.call(JR.get(this, :maxRedJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :maxGreenJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :maxBlueJTextField), :jm_setEditable, [false])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addComponent, [JR.get(this, :jLabel7)]), :jm_addComponent, [JR.get(this, :jLabel4)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jComboBox1), GroupLayout.jstatic_PREFERRED_SIZE(), 81, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :avgBlueJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :avgGreenJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :avgRedJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :totalPixelsJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :percentMatchingJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :matchingPixelsJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 81, J.Short.jstatic_MAX_VALUE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel12)]), :jm_addComponent, [JR.get(this, :jLabel13)]), :jm_addComponent, [JR.get(this, :jLabel8)]), :jm_addComponent, [JR.get(this, :jLabel9)]), :jm_addComponent, [JR.get(this, :jLabel10)]), :jm_addComponent, [JR.get(this, :jLabel11)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :minRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :maxGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :minGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :minBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :maxRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :maxBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 82, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addContainerGap, [18, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addComponent, [JR.get(this, :jComboBox1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :matchingPixelsJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel8)]), :jm_addComponent, [JR.get(this, :minRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :totalPixelsJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel9)]), :jm_addComponent, [JR.get(this, :minGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addComponent, [JR.get(this, :percentMatchingJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel10)]), :jm_addComponent, [JR.get(this, :minBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addComponent, [JR.get(this, :avgRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel11)]), :jm_addComponent, [JR.get(this, :maxRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addComponent, [JR.get(this, :avgGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :maxGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel12)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel7)]), :jm_addComponent, [JR.get(this, :avgBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel13)]), :jm_addComponent, [JR.get(this, :maxBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])])])
    end)
  end


  def jm_updateImageColorRangeResults(this, p_imageAnalysisResults) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_imageColorRangeResults = JR.call(p_imageAnalysisResults, :jm_getImageColorRangeResults, [])
        JR.call(JR.get(this, :matchingPixelsJTextField), :jm_setText, [JR.call(JR.call(l_imageColorRangeResults, :jm_getMatchingPixelsChecked, []), :jm_toString, [])])
        JR.call(JR.get(this, :totalPixelsJTextField), :jm_setText, [JR.call(JR.call(l_imageColorRangeResults, :jm_getTotalPixelsChecked, []), :jm_toString, [])])
        JR.call(JR.get(this, :percentMatchingJTextField), :jm_setText, [JR.call(JR.call(l_imageColorRangeResults, :jm_getPercent, []), :jm_toString, [])])
        l_imageColorResults = JR.call(p_imageAnalysisResults, :jm_getImageColorResults, [])
        JR.call(JR.get(this, :avgRedJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorAverage, []), :jm_getAvgRed, []), :jm_toString, [])])
        JR.call(JR.get(this, :avgGreenJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorAverage, []), :jm_getAvgGreen, []), :jm_toString, [])])
        JR.call(JR.get(this, :avgBlueJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorAverage, []), :jm_getAvgBlue, []), :jm_toString, [])])
        JR.call(JR.get(this, :minRedJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMinRed, []), :jm_toString, [])])
        JR.call(JR.get(this, :minGreenJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMinGreen, []), :jm_toString, [])])
        JR.call(JR.get(this, :minBlueJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMinBlue, []), :jm_toString, [])])
        JR.call(JR.get(this, :maxRedJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMaxRed, []), :jm_toString, [])])
        JR.call(JR.get(this, :maxGreenJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMaxGreen, []), :jm_toString, [])])
        JR.call(JR.get(this, :maxBlueJTextField), :jm_setText, [JR.call(JR.call(JR.call(l_imageColorResults, :jm_getColorRange, []), :jm_getMaxBlue, []), :jm_toString, [])])
    end)
  end
end


