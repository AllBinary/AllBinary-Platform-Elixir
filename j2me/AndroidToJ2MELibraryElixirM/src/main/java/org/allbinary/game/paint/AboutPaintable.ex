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
# package org.allbinary.game.paint

#AndroidToJ2ME
defmodule AboutPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_getInstance, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :ABOUT, nil)
    JR.put(this, :info, nil)
    JR.put(this, :developers, nil)
    JR.put(this, :paintableArray, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :charHeight, 0)
    JR.put(this, :aboutBeginWidth, 0)
    JR.put(this, :infoBeginWidth, nil)
    JR.put(this, :developersBeginWidth, nil)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :ABOUT, JR.get(CanvasStrings.jm_getInstance(), :ABOUT))
        
        
        JR.rput(this, :paintableArray, JR.afrom([this]))
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        
        
        
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jm_getInstance(p_info, p_developers) do
    AboutPaintable.jnew(p_info, p_developers)
  end


  def jnew(p_info, p_developers) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_info, p_developers)
    this
  end

  def jinit(this, p_info, p_developers) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :info, p_info)
        JR.rput(this, :infoBeginWidth, JR.anew(JR.alength(JR.get(this, :info)), 0, "I"))
        JR.rput(this, :developers, p_developers)
        JR.rput(this, :developersBeginWidth, JR.anew(JR.alength(JR.get(this, :developers)), 0, "I"))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :charHeight, JR.call(l_font, :jm_getHeight, []))
        JR.put(this, :aboutBeginWidth, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.get(this, :ABOUT)]), 1)))
        l_infoSize = JR.alength(JR.get(this, :info))
        (jloop_n69515 = fn jloop_n69515, l_index ->
          if (l_index < l_infoSize) do
            JR.aset(JR.get(this, :infoBeginWidth), l_index, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.aget(JR.get(this, :info), l_index)]), 1)))
            jloop_n69515.(jloop_n69515, JR.int32(l_index + 1))
          end
        end
        jloop_n69515.(jloop_n69515, 0))
        l_size = JR.alength(JR.get(this, :developers))
        (jloop_n69725 = fn jloop_n69725, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :developersBeginWidth), l_index, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.aget(JR.get(this, :developers), l_index)]), 1)))
            jloop_n69725.(jloop_n69725, JR.int32(l_index + 1))
          end
        end
        jloop_n69725.(jloop_n69725, 0))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_getPaintableArrayInstance(this) do
    _ = this
    JR.get(this, :paintableArray)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_halfWidth = JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHalfWidth, [])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :ABOUT), JR.int32(l_halfWidth - JR.get(this, :aboutBeginWidth)), JR.int32(2 * JR.get(this, :charHeight)), JR.get(this, :anchor)])
        l_infoSize = JR.alength(JR.get(this, :info))
        (jloop_n70256 = fn jloop_n70256, l_index ->
          if (l_index < l_infoSize) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :info), l_index), JR.int32(l_halfWidth - JR.aget(JR.get(this, :infoBeginWidth), l_index)), JR.int32((JR.int32(4 + l_index)) * JR.get(this, :charHeight)), JR.get(this, :anchor)])
            jloop_n70256.(jloop_n70256, JR.int32(l_index + 1))
          end
        end
        jloop_n70256.(jloop_n70256, 0))
        l_size = JR.alength(JR.get(this, :developers))
        (jloop_n70509 = fn jloop_n70509, l_index ->
          if (l_index < l_size) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :developers), l_index), JR.int32(l_halfWidth - JR.aget(JR.get(this, :developersBeginWidth), l_index)), JR.int32((JR.int32(JR.int32(5 + l_infoSize) + l_index)) * JR.get(this, :charHeight)), JR.get(this, :anchor)])
            jloop_n70509.(jloop_n70509, JR.int32(l_index + 1))
          end
        end
        jloop_n70509.(jloop_n70509, 0))
    end)
  end
end


