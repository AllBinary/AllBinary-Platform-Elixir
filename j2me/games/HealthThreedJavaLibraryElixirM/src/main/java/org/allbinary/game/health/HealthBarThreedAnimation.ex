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
# package org.allbinary.game.health

defmodule HealthBarThreedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HealthBarAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rectangle, nil)
    JR.put(this, :basicColorFactory_pHealthBarThreedAnimation, nil)
    JR.put(this, :object3dProcessor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :basicColorFactory_pHealthBarThreedAnimation, BasicColorFactory.jm_getInstance())
        JR.rput(this, :object3dProcessor, JR.call(Object3dProcessorUtil.jm_getInstance(), :jm_getInstanceObject3dProcessor, []))
    nil
  end


  def jnew(p_layerInterface, p_location) when is_integer(p_location) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface, p_location)
    this
  end

  def jinit(this, p_layerInterface, p_location) when is_integer(p_location) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HealthBarAnimation.jinit(this, p_layerInterface, p_location)
        HealthBarThreedAnimation.jinitfields(this)
        JR.rput(this, :basicColor, JR.get(JR.get(this, :basicColorFactory_pHealthBarThreedAnimation), :GREEN))
        JR.rput(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        JR.rput(this, :rectangle, Rectangle.jnew(0, 0, 1, 1, JR.get(this, :basicColor)))
        JR.call(JR.get(this, :rectangle), :jm_setDoubleSidedEnabled, [true])
        JR.call(JR.get(this, :rectangle), :jm_setNormalsEnabled, [false])
        JR.call(JR.get(this, :rectangle), :jm_setTexturesEnabled, [false])
    end)
  end


  def jm_updateColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_colorBufferList = JR.call(JR.call(JR.get(this, :rectangle), :jm_getVertices, []), :jm_getColor4BufferList, [])
        l_size = JR.call(l_colorBufferList, :jm_size, [])
        JR.lset(f, :index, l_size)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(l_colorBufferList, :jm_set, [JR.lget(f, :index), JR.get(this, :basicColor)])
        end)
    end)
  end


  def jm_updateSize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_number3dBufferList = JR.call(JR.call(JR.get(this, :rectangle), :jm_getVertices, []), :jm_getPointsOnFacesNumber3dBufferList, [])
        l_width = JR.get(this, :x2)
        l_height = (JR.get(this, :thickness) * 2)
        l_segsH = 1
        l_segsW = 1
        JR.lset(f, :row, 0)
        JR.lset(f, :col, 0)
        l_w = JR.f32(JR.i2f(JR.idiv(l_width, l_segsW)))
        l_h = JR.f32(JR.i2f(JR.idiv(l_height, l_segsH)))
        l_width5 = JR.f32((JR.i2f(l_width) / 2.0))
        l_height5 = JR.f32((JR.i2f(l_height) / 2.0))
        JR.lset(f, :index, 0)
        JR.lset(f, :row, 0)
        JR.jfor(fn -> (JR.lget(f, :row) <= l_segsH) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
            JR.lset(f, :col, 0)
            JR.jfor(fn -> (JR.lget(f, :col) <= l_segsW) end, fn -> JR.lpostinc(f, :col, 1, :int32) end, fn ->
                JR.call(l_number3dBufferList, :jm_set, [JR.lpostinc(f, :index, 1, :int32), ((JR.i2f(JR.lget(f, :col)) * l_w) - l_width5), ((JR.i2f(JR.lget(f, :row)) * l_h) - l_height5), 0.0])
            end)
        end)
    end)
  end


  def jm_onHealthChange(this, p_newX2) when is_integer(p_newX2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(HealthBarAnimation, :jm_onHealthChange, [this, p_newX2])
        __MODULE__.jm_updateColor(this)
        __MODULE__.jm_updateSize(this)
    end)
  end

  def jm_onHealthChange(this, a1), do: JR.scall(HealthBarAnimation, :jm_onHealthChange, [this, a1])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_openGLESGraphics = p_graphics
        l_gl = JR.call(l_openGLESGraphics, :jm_getGl10, [])
        l_viewPosition = JR.call(JR.get(this, :allbinaryLayer), :jm_getViewPosition, [])
        l_positionNumber3d = JR.call(JR.get(this, :rectangle), :jm_getPosition, [])
        JR.rput(l_positionNumber3d, :x, -(JR.f32(JR.call(l_viewPosition, :jm_getX, []))))
        JR.rput(l_positionNumber3d, :z, -(JR.f32(JR.call(l_viewPosition, :jm_getY, []))))
        JR.rput(l_positionNumber3d, :y, JR.add(JR.call(l_viewPosition, :jm_getZ, []), JR.call(JR.get(this, :allbinaryLayer), :jm_getHeight, [])))
        JR.call(JR.get(this, :object3dProcessor), :jm_drawObject, [l_gl, JR.get(this, :rectangle)])
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(HealthBarAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


