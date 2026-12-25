# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.gui.SpriteSplitterImageJPanel

defmodule SpriteSplitterImageJPanel_Anon_initComponents_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: J.Graphics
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
        JPanel.jinit(this)
        SpriteSplitterImageJPanel_Anon_initComponents_1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(JR.get(this, :jouter), :result) != nil) do
            JR.call(p_graphics, :jm_drawImage, [JR.get(JR.get(this, :jouter), :result), 0, 0, JR.call(JR.get(JR.get(this, :jouter), :result), :jm_getWidth, [nil]), JR.call(JR.get(JR.get(this, :jouter), :result), :jm_getHeight, [nil]), nil])
        end
    end)
  end
end


