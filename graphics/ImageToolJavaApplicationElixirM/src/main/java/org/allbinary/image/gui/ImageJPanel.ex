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

defmodule ImageJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: J.Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :isDrawn, false)
    JR.put(this, :bufferedImage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.put(this, :isDrawn, false)
        
    nil
  end


  def jnew(p_bufferedImage) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bufferedImage)
    this
  end

  def jinit(this, p_bufferedImage) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JPanel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :bufferedImage, p_bufferedImage)
        JR.call(this, :jm_setSize, [JR.call(JR.get(this, :bufferedImage), :jm_getWidth, [nil]), JR.call(JR.get(this, :bufferedImage), :jm_getHeight, [nil])])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :isDrawn) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :canvasStrings), :PAINT)])
            JR.call(p_graphics, :jm_drawImage, [JR.get(this, :bufferedImage), 0, 0, JR.call(JR.get(this, :bufferedImage), :jm_getWidth, [nil]), JR.call(JR.get(this, :bufferedImage), :jm_getHeight, [nil]), nil])
            JR.put(this, :isDrawn, true)
        end
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 400, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 300, J.Short.jstatic_MAX_VALUE()])])
    end)
  end
end


