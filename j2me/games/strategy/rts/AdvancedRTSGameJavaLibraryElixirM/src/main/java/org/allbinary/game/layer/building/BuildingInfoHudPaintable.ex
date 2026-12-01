# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.building

defmodule BuildingInfoHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BuildingInfoHudPaintable.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :HEALTH, nil)
    JR.put(this, :productivityHud, nil)
    JR.put(this, :efficiencyHud, nil)
    JR.put(this, :healthHud, nil)
    JR.put(this, :maxHealthHud, nil)
    JR.put(this, :rtsLayer, nil)
    JR.put(this, :currentHealth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :HEALTH, "Health:")
        
        
        
        
        JR.put(this, :rtsLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.put(this, :currentHealth, 0)
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BuildingInfoHudPaintable.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      SelectionHudPaintable.jinit(this)
      jinitfields(this)
        JR.lset(f, :numberStringHudFactory, NumberStringHudFactory.jm_getInstance())
        JR.lset(f, :productivityHud, JR.get(JR.lget(f, :numberStringHudFactory), :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :efficiencyHud, JR.get(JR.lget(f, :numberStringHudFactory), :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :healthHud, JR.get(JR.lget(f, :numberStringHudFactory), :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :maxHealthHud, JR.get(JR.lget(f, :numberStringHudFactory), :NULL_NUMBER_STRING_HUD))
        try do
            JR.lset(f, :basicHudFactory, BasicHudFactory.jm_getInstance())
            JR.lset(f, :basicColor, JR.call(this, :jm_getBasicColorP, []))
            JR.lset(f, :textX, JR.get(this, :textX))
            JR.lset(f, :y, JR.get(this, :y))
            JR.lset(f, :productivityHud, BuildingNumberHud.jnew("Productivity:", 999, JR.lget(f, :basicHudFactory), JR.lget(f, :basicColor), JR.lget(f, :textX), JR.lget(f, :y), 1, 0, true))
            JR.lset(f, :efficiencyHud, BuildingNumberHud.jnew("Efficiency:", 999, JR.lget(f, :basicHudFactory), JR.lget(f, :basicColor), JR.lget(f, :textX), JR.lget(f, :y), 2, 0, false))
            JR.lset(f, :healthHud, BuildingNumberHud.jnew(JR.get(this, :HEALTH), 99999, JR.lget(f, :basicHudFactory), JR.lget(f, :basicColor), JR.lget(f, :textX), JR.lget(f, :y), 3, 0, true))
            JR.lset(f, :maxHealthHud, BuildingNumberHud.jnew("/ ", 99999, JR.lget(f, :basicHudFactory), JR.lget(f, :basicColor), JR.lget(f, :textX), JR.lget(f, :y), 3, JR.int32(byte_size(JR.get(this, :HEALTH)) + 1), false))
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
        end
        JR.put(this, :productivityHud, JR.lget(f, :productivityHud))
        JR.put(this, :efficiencyHud, JR.lget(f, :efficiencyHud))
        JR.put(this, :healthHud, JR.lget(f, :healthHud))
        JR.put(this, :maxHealthHud, JR.lget(f, :maxHealthHud))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.lset(f, :totalLength, JR.add(byte_size(JR.get(this, :HEALTH)), JR.call(MathUtil.jm_getInstance(), :jm_getTotalDigits, [JR.get(this, :currentHealth)])))
        JR.call(JR.get(this, :maxHealthHud), :jm_setX, [JR.add(JR.get(this, :textX), MyFontProcessor.jm_defaultStringWidth(JR.lget(f, :font), JR.lget(f, :totalLength)))])
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicColor, p_basicColor)
        JR.scall(SelectionHudPaintable, :jm_setBasicColorP, [this, JR.lget(f, :basicColor)])
        JR.call(JR.get(this, :productivityHud), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
        JR.call(JR.get(this, :efficiencyHud), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
        JR.call(JR.get(this, :healthHud), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
        JR.call(JR.get(this, :maxHealthHud), :jm_setBasicColorP, [JR.lget(f, :basicColor)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(SelectionHudPaintable, :jm_paint, [this, JR.lget(f, :graphics)])
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [JR.lget(f, :graphics)])
        JR.call(JR.get(this, :productivityHud), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(JR.get(this, :efficiencyHud), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(JR.get(this, :healthHud), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(JR.get(this, :maxHealthHud), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [JR.lget(f, :graphics), JR.get(this, :imageX), JR.get(this, :y)])
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :buildingLayer, JR.get(this, :rtsLayer))
        JR.call(this, :jm_setName, [JR.call(JR.lget(f, :buildingLayer), :jm_getName, [])])
        JR.call(this, :jm_setAnimationInterface, [JR.call(JR.lget(f, :buildingLayer), :jm_getVerticleBuildAnimationInterface, [])])
        JR.call(JR.get(this, :productivityHud), :jm_set, [JR.call(JR.lget(f, :buildingLayer), :jm_getProductivity, [])])
        JR.call(JR.get(this, :efficiencyHud), :jm_set, [JR.divide(JR.call(JR.lget(f, :buildingLayer), :jm_getEfficiency, []), 100)])
        JR.put(this, :currentHealth, JR.call(JR.call(JR.lget(f, :buildingLayer), :jm_getHealthInterface, []), :jm_getHealth, []))
        JR.call(JR.get(this, :healthHud), :jm_set, [JR.get(this, :currentHealth)])
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.call(JR.get(this, :maxHealthHud), :jm_set, [JR.call(JR.call(JR.lget(f, :buildingLayer), :jm_getHealthInterface, []), :jm_getMaxHealth, [])])
    end)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.put(this, :rtsLayer, JR.lget(f, :rtsLayer))
    end)
  end
end


