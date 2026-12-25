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
# package org.allbinary.gui.dialog

defmodule FileJDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JDialog
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addFinishedListener), do: FileJDialogListenerInterface
  def jparam_type(:jm_jFileChooser1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_setJFileChooser1), do: JFileChooser
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :finishedListenerInterface, nil)
    JR.put(this, :jFileChooser1, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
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
        JDialog.jinit(this)
        FileJDialog.jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(JR.call(this, :jm_getJFileChooser1, []), :jm_setMultiSelectionEnabled, [true])
    end)
  end


  def jnew(p_parent, p_modal) when is_boolean(p_modal) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_modal)
    this
  end

  def jinit(this, p_parent, p_modal) when is_boolean(p_modal) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JDialog.jinit(this, p_parent, p_modal)
        FileJDialog.jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(JR.call(this, :jm_getJFileChooser1, []), :jm_setMultiSelectionEnabled, [true])
    end)
  end


  def jm_addFinishedListener(this, p_finishedListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :finishedListenerInterface, p_finishedListenerInterface)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jFileChooser1, JFileChooser.jnew())
        JR.implicit(this, __MODULE__, :jm_setDefaultCloseOperation, [WindowConstants.jstatic_DISPOSE_ON_CLOSE()])
        JR.call(JR.get(this, :jFileChooser1), :jm_addActionListener, [FileJDialog_Anon_initComponents_1.jnew(this)])
        l_layout = GroupLayout.jnew(JR.implicit(this, __MODULE__, :jm_getContentPane, []))
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [GroupLayout.jstatic_TRAILING(), JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()]), :jm_add, [JR.get(this, :jFileChooser1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_add, [JR.get(this, :jFileChooser1), GroupLayout.jstatic_PREFERRED_SIZE(), 357, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_jFileChooser1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting Action Command: " <> JR.str(JR.call(p_evt, :jm_getActionCommand, [])), this, "ActionPerformed"])
        l_files = JR.call(JR.call(this, :jm_getJFileChooser1, []), :jm_getSelectedFiles, [])
        if (JR.call(p_evt, :jm_getActionCommand, []) == JR.get(JR.call(this, :jm_getJFileChooser1, []), :CANCEL_SELECTION)) do
            JR.call(this, :jm_setVisible, [false])
        end
        if (JR.call(p_evt, :jm_getActionCommand, []) == JR.get(JR.call(this, :jm_getJFileChooser1, []), :APPROVE_SELECTION)) do
            if ((l_files != nil) && (JR.alength(l_files) > 0)) do
                JR.call(JR.get(this, :finishedListenerInterface), :jm_onFiles, [l_files])
            end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        EventQueue.jm_invokeLater(FileJDialog_Anon_main_1.jnew())
    end)
  end


  def jm_getJFileChooser1(this) do
    _ = this
    JR.get(this, :jFileChooser1)
  end


  def jm_setJFileChooser1(this, p_jFileChooser1) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jFileChooser1, p_jFileChooser1)
    end)
  end
end


