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

  def jrc(), do: 1
  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BuildingInfoHudPaintable.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :HEALTH, "Health:")
        
        
        
        
        JR.rput(this, :rtsLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.put(this, :currentHealth, 0)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BuildingInfoHudPaintable.jstatic_instance()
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
        l_numberStringHudFactory = NumberStringHudFactory.jm_getInstance()
        JR.lset(f, :productivityHud, JR.get(l_numberStringHudFactory, :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :efficiencyHud, JR.get(l_numberStringHudFactory, :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :healthHud, JR.get(l_numberStringHudFactory, :NULL_NUMBER_STRING_HUD))
        JR.lset(f, :maxHealthHud, JR.get(l_numberStringHudFactory, :NULL_NUMBER_STRING_HUD))
        try do
            l_basicHudFactory = BasicHudFactory.jm_getInstance()
            l_basicColor = JR.call(this, :jm_getBasicColorP, [])
            l_textX = JR.get(this, :textX)
            l_y = JR.get(this, :y)
            JR.lset(f, :productivityHud, BuildingNumberHud.jnew("Productivity:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 1, 0, true))
            JR.lset(f, :efficiencyHud, BuildingNumberHud.jnew("Efficiency:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 2, 0, false))
            JR.lset(f, :healthHud, BuildingNumberHud.jnew(JR.get(this, :HEALTH), 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, 0, true))
            JR.lset(f, :maxHealthHud, BuildingNumberHud.jnew("/ ", 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, JR.int32(JR.string_length(JR.get(this, :HEALTH)) + 1), false))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :productivityHud, JR.lget(f, :productivityHud))
        JR.rput(this, :efficiencyHud, JR.lget(f, :efficiencyHud))
        JR.rput(this, :healthHud, JR.lget(f, :healthHud))
        JR.rput(this, :maxHealthHud, JR.lget(f, :maxHealthHud))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_totalLength = JR.int32(JR.string_length(JR.get(this, :HEALTH)) + JR.call(MathUtil.jm_getInstance(), :jm_getTotalDigits, [JR.get(this, :currentHealth)]))
        JR.call(JR.get(this, :maxHealthHud), :jm_setX, [JR.add(JR.get(this, :textX), MyFontProcessor.jm_defaultStringWidth(l_font, l_totalLength))])
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_setBasicColorP, [this, p_basicColor])
        JR.call(JR.get(this, :productivityHud), :jm_setBasicColorP, [p_basicColor])
        JR.call(JR.get(this, :efficiencyHud), :jm_setBasicColorP, [p_basicColor])
        JR.call(JR.get(this, :healthHud), :jm_setBasicColorP, [p_basicColor])
        JR.call(JR.get(this, :maxHealthHud), :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :productivityHud), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :efficiencyHud), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :healthHud), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :maxHealthHud), :jm_paint, [p_graphics])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [p_graphics, JR.get(this, :imageX), JR.get(this, :y)])
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buildingLayer = JR.get(this, :rtsLayer)
        JR.call(this, :jm_setName, [JR.call(l_buildingLayer, :jm_getName, [])])
        JR.call(this, :jm_setAnimationInterface, [JR.call(l_buildingLayer, :jm_getVerticleBuildAnimationInterface, [])])
        JR.call(JR.get(this, :productivityHud), :jm_set, [JR.call(l_buildingLayer, :jm_getProductivity, [])])
        JR.call(JR.get(this, :efficiencyHud), :jm_set, [div(JR.call(l_buildingLayer, :jm_getEfficiency, []), 100)])
        JR.put(this, :currentHealth, JR.call(JR.call(l_buildingLayer, :jm_getHealthInterface, []), :jm_getHealth, []))
        JR.call(JR.get(this, :healthHud), :jm_set, [JR.get(this, :currentHealth)])
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.call(JR.get(this, :maxHealthHud), :jm_set, [JR.call(JR.call(l_buildingLayer, :jm_getHealthInterface, []), :jm_getMaxHealth, [])])
    end)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rtsLayer, p_rtsLayer)
    end)
  end
end


