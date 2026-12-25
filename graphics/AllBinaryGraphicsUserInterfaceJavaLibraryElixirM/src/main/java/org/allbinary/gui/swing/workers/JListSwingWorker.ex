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
# package org.allbinary.gui.swing.workers

defmodule JListSwingWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SwingWorker
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setJList), do: JList
  def jparam_type(:jm_setListModel), do: ListModel
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jList, nil)
    JR.put(this, :listModel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jList, p_listModel) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jList, p_listModel)
    this
  end

  def jinit(this, p_jList, p_listModel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      SwingWorker.jinit(this)
      jinitfields(this)
        __MODULE__.jm_setJList(this, p_jList)
        __MODULE__.jm_setListModel(this, p_listModel)
    end)
  end


  def jm_doInBackground(this) do
    _ = this
    nil
  end


  def jm_done(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getJList(this), :jm_setModel, [__MODULE__.jm_getListModel(this)])
    end)
  end


  def jm_getJList(this) do
    _ = this
    JR.get(this, :jList)
  end


  def jm_setJList(this, p_jList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jList, p_jList)
    end)
  end


  def jm_getListModel(this) do
    _ = this
    JR.get(this, :listModel)
  end


  def jm_setListModel(this, p_listModel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :listModel, p_listModel)
    end)
  end
end


