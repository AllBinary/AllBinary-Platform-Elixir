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

defmodule MotionJ2MEDefaultGameInputMapping do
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
        MotionJ2MEDefaultGameInputMapping.jinitfields(this)
        l_inputToGameKeyMapping = JR.call(this, :jm_getInputMapping, [])
        l_gameKeyFactory = GameKeyFactory.jm_getInstance()
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_gameKeyFactory, :KEY_NUM2)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_gameKeyFactory, :KEY_NUM4)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_gameKeyFactory, :KEY_NUM6)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_gameKeyFactory, :KEY_NUM8)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_gameKeyFactory, :GAME_A)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM3), JR.get(l_gameKeyFactory, :GAME_B)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_gameKeyFactory, :GAME_C)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_gameKeyFactory, :GAME_D)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEVEL_DOWN), JR.get(l_gameKeyFactory, :LEVEL_DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEVEL_UP), JR.get(l_gameKeyFactory, :LEVEL_UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_gameKeyFactory, :UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_gameKeyFactory, :DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_gameKeyFactory, :LEFT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_gameKeyFactory, :RIGHT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_POUND), JR.get(l_gameKeyFactory, :KEY_POUND)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_STAR), JR.get(l_gameKeyFactory, :KEY_STAR)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_gameKeyFactory, :KEY_NUM1)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM3), JR.get(l_gameKeyFactory, :KEY_NUM3)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM5), JR.get(l_gameKeyFactory, :KEY_NUM5)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM7), JR.get(l_gameKeyFactory, :KEY_NUM7)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM9), JR.get(l_gameKeyFactory, :KEY_NUM9)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM0), JR.get(l_gameKeyFactory, :KEY_NUM0)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_gameKeyFactory, :FIRE)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(TouchMotionGestureFactory.jm_getInstance(), :UP)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(TouchMotionGestureFactory.jm_getInstance(), :DOWN)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(TouchMotionGestureFactory.jm_getInstance(), :LEFT)])
        JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(TouchMotionGestureFactory.jm_getInstance(), :RIGHT)])
        l_basicTouchInputFactory = BasicTouchInputFactory.jm_getInstance()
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
    end)
  end
end


