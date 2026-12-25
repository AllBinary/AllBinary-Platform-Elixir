# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item

defmodule RTSLayerCostAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jinterfaces(), do: [TechEventListenerInterface, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onTechEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :DOLLAR, nil)
    JR.put(this, :image, nil)
    JR.put(this, :layerInterfaceFactoryInterface, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :costString, nil)
    JR.put(this, :len, 0)
    JR.put(this, :adjustedCostX, 0)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(10000))
        JR.rput(this, :DOLLAR, "$")
        
        
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :costString, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        
        
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jnew(p_image, p_layerInterfaceFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_layerInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_image, p_layerInterfaceFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :image, p_image)
        JR.rput(this, :layerInterfaceFactoryInterface, p_layerInterfaceFactoryInterface)
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.put(this, :adjustedCostX, JR.call(l_font, :jm_stringWidth, [JR.get(this, :DOLLAR)]))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_onEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onTechEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_update, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "onTechEvent", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :len, 0)
        JR.rput(this, :costString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.call(JR.get(this, :layerInterfaceFactoryInterface), :jm_getCost, [])]))
        JR.put(this, :len, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.scall(Animation, :jm_paintXY, [this, p_graphics, p_x, p_y])
        l_adjustedCostY = JR.int32(JR.call(JR.get(this, :image), :jm_getHeight, []) - JR.get(this, :fontHeight))
        l_xa = JR.int32(p_x + 2)
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :DOLLAR), l_xa, JR.int32(p_y + l_adjustedCostY), 0])
        JR.call(p_graphics, :jm_drawChars, [JR.get(this, :costString), 0, JR.get(this, :len), JR.int32(p_x + JR.get(this, :adjustedCostX)), JR.int32(p_y + l_adjustedCostY), 0])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


