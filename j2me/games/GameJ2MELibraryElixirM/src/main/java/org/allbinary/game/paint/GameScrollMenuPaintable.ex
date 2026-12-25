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

defmodule GameScrollMenuPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicGameDemoPaintable
  def jinterfaces(), do: [ColorChangeListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_setColor), do: BasicColor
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


  def jnew(p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface, p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface, p_basicColor)
    this
  end

  def jinit(this, p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicGameDemoPaintable.jinit(this, p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface)
        GameScrollMenuPaintable.jinitfields(this)
        JR.call(this, :jm_setColor, [p_basicColor])
        JR.call(ColorChangeEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_setState(this, p_state) when is_integer(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setCurrentStatePaintable, [JR.call(this, :jm_getMainDemoStatePaintable, [])])
    end)
  end

  def jm_setState(this, a1), do: JR.scall(BasicGameDemoPaintable, :jm_setState, [this, a1])


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_mainGameDemoStatePaintable = JR.call(this, :jm_getMainDemoStatePaintable, [])
        l_formPaintable = JR.call(l_mainGameDemoStatePaintable, :jm_getMenuPaintableInterface, [])
        l_scrollSelectionForm = JR.call(l_formPaintable, :jm_getForm, [])
        JR.call(JR.call(l_mainGameDemoStatePaintable, :jm_getOwnershipPaintableInterface, []), :jm_setBasicColorP, [p_basicColor])
        JR.call(l_scrollSelectionForm, :jm_setButtonBasicColor, [p_basicColor])
        JR.lset(f, :item, nil)
        JR.lset(f, :stringComponent, nil)
        (jloop_n74714 = fn jloop_n74714, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :item, JR.call(l_scrollSelectionForm, :jm_get, [l_index]))
            JR.lset(f, :stringComponent, JR.call(JR.lget(f, :item), :jm_getLabelStringComponent, []))
            if (JR.lget(f, :stringComponent) != nil) do
                JR.call(JR.lget(f, :stringComponent), :jm_setForegroundBasicColor, [p_basicColor])
            end
            jloop_n74714.(jloop_n74714, JR.int32(l_index - 1))
          end
        end
        jloop_n74714.(jloop_n74714, JR.int32(JR.call(l_scrollSelectionForm, :jm_size, []) - 1)))
    end)
  end
end


