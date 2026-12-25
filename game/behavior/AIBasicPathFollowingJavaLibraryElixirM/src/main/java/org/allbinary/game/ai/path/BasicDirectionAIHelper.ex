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
# package org.allbinary.game.ai.path

defmodule BasicDirectionAIHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAIKeyPressed), do: J.Integer
  def jparam_type(:jm_getAIKeyPressedFromDirection), do: Direction
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :angleInfo, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_name, p_angleInfo) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_angleInfo)
    this
  end

  def jinit(this, p_name, p_angleInfo) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :angleInfo, p_angleInfo)
    end)
  end


  def jm_turnAI(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :keyDirection, -1)
        l_directionAngle = JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getFrameAngle, [p_frame])
        l_angle = JR.call(JR.get(this, :angleInfo), :jm_getAngle, [])
        l_degrees = JR.jabs(JR.int32(l_directionAngle - JR.int32(l_angle)))
        if (l_degrees < 180) do
            if (JR.int32(l_angle) > l_directionAngle) do
                JR.lset(f, :keyDirection, MidpCanvas.jstatic_LEFT())
            else
                if (JR.int32(l_angle) < l_directionAngle) do
                JR.lset(f, :keyDirection, MidpCanvas.jstatic_RIGHT())
            end
            end
        else
            if (JR.int32(l_angle) > l_directionAngle) do
                JR.lset(f, :keyDirection, MidpCanvas.jstatic_RIGHT())
            else
                if (JR.int32(l_angle) < l_directionAngle) do
                JR.lset(f, :keyDirection, MidpCanvas.jstatic_LEFT())
            end
            end
        end
        throw({:jreturn, JR.lget(f, :keyDirection)})
    end)
  end


  def jm_getAIKeyPressed(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.int16(JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getFrameAngle, [JR.call(p_frame, :jm_intValue, [])]))
        if (JR.call(JR.get(this, :angleInfo), :jm_getAngle, []) != l_angle) do
            throw({:jreturn, __MODULE__.jm_turnAI(this, JR.call(p_frame, :jm_intValue, []))})
        else
            throw({:jreturn, MidpCanvas.jstatic_UP()})
        end
    end)
  end


  def jm_getAIKeyPressedFromDirection(this, p_geographicMapDirectionData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :keyDirection, -1)
        l_angleIncrementInfo = JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, [])
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (p_geographicMapDirectionData == JR.get(l_directionFactory, :DOWN)) do
            JR.lset(f, :keyDirection, __MODULE__.jm_getAIKeyPressed(this, JR.get(l_angleIncrementInfo, :DOWN_FRAME)))
        else
            if (p_geographicMapDirectionData == JR.get(l_directionFactory, :UP)) do
            JR.lset(f, :keyDirection, __MODULE__.jm_getAIKeyPressed(this, JR.get(l_angleIncrementInfo, :UP_FRAME)))
        else
            if (p_geographicMapDirectionData == JR.get(l_directionFactory, :LEFT)) do
            JR.lset(f, :keyDirection, __MODULE__.jm_getAIKeyPressed(this, JR.get(l_angleIncrementInfo, :LEFT_FRAME)))
        else
            if (p_geographicMapDirectionData == JR.get(l_directionFactory, :RIGHT)) do
            JR.lset(f, :keyDirection, __MODULE__.jm_getAIKeyPressed(this, JR.get(l_angleIncrementInfo, :RIGHT_FRAME)))
        end
        end
        end
        end
        throw({:jreturn, JR.lget(f, :keyDirection)})
    end)
  end


  def jm_getAngleInfoP(this) do
    _ = this
    JR.get(this, :angleInfo)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


