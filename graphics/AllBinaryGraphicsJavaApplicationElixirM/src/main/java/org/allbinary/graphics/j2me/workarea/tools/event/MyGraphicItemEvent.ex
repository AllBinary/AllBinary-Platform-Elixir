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
# package org.allbinary.graphics.j2me.workarea.tools.event

defmodule MyGraphicItemEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: EventObject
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


  def jnew(p_source) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_source)
    this
  end

  def jinit(this, p_source) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        EventObject.jinit(this, p_source)
        MyGraphicItemEvent.jinitfields(this)
    end)
  end


  def jm_getSource(this) do
    _ = this
    JR.scall(EventObject, :jm_getSource, [this])
  end


  def jm_toString(this) do
    _ = this
    JR.scall(EventObject, :jm_toString, [this])
  end


  def jm_getCommand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_myEventSource = JR.call(this, :jm_getSource, [])
        throw({:jreturn, JR.call(l_myEventSource, :jm_getCommand, [])})
    end)
  end


  def jm_getTreeNode(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_myEventSource = JR.call(this, :jm_getSource, [])
        throw({:jreturn, JR.call(l_myEventSource, :jm_getTreeNode, [])})
    end)
  end


  def jm_getAngle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_myEventSource = JR.call(this, :jm_getSource, [])
        throw({:jreturn, JR.call(l_myEventSource, :jm_getAngle, [])})
    end)
  end
end


