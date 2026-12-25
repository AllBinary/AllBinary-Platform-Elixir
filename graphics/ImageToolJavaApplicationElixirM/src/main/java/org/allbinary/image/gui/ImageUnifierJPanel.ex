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

defmodule ImageUnifierJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jinterfaces(), do: [ImageProcessorInputCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_jButton2ActionPerformed), do: ActionEvent
  def jparam_type(:jm_columnsJTextFieldKeyPressed), do: J.KeyEvent
  def jparam_type(:jm_columnsJTextFieldKeyTyped), do: J.KeyEvent
  def jparam_type(:jm_columnsJTextFieldPropertyChange), do: PropertyChangeEvent
  def jparam_type(:jm_fudgeItJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_cellHeightJTextFieldActionPerformed), do: ActionEvent
  def jparam_type(:jm_cellWidthJTextFieldActionPerformed), do: ActionEvent
  def jparam_type(:jm_columnsJTextFieldActionPerformed), do: ActionEvent
  def jparam_type(:jm_rowsJTextFieldActionPerformed), do: ActionEvent
  def jparam_type(:jm_jButton1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_downJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_upJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_jButtonOrderActionPerformed), do: ActionEvent
  def jparam_type(:jm_setImageProcessorInput), do: ImageProcessorInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageStrings, nil)
    JR.put(this, :imagesRatioUtil, nil)
    JR.put(this, :imageProcessorInput, nil)
    JR.put(this, :icon, nil)
    JR.put(this, :imageUnifierProperties, nil)
    JR.put(this, :result, nil)
    JR.put(this, :isImageFillIn, false)
    JR.put(this, :avgRatioJTextField, nil)
    JR.put(this, :cellHeightJTextField, nil)
    JR.put(this, :cellRatioJTextField, nil)
    JR.put(this, :cellWidthJTextField, nil)
    JR.put(this, :columnsJTextField, nil)
    JR.put(this, :downJButton, nil)
    JR.put(this, :fudgeItJButton, nil)
    JR.put(this, :imageJList, nil)
    JR.put(this, :jButton1, nil)
    JR.put(this, :jButton2, nil)
    JR.put(this, :jButtonOrder, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jLabel3, nil)
    JR.put(this, :jLabel4, nil)
    JR.put(this, :jLabel5, nil)
    JR.put(this, :jLabel6, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :jScrollPane1, nil)
    JR.put(this, :jScrollPane2, nil)
    JR.put(this, :rowsJTextField, nil)
    JR.put(this, :upJButton, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :imageStrings, ImageStrings.jm_getInstance())
        JR.rput(this, :imagesRatioUtil, ImagesRatioUtil.jm_getInstance())
        
        
        
        
        JR.put(this, :isImageFillIn, true)
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(this, :jm_setImageProcessorInput, [p_imageProcessorInput])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_imageProcessorInput = JR.call(this, :jm_getImageProcessorInput, [])
            l_bufferedImageArray = JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, [])
            JR.rput(this, :icon, JR.anew(JR.alength(l_bufferedImageArray), nil))
            l_defaultListModel = DefaultListModel.jnew()
            (jloop_n76840 = fn jloop_n76840, l_index ->
              if (l_index < JR.alength(l_bufferedImageArray)) do
                l_width = JR.call(JR.aget(l_bufferedImageArray, l_index), :jm_getWidth, [])
                l_height = JR.call(JR.aget(l_bufferedImageArray, l_index), :jm_getHeight, [])
                l_newWidth = 52
                l_oldRatio = JR.fdiv(l_width, l_height)
                l_newHeight = JR.int32(JR.d2i((JR.fdiv((l_newWidth * 1.0), l_oldRatio))))
                l_iconBufferedImage = JR.call(ImageUtil.jm_getInstance(), :jm_createBufferedImage, [JR.aget(l_bufferedImageArray, l_index), l_newWidth, l_newHeight, true])
                JR.aset(JR.get(this, :icon), l_index, ImageIconUnique.jnew(l_iconBufferedImage, l_index))
                JR.call(l_defaultListModel, :jm_addElement, [JR.aget(JR.get(this, :icon), l_index)])
                jloop_n76840.(jloop_n76840, JR.int32(l_index + 1))
              end
            end
            jloop_n76840.(jloop_n76840, 0))
            JR.call(JR.get(this, :imageJList), :jm_setModel, [l_defaultListModel])
            __MODULE__.jm_updateOnPropertiesChange(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateImage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_bufferedImageArray = JR.call(JR.call(this, :jm_getImageProcessorInput, []), :jm_getBufferedImageArray, [])
            l_tempBufferedImageArray = JR.anew(JR.alength(l_bufferedImageArray), nil)
            (jloop_n77719 = fn jloop_n77719, l_index ->
              if (l_index < JR.alength(l_bufferedImageArray)) do
                l_indexedImageIcon = JR.call(JR.call(JR.get(this, :imageJList), :jm_getModel, []), :jm_getElementAt, [l_index])
                l_bufferedImage = JR.call(ImageUtil.jm_getInstance(), :jm_createBufferedImage, [JR.aget(l_bufferedImageArray, JR.call(l_indexedImageIcon, :jm_getId, [])), JR.call(JR.call(JR.get(this, :imageUnifierProperties), :jm_getImageUnifierCell, []), :jm_getWidth, []), JR.call(JR.call(JR.get(this, :imageUnifierProperties), :jm_getImageUnifierCell, []), :jm_getHeight, []), false])
                JR.aset(l_tempBufferedImageArray, l_index, l_bufferedImage)
                jloop_n77719.(jloop_n77719, JR.int32(l_index + 1))
              end
            end
            jloop_n77719.(jloop_n77719, 0))
            l_totalImages = (JR.call(JR.get(this, :imageUnifierProperties), :jm_getRows, []) * JR.call(JR.get(this, :imageUnifierProperties), :jm_getColumns, []))
            l_averageRatio = JR.call(JR.get(this, :imagesRatioUtil), :jm_getAverage, [l_tempBufferedImageArray, l_totalImages])
            JR.lset(f, :averageRatioString, JR.call(l_averageRatio, :jm_toString, []))
            if (JR.string_length(JR.lget(f, :averageRatioString)) > 4) do
                JR.lset(f, :averageRatioString, JR.substring(JR.lget(f, :averageRatioString), 0, 4))
            end
            JR.call(JR.get(this, :avgRatioJTextField), :jm_setText, [JR.lget(f, :averageRatioString)])
            JR.call(JR.get(this, :fudgeItJButton), :jm_setEnabled, [false])
            if !JR.call(JR.get(this, :imagesRatioUtil), :jm_isEqual, [l_tempBufferedImageArray, l_totalImages]) do
                if JR.get(this, :isImageFillIn) do
                    JR.call(JR.get(this, :fudgeItJButton), :jm_setEnabled, [true])
                end
            end
            __MODULE__.jm_updateImage(this, l_tempBufferedImageArray)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updateImage", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateImageWithFudgedImages(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_bufferedImageArray = JR.call(JR.call(this, :jm_getImageProcessorInput, []), :jm_getBufferedImageArray, [])
            l_tempBufferedImageArray = JR.anew(JR.alength(l_bufferedImageArray), nil)
            (jloop_n78797 = fn jloop_n78797, l_index ->
              if (l_index < JR.alength(l_bufferedImageArray)) do
                l_indexedImageIcon = JR.call(JR.call(JR.get(this, :imageJList), :jm_getModel, []), :jm_getElementAt, [l_index])
                l_bufferedImage = JR.call(ImageUtil.jm_getInstance(), :jm_createBufferedImage, [JR.aget(l_bufferedImageArray, JR.call(l_indexedImageIcon, :jm_getId, [])), JR.call(JR.call(JR.get(this, :imageUnifierProperties), :jm_getImageUnifierCell, []), :jm_getWidth, []), JR.call(JR.call(JR.get(this, :imageUnifierProperties), :jm_getImageUnifierCell, []), :jm_getHeight, []), false])
                JR.aset(l_tempBufferedImageArray, l_index, l_bufferedImage)
                jloop_n78797.(jloop_n78797, JR.int32(l_index + 1))
              end
            end
            jloop_n78797.(jloop_n78797, 0))
            l_totalImages = (JR.call(JR.get(this, :imageUnifierProperties), :jm_getRows, []) * JR.call(JR.get(this, :imageUnifierProperties), :jm_getColumns, []))
            l_averageRatio = JR.call(JR.get(this, :imagesRatioUtil), :jm_getAverage, [l_tempBufferedImageArray, l_totalImages])
            l_fudgedBufferedImageArray = JR.call(JR.get(this, :imagesRatioUtil), :jm_fudge, [l_tempBufferedImageArray, l_totalImages, l_averageRatio])
            __MODULE__.jm_updateImage(this, l_fudgedBufferedImageArray)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updateImageWithFudgedImages", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateImage(this, p_tempBufferedImageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :result, JR.call(ImageUnifierUtil.jm_getInstance(), :jm_getImage, [p_tempBufferedImageArray, JR.get(this, :imageUnifierProperties)]))
        l_image = ImageIcon.jnew(JR.get(this, :result))
        l_label = JLabel.jnew(l_image)
        JR.call(JR.call(JR.get(this, :jScrollPane2), :jm_getViewport, []), :jm_add, [l_label])
        JR.call(this, :jm_updateUI, [])
    end)
  end


  def jm_updateOnPropertiesChange(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((((JR.call(JR.call(JR.get(this, :rowsJTextField), :jm_getText, []), :jm_length, []) > 0) && (JR.call(JR.call(JR.get(this, :columnsJTextField), :jm_getText, []), :jm_length, []) > 0)) && (JR.call(JR.call(JR.get(this, :cellWidthJTextField), :jm_getText, []), :jm_length, []) > 0)) && (JR.call(JR.call(JR.get(this, :cellHeightJTextField), :jm_getText, []), :jm_length, []) > 0)) do
            JR.rput(this, :imageUnifierProperties, ImageUnifierProperties.jnew())
            JR.call(JR.get(this, :imageUnifierProperties), :jm_setRows, [JR.call(JR.get(this, :rowsJTextField), :jm_getText, [])])
            JR.call(JR.get(this, :imageUnifierProperties), :jm_setColumns, [JR.call(JR.get(this, :columnsJTextField), :jm_getText, [])])
            l_imageUnifierCell = ImageUnifierCell.jnew(JR.call(JR.get(this, :cellWidthJTextField), :jm_getText, []), JR.call(JR.get(this, :cellHeightJTextField), :jm_getText, []))
            JR.call(JR.get(this, :imageUnifierProperties), :jm_setImageUnifierCell, [l_imageUnifierCell])
            l_cellRatio = (JR.fdiv((JR.call(l_imageUnifierCell, :jm_getWidth, []) * 1.0), JR.call(l_imageUnifierCell, :jm_getHeight, [])))
            JR.lset(f, :cellRatioString, JR.call(l_cellRatio, :jm_toString, []))
            if (JR.string_length(JR.lget(f, :cellRatioString)) > 4) do
                JR.lset(f, :cellRatioString, JR.substring(JR.lget(f, :cellRatioString), 0, 4))
            end
            JR.call(JR.get(this, :cellRatioJTextField), :jm_setText, [JR.lget(f, :cellRatioString)])
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        JR.rput(this, :jScrollPane1, JScrollPane.jnew())
        JR.rput(this, :imageJList, JList.jnew())
        JR.rput(this, :jScrollPane2, JScrollPane.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :jButton1, JButton.jnew())
        JR.rput(this, :upJButton, JButton.jnew())
        JR.rput(this, :downJButton, JButton.jnew())
        JR.rput(this, :fudgeItJButton, JButton.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :columnsJTextField, JTextField.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.rput(this, :rowsJTextField, JTextField.jnew())
        JR.rput(this, :jLabel3, JLabel.jnew())
        JR.rput(this, :cellWidthJTextField, JTextField.jnew())
        JR.rput(this, :jLabel4, JLabel.jnew())
        JR.rput(this, :cellHeightJTextField, JTextField.jnew())
        JR.rput(this, :jLabel5, JLabel.jnew())
        JR.rput(this, :cellRatioJTextField, JTextField.jnew())
        JR.rput(this, :jLabel6, JLabel.jnew())
        JR.rput(this, :avgRatioJTextField, JTextField.jnew())
        JR.rput(this, :jButton2, JButton.jnew())
        JR.rput(this, :jButtonOrder, JButton.jnew())
        JR.implicit(this, __MODULE__, :jm_setMinimumSize, [Dimension.jnew(500, 375)])
        JR.implicit(this, __MODULE__, :jm_setPreferredSize, [Dimension.jnew(0, 0)])
        JR.call(JR.get(this, :imageJList), :jm_setMinimumSize, [Dimension.jnew(50, 0)])
        JR.call(JR.get(this, :jScrollPane1), :jm_setViewportView, [JR.get(this, :imageJList)])
        JR.call(JR.get(this, :jButton1), :jm_setText, ["Save"])
        JR.call(JR.get(this, :jButton1), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :upJButton), :jm_setText, ["Up"])
        JR.call(JR.get(this, :upJButton), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :downJButton), :jm_setText, ["Down"])
        JR.call(JR.get(this, :downJButton), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :fudgeItJButton), :jm_setText, ["Fudge It!"])
        JR.call(JR.get(this, :fudgeItJButton), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Columns:"])
        JR.call(JR.get(this, :columnsJTextField), :jm_setText, [JR.get(l_commonPhoneStrings, :TWO)])
        JR.call(JR.get(this, :columnsJTextField), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :columnsJTextField), :jm_addPropertyChangeListener, [ImageUnifierJPanel_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :columnsJTextField), :jm_addKeyListener, [ImageUnifierJPanel_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Rows:"])
        JR.call(JR.get(this, :rowsJTextField), :jm_setText, [JR.get(l_commonPhoneStrings, :TWO)])
        JR.call(JR.get(this, :rowsJTextField), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_8.jnew(this)])
        JR.call(JR.get(this, :jLabel3), :jm_setText, ["Cell Width:"])
        JR.call(JR.get(this, :cellWidthJTextField), :jm_setText, ["200"])
        JR.call(JR.get(this, :cellWidthJTextField), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_9.jnew(this)])
        JR.call(JR.get(this, :jLabel4), :jm_setText, ["Cell Height:"])
        JR.call(JR.get(this, :cellHeightJTextField), :jm_setText, ["150"])
        JR.call(JR.get(this, :cellHeightJTextField), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_10.jnew(this)])
        JR.call(JR.get(this, :jLabel5), :jm_setText, ["Cell Ratio:"])
        JR.call(JR.get(this, :cellRatioJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :jLabel6), :jm_setText, ["Avg Image Ratio:"])
        JR.call(JR.get(this, :avgRatioJTextField), :jm_setEditable, [false])
        JR.call(JR.get(this, :jButton2), :jm_setText, [JR.get(JR.get(this, :commonStrings), :UPDATE)])
        JR.call(JR.get(this, :jButton2), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_11.jnew(this)])
        JR.call(JR.get(this, :jButtonOrder), :jm_setText, ["Order"])
        JR.call(JR.get(this, :jButtonOrder), :jm_addActionListener, [ImageUnifierJPanel_Anon_initComponents_12.jnew(this)])
        l_jPanel1Layout = GroupLayout.jnew(JR.get(this, :jPanel1))
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [l_jPanel1Layout])
        JR.call(l_jPanel1Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :jButton1), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :upJButton), GroupLayout.jstatic_PREFERRED_SIZE(), 71, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 10, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :downJButton), GroupLayout.jstatic_PREFERRED_SIZE(), 70, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addComponent, [JR.get(this, :fudgeItJButton), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 99, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 96, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addComponent, [JR.get(this, :avgRatioJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jLabel6), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :cellRatioJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jLabel5), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :cellHeightJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :cellWidthJTextField), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jButton2), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :jLabel1)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :rowsJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 103, J.Short.jstatic_MAX_VALUE()]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :columnsJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 102, J.Short.jstatic_MAX_VALUE()]), :jm_addGap, [1, 1, 1])])])]), :jm_addComponent, [JR.get(this, :jButtonOrder), GroupLayout.jstatic_DEFAULT_SIZE(), 151, J.Short.jstatic_MAX_VALUE()])]), :jm_addContainerGap, [])])])
        JR.call(l_jPanel1Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :jButton1)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :upJButton)]), :jm_addComponent, [JR.get(this, :downJButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jButtonOrder)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :fudgeItJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel2)]), :jm_addComponent, [JR.get(this, :columnsJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :rowsJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel3)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :cellWidthJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel4)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :cellHeightJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jButton2)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jLabel5)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :cellRatioJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGap, [7, 7, 7]), :jm_addComponent, [JR.get(this, :jLabel6)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :avgRatioJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGap, [66, 66, 66])])])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jScrollPane1), GroupLayout.jstatic_PREFERRED_SIZE(), 84, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :jScrollPane2), GroupLayout.jstatic_DEFAULT_SIZE(), 527, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :jPanel1), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), 0, 445, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jScrollPane2), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 445, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jScrollPane1), JR.get(GroupLayout.jstatic_Alignment(), :LEADING), GroupLayout.jstatic_DEFAULT_SIZE(), 445, J.Short.jstatic_MAX_VALUE()])]), :jm_addContainerGap, [])])])
    end)
  end


  def jm_jButton2ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateOnPropertiesChange(this)
    end)
  end


  def jm_columnsJTextFieldKeyPressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_columnsJTextFieldKeyTyped(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_columnsJTextFieldPropertyChange(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_fudgeItJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateImageWithFudgedImages(this)
    end)
  end


  def jm_cellHeightJTextFieldActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateOnPropertiesChange(this)
    end)
  end


  def jm_cellWidthJTextFieldActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateOnPropertiesChange(this)
    end)
  end


  def jm_columnsJTextFieldActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateOnPropertiesChange(this)
    end)
  end


  def jm_rowsJTextFieldActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateOnPropertiesChange(this)
    end)
  end


  def jm_jButton1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_fileArray = JR.call(JR.get(this, :imageProcessorInput), :jm_getFiles, [])
            l_file = JR.aget(l_fileArray, 0)
            JR.lset(f, :filePath, JR.call(l_file, :jm_getAbsolutePath, []))
            l_extensionIndex = JR.index_of(JR.lget(f, :filePath), JR.get(JR.get(this, :imageStrings), :PNG_EXTENSION))
            JR.lset(f, :filePath, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.substring(JR.lget(f, :filePath), 0, l_extensionIndex)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [JR.int32(JR.call(JR.get(this, :imageUnifierProperties), :jm_getColumns, []))]), :jm_append, ["_By_"]), :jm_appendint, [JR.int32(JR.call(JR.get(this, :imageUnifierProperties), :jm_getRows, []))]), :jm_append, ["_Unified"]), :jm_append, [JR.get(JR.get(this, :imageStrings), :PNG_EXTENSION)]), :jm_toString, []))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["New File Path: " <> JR.str(JR.lget(f, :filePath)), this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            l_outputFile = J.File.jnew(JR.lget(f, :filePath))
            JR.call(ImagePersistanceUtil.jm_getInstance(), :jm_saveWithBatik, [FileWrapperUtil.jm_wrapFile(l_outputFile), JR.get(this, :result)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "jButton1ActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_downJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :imageJList), :jm_getSelectedIndex, [])
        l_defaultListModel = JR.call(JR.get(this, :imageJList), :jm_getModel, [])
        if ((l_index >= 0) && (JR.int32(l_index + 1) < JR.call(l_defaultListModel, :jm_size, []))) do
            l_indexedImageIcon = JR.call(l_defaultListModel, :jm_remove, [l_index])
            JR.call(l_defaultListModel, :jm_insertElementAt, [l_indexedImageIcon, JR.int32(l_index + 1)])
            JR.call(JR.get(this, :imageJList), :jm_setSelectedIndex, [JR.int32(l_index + 1)])
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_upJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :imageJList), :jm_getSelectedIndex, [])
        if (l_index > 0) do
            l_defaultListModel = JR.call(JR.get(this, :imageJList), :jm_getModel, [])
            l_indexedImageIcon = JR.call(l_defaultListModel, :jm_remove, [l_index])
            JR.call(l_defaultListModel, :jm_insertElementAt, [l_indexedImageIcon, JR.int32(l_index - 1)])
            JR.call(JR.get(this, :imageJList), :jm_setSelectedIndex, [JR.int32(l_index - 1)])
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_jButtonOrderActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_defaultListModel = JR.call(JR.get(this, :imageJList), :jm_getModel, [])
        l_size = JR.call(l_defaultListModel, :jm_size, [])
        l_last = JR.int32(l_size - 1)
        (jloop_n89088 = fn jloop_n89088, l_index ->
          if (l_index >= 0) do
            l_indexedImageIcon = JR.call(l_defaultListModel, :jm_remove, [l_last])
            JR.call(l_defaultListModel, :jm_insertElementAt, [l_indexedImageIcon, JR.int32(l_last - l_index)])
            jloop_n89088.(jloop_n89088, JR.int32(l_index - 1))
          end
        end
        jloop_n89088.(jloop_n89088, l_last))
        if (l_size > 0) do
            JR.call(JR.get(this, :imageJList), :jm_setSelectedIndex, [0])
            __MODULE__.jm_updateImage(this)
        end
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
        JR.call(this, :jm_init, [])
    end)
  end
end


