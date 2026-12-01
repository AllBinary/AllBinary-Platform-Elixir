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
# package org.allbinary.game.layer

defmodule VehicleLayerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerInterface, VehiclePropertiesCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRotationAnimationInterface), do: RotationAnimation
  def jparam_type(_), do: nil



  def jm_getGameKeyEventList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGameKeyEventList")})
    end)
  end


  def jm_getSpeedBasicDecimal(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSpeedBasicDecimal")})
    end)
  end


  def jm_isReadyForExplosion(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isReadyForExplosion")})
    end)
  end


  def jm_getRotationAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRotationAnimationInterface")})
    end)
  end


  def jm_setRotationAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationInterface, p_animationInterface)
      throw({:jexception, JR.exception("AbstractMethodError", "setRotationAnimationInterface")})
    end)
  end


  def jm_isDestroyed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isDestroyed")})
    end)
  end


  def jm_isFinish(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isFinish")})
    end)
  end


  def jm_getFinalPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFinalPosition")})
    end)
  end


  def jm_handleFinish(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "handleFinish")})
    end)
  end


  def jm_getGeographicMapCellPositionTracking(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGeographicMapCellPositionTracking")})
    end)
  end


  def jm_getGeographicMapCellHistoryArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGeographicMapCellHistoryArray")})
    end)
  end


  def jm_setGeographicMapCellHistoryArray(this, p_geographicMapCellHistory) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      throw({:jexception, JR.exception("AbstractMethodError", "setGeographicMapCellHistoryArray")})
    end)
  end
end


