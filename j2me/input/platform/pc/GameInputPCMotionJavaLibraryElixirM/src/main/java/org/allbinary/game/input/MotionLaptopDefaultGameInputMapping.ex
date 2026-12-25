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
# package org.allbinary.game.input

defmodule MotionLaptopDefaultGameInputMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PersistentInputMapping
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PersistentInputMapping.jinit(this, JR.get(GamePersistanceStrings.jm_getInstance(), :DEFAULT_INPUT_MAPPING_RECORD_ID))
        MotionLaptopDefaultGameInputMapping.jinitfields(this)
        l_pcKeyFactory = PCKeyFactory.jm_getInstance()
        l_inputToGameKeyMapping = JR.call(this, :jm_getInputMapping, [])
        l_gameKeyFactory = GameKeyFactory.jm_getInstance()
        l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
        l_basicTouchInputFactory = BasicTouchInputFactory.jm_getInstance()
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :FIRE), JR.get(l_pcKeyFactory, :ENTER)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_pcKeyFactory, :FOUR)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_pcKeyFactory, :_P)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_pcKeyFactory, :p)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :DPAD_UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :DPAD_DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :DPAD_LEFT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :DPAD_RIGHT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_pcKeyFactory, :_Y)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_pcKeyFactory, :_I)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :_U)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :_H)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :_J)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :_N)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM5), JR.get(l_pcKeyFactory, :_M)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_pcKeyFactory, :y)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_pcKeyFactory, :i)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :u)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :h)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :j)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :n)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM5), JR.get(l_pcKeyFactory, :m)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_pcKeyFactory, :_Q)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_pcKeyFactory, :_E)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :_W)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :_A)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :_D)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :_S)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM5), JR.get(l_pcKeyFactory, :_X)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_pcKeyFactory, :q)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_pcKeyFactory, :e)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :w)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :a)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :d)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :s)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM5), JR.get(l_pcKeyFactory, :x)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_touchMotionGestureFactory, :UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_touchMotionGestureFactory, :DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_touchMotionGestureFactory, :LEFT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_touchMotionGestureFactory, :RIGHT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_basicTouchInputFactory, :UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_basicTouchInputFactory, :LEFT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_basicTouchInputFactory, :RIGHT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_basicTouchInputFactory, :DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM0), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_FIVE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_FOUR)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_THREE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_TWO)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM3), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_ONE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM2), JR.get(l_basicTouchInputFactory, :SPECIAL_BUTTON_SIX)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM3), JR.get(l_pcKeyFactory, :THREE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM0), JR.get(l_pcKeyFactory, :ZERO)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM0), JR.get(l_pcKeyFactory, :ONE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM0), JR.get(l_pcKeyFactory, :SPACE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_POUND), JR.get(l_pcKeyFactory, :DEL)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_POUND), JR.get(l_pcKeyFactory, :TWO)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_STAR), JR.get(l_pcKeyFactory, :ESCAPE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_STAR), JR.get(l_pcKeyFactory, :STAR)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEVEL_DOWN), JR.get(l_pcKeyFactory, :COMMA)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEVEL_UP), JR.get(l_pcKeyFactory, :PERIOD)])
    end)
  end
end


