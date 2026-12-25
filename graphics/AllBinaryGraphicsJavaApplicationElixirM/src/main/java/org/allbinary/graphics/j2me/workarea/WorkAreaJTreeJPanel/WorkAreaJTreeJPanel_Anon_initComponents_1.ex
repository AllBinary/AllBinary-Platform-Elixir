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
# package org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel

defmodule WorkAreaJTreeJPanel_Anon_initComponents_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PopupMenuListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_popupMenuCanceled), do: PopupMenuEvent
  def jparam_type(:jm_popupMenuWillBecomeInvisible), do: PopupMenuEvent
  def jparam_type(:jm_popupMenuWillBecomeVisible), do: PopupMenuEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_popupMenuCanceled(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_popupMenuWillBecomeInvisible(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :jouter), :jm_itemJPopupMenuPopupMenuWillBecomeInvisible, [p_evt])
    end)
  end


  def jm_popupMenuWillBecomeVisible(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :jouter), :jm_itemJPopupMenuPopupMenuWillBecomeVisible, [p_evt])
    end)
  end
end


