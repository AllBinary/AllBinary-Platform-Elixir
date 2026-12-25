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
# package org.allbinary.graphics.pipeline

defmodule GraphicsPipeline do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicGraphicsPipeline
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


  def jnew(p_points) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_points)
    this
  end

  def jinit(this, p_points) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicGraphicsPipeline.jinit(this, p_points)
        GraphicsPipeline.jinitfields(this)
    end)
  end


  def jm_rotateTheta(this, p_aTheta) when is_number(p_aTheta) do
    p_aTheta = p_aTheta * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_newVector = BasicArrayListD.jnew()
        l_size = JR.call(JR.get(this, :pointBasicArrayList), :jm_size, [])
        (jloop_n67027 = fn jloop_n67027, l_index ->
          if (l_index < l_size) do
            l_secondPoint = JR.call(JR.get(this, :pointBasicArrayList), :jm_get, [l_index])
            l_secondX = ((((JR.call(l_secondPoint, :jm_getX, []) * 1.0) * :math.cos(p_aTheta))) - (((JR.call(l_secondPoint, :jm_getY, []) * 1.0) * :math.sin(p_aTheta))))
            l_secondY = ((((JR.call(l_secondPoint, :jm_getX, []) * 1.0) * :math.sin(p_aTheta))) + (((JR.call(l_secondPoint, :jm_getY, []) * 1.0) * :math.cos(p_aTheta))))
            l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [(JR.int32(JR.d2i(l_secondX))), (JR.int32(JR.d2i(l_secondY)))])
            JR.call(l_newVector, :jm_add, [l_point])
            jloop_n67027.(jloop_n67027, JR.int32(l_index + 1))
          end
        end
        jloop_n67027.(jloop_n67027, 0))
        JR.rput(this, :pointBasicArrayList, l_newVector)
    end)
  end

  def jm_rotateTheta(this, a1), do: JR.scall(BasicGraphicsPipeline, :jm_rotateTheta, [this, a1])
end


