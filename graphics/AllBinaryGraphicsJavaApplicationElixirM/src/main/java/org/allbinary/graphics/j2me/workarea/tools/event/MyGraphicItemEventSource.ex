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

defmodule MyGraphicItemEventSource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :command, nil)
    JR.put(this, :treeNode, nil)
    JR.put(this, :angle, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :angle, 0.0)
    nil
  end


  def jnew(p_command, p_treeNode) when (is_binary(p_command) or is_nil(p_command)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_command, p_treeNode)
    this
  end

  def jinit(this, p_command, p_treeNode) when (is_binary(p_command) or is_nil(p_command)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :command, p_command)
        JR.rput(this, :treeNode, p_treeNode)
    end)
  end


  def jnew(p_command, p_angle, p_treeNode) when (is_binary(p_command) or is_nil(p_command)) and is_number(p_angle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_command, p_angle, p_treeNode)
    this
  end

  def jinit(this, p_command, p_angle, p_treeNode) when (is_binary(p_command) or is_nil(p_command)) and is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :command, p_command)
        JR.rput(this, :treeNode, p_treeNode)
        JR.call(this, :jm_setAngle, [p_angle])
    end)
  end


  def jm_getCommand(this) do
    _ = this
    JR.get(this, :command)
  end


  def jm_getTreeNode(this) do
    _ = this
    JR.get(this, :treeNode)
  end


  def jm_getAngle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_setAngle(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angle, p_angle)
    end)
  end
end


