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
# package org.allbinary.graphics.j2me.dialog.RotateJDialog

defmodule RotateJDialog_Anon_main_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
        ARunnable.jinit(this)
        RotateJDialog_Anon_main_1.jinitfields(this)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dialog = RotateJDialog.jnew(JFrame.jnew(), true)
        JR.call(l_dialog, :jm_addWindowListener, [RotateJDialog_Anon_main_1_Anon_run_1.jnew()])
        JR.call(l_dialog, :jm_setVisible, [true])
    end)
  end
end


