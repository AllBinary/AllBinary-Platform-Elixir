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
# package org.allbinary.graphics.paint

defmodule PaintableComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paintableArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_paintableArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paintableArray)
    this
  end

  def jinit(this, p_paintableArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :paintableArray, p_paintableArray)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n66575 = fn jloop_n66575, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(JR.get(this, :paintableArray), l_index), :jm_paint, [p_graphics])
            jloop_n66575.(jloop_n66575, JR.int32(l_index - 1))
          end
        end
        jloop_n66575.(jloop_n66575, JR.int32(JR.alength(JR.get(this, :paintableArray)) - 1)))
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n66778 = fn jloop_n66778, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(JR.get(this, :paintableArray), l_index), :jm_paintThreed, [p_graphics])
            jloop_n66778.(jloop_n66778, JR.int32(l_index - 1))
          end
        end
        jloop_n66778.(jloop_n66778, JR.int32(JR.alength(JR.get(this, :paintableArray)) - 1)))
    end)
  end
end


