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
# package org.allbinary.graphics.j2me.dialog

defmodule NewWorkAreaJDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JDialog
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_closeDialog), do: J.WindowEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :parent, nil)
    JR.put(this, :dimension, nil)
    JR.put(this, :xSizeJTextField, nil)
    JR.put(this, :ySizeJTextField, nil)
    JR.put(this, :nameJTextField, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_parent, p_modal, p_dimension, p_newName) when is_boolean(p_modal) and (is_binary(p_newName) or is_nil(p_newName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_modal, p_dimension, p_newName)
    this
  end

  def jinit(this, p_parent, p_modal, p_dimension, p_newName) when is_boolean(p_modal) and (is_binary(p_newName) or is_nil(p_newName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JDialog.jinit(this, p_parent, p_modal)
        NewWorkAreaJDialog.jinitfields(this)
        try do
            __MODULE__.jm_initComponents(this)
            JR.rput(this, :parent, p_parent)
            JR.rput(this, :xSizeJTextField, JTextField.jnew("12"))
            JR.rput(this, :ySizeJTextField, JTextField.jnew("12"))
            JR.rput(this, :nameJTextField, JTextField.jnew(p_newName))
            JR.rput(this, :dimension, p_dimension)
            l_submitButton = JButton.jnew("Ok")
            JR.call(l_submitButton, :jm_addActionListener, [NewWorkAreaJDialog_Anon_init_1.jnew(this)])
            JR.call(this, :jm_setSize, [150, 100])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_setLayout, [J.GridLayout.jnew(5, 2)])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JLabel.jnew("Please enter")])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JLabel.jnew(" the size.")])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JLabel.jnew("Name:")])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JR.get(this, :nameJTextField)])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JLabel.jnew("X: ")])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JR.get(this, :xSizeJTextField)])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JLabel.jnew("Y: ")])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [JR.get(this, :ySizeJTextField)])
            JR.call(JR.call(this, :jm_getContentPane, []), :jm_add, [l_submitButton])
            JR.call(this, :jm_show, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_disposeNewDialog(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_canvasWidth = JR.call(JR.get(this, :xSizeJTextField), :jm_getText, [])
            l_canvasHeight = JR.call(JR.get(this, :ySizeJTextField), :jm_getText, [])
            l_newName = JR.call(JR.get(this, :nameJTextField), :jm_getText, [])
            if (l_newName == nil) do
                throw({:jexception, GraphicsException.jnew("No Name", this, "disposeNewDialog")})
            end
            l_workAreaJPanel = WorkAreaJPanel.jnew(l_newName, JR.get(this, :dimension), JR.call(l_canvasWidth, :jm_intValue, []), JR.call(l_canvasHeight, :jm_intValue, []))
            JR.call(l_workAreaJPanel, :jm_setLayout, [J.GridLayout.jnew(1, 1)])
            JR.call(JR.get(this, :parent), :jm_add, [l_workAreaJPanel])
            JR.call(this, :jm_dispose, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.implicit(this, __MODULE__, :jm_addWindowListener, [NewWorkAreaJDialog_Anon_initComponents_1.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_closeDialog(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.implicit(this, __MODULE__, :jm_setVisible, [false])
        JR.implicit(this, __MODULE__, :jm_dispose, [])
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            JR.call(NewWorkAreaJDialog.jnew(MyFrame.jnew(), true, Dimension.jnew(100, 100), "testing"), :jm_show, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


