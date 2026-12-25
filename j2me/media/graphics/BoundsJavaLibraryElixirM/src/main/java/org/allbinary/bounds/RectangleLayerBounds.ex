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
# package org.allbinary.bounds

defmodule RectangleLayerBounds do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerBounds
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: BoundsVisitorInterface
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


  def jnew(p_rectangle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rectangle)
    this
  end

  def jinit(this, p_rectangle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        LayerBounds.jinit(this, p_rectangle)
        RectangleLayerBounds.jinitfields(this)
    end)
  end


  def jm_visit(this, p_boundsVisitorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_boundsVisitorInterface, :jm_getX, []) > JR.call(JR.get(this, :rectangle), :jm_getMaxX, [])) do
            JR.call(p_boundsVisitorInterface, :jm_maxX, [])
        end
        if (JR.call(p_boundsVisitorInterface, :jm_getY, []) > JR.call(JR.get(this, :rectangle), :jm_getMaxY, [])) do
            JR.call(p_boundsVisitorInterface, :jm_maxY, [])
        end
        if (JR.call(p_boundsVisitorInterface, :jm_getX, []) < JR.call(JR.call(JR.get(this, :rectangle), :jm_getPoint, []), :jm_getX, [])) do
            JR.call(p_boundsVisitorInterface, :jm_minX, [])
        end
        if (JR.call(p_boundsVisitorInterface, :jm_getY, []) < JR.call(JR.call(JR.get(this, :rectangle), :jm_getPoint, []), :jm_getY, [])) do
            JR.call(p_boundsVisitorInterface, :jm_minY, [])
        end
    end)
  end
end


