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

defmodule BasicTextJDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JDialog
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setText), do: String
  def jparam_type(:jm_addCloseListener), do: CloseJDialogListenerInterface
  def jparam_type(:jm_jButton1ActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :closeListenerInterface, nil)
    JR.put(this, :jButton1, nil)
    JR.put(this, :textJLabel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_parent, p_modal, p_text) when is_boolean(p_modal) and (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_modal, p_text)
    this
  end

  def jinit(this, p_parent, p_modal, p_text) when is_boolean(p_modal) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JDialog.jinit(this, p_parent, p_modal)
        BasicTextJDialog.jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(this, :jm_setText, [p_text])
    end)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :textJLabel), :jm_setText, [p_text])
    end)
  end

  def jm_setText(this, a1), do: JR.scall(JDialog, :jm_setText, [this, a1])


  def jm_addCloseListener(this, p_closeListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :closeListenerInterface, p_closeListenerInterface)
    end)
  end


  def jnew(p_text) when (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text)
    this
  end

  def jinit(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JDialog.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(JR.get(this, :textJLabel), :jm_setText, [p_text])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jButton1, JButton.jnew())
        JR.rput(this, :textJLabel, JLabel.jnew())
        JR.implicit(this, __MODULE__, :jm_setDefaultCloseOperation, [WindowConstants.jstatic_DISPOSE_ON_CLOSE()])
        JR.call(JR.get(this, :jButton1), :jm_setText, ["OK"])
        JR.call(JR.get(this, :jButton1), :jm_addActionListener, [BasicTextJDialog_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :textJLabel), :jm_setText, ["No Text Set"])
        l_layout = GroupLayout.jnew(JR.implicit(this, __MODULE__, :jm_getContentPane, []))
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGap, [80, 80, 80]), :jm_addComponent, [JR.get(this, :jButton1)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :textJLabel), GroupLayout.jstatic_DEFAULT_SIZE(), 184, J.Short.jstatic_MAX_VALUE()])])]), :jm_addContainerGap, [])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addGap, [20, 20, 20]), :jm_addComponent, [JR.get(this, :textJLabel), GroupLayout.jstatic_PREFERRED_SIZE(), 20, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addGap, [30, 30, 30]), :jm_addComponent, [JR.get(this, :jButton1)])])])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_jButton1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setVisible, [false])
        if (JR.get(this, :closeListenerInterface) != nil) do
            JR.call(JR.get(this, :closeListenerInterface), :jm_onClose, [])
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        EventQueue.jm_invokeLater(BasicTextJDialog_Anon_main_1.jnew())
    end)
  end
end


