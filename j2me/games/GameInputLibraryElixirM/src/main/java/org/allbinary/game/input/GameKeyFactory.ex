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

defmodule GameKeyFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NONE, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :KEY_POUND, nil)
    JR.put(this, :KEY_STAR, nil)
    JR.put(this, :KEY_NUM0, nil)
    JR.put(this, :KEY_NUM1, nil)
    JR.put(this, :KEY_NUM2, nil)
    JR.put(this, :KEY_NUM3, nil)
    JR.put(this, :KEY_NUM4, nil)
    JR.put(this, :KEY_NUM5, nil)
    JR.put(this, :KEY_NUM6, nil)
    JR.put(this, :KEY_NUM7, nil)
    JR.put(this, :KEY_NUM8, nil)
    JR.put(this, :KEY_NUM9, nil)
    JR.put(this, :GAME_A, nil)
    JR.put(this, :GAME_B, nil)
    JR.put(this, :GAME_C, nil)
    JR.put(this, :GAME_D, nil)
    JR.put(this, :FIRE, nil)
    JR.put(this, :LEVEL_DOWN, nil)
    JR.put(this, :LEVEL_UP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NONE, GameKey.jnew(JR.int32(JR.get(InputFactory.jm_getInstance(), :MAX) - 1), "None"))
        JR.rput(this, :UP, GameKey.jnew(MidpCanvas.jstatic_UP(), JR.get(CommonPhoneStrings.jm_getInstance(), :UP)))
        JR.rput(this, :DOWN, GameKey.jnew(MidpCanvas.jstatic_DOWN(), JR.get(CommonPhoneStrings.jm_getInstance(), :DOWN)))
        JR.rput(this, :LEFT, GameKey.jnew(MidpCanvas.jstatic_LEFT(), JR.get(CommonPhoneStrings.jm_getInstance(), :LEFT)))
        JR.rput(this, :RIGHT, GameKey.jnew(MidpCanvas.jstatic_RIGHT(), JR.get(CommonPhoneStrings.jm_getInstance(), :RIGHT)))
        JR.rput(this, :KEY_POUND, GameKey.jnew(MidpCanvas.jstatic_KEY_POUND(), "POUND"))
        JR.rput(this, :KEY_STAR, GameKey.jnew(MidpCanvas.jstatic_KEY_STAR(), "STAR"))
        JR.rput(this, :KEY_NUM0, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM0(), JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)))
        JR.rput(this, :KEY_NUM1, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM1(), JR.get(CommonPhoneStrings.jm_getInstance(), :ONE)))
        JR.rput(this, :KEY_NUM2, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM2(), JR.get(CommonPhoneStrings.jm_getInstance(), :TWO)))
        JR.rput(this, :KEY_NUM3, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM3(), JR.get(CommonPhoneStrings.jm_getInstance(), :THREE)))
        JR.rput(this, :KEY_NUM4, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM4(), JR.get(CommonPhoneStrings.jm_getInstance(), :FOUR)))
        JR.rput(this, :KEY_NUM5, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM5(), JR.get(CommonPhoneStrings.jm_getInstance(), :FIVE)))
        JR.rput(this, :KEY_NUM6, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM6(), JR.get(CommonPhoneStrings.jm_getInstance(), :SIX)))
        JR.rput(this, :KEY_NUM7, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM7(), JR.get(CommonPhoneStrings.jm_getInstance(), :SEVEN)))
        JR.rput(this, :KEY_NUM8, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM8(), JR.get(CommonPhoneStrings.jm_getInstance(), :EIGHT)))
        JR.rput(this, :KEY_NUM9, GameKey.jnew(MidpCanvas.jstatic_KEY_NUM9(), JR.get(CommonPhoneStrings.jm_getInstance(), :NINE)))
        JR.rput(this, :GAME_A, GameKey.jnew(MidpCanvas.jstatic_GAME_A(), "Game A"))
        JR.rput(this, :GAME_B, GameKey.jnew(MidpCanvas.jstatic_GAME_B(), "Game B"))
        JR.rput(this, :GAME_C, GameKey.jnew(MidpCanvas.jstatic_GAME_C(), "Game C"))
        JR.rput(this, :GAME_D, GameKey.jnew(MidpCanvas.jstatic_GAME_D(), "Game D"))
        JR.rput(this, :FIRE, GameKey.jnew(MidpCanvas.jstatic_FIRE(), JR.get(CommonPhoneStrings.jm_getInstance(), :FIRE)))
        JR.rput(this, :LEVEL_DOWN, GameKey.jnew(JR.add(MidpCanvas.jstatic_KEY_NUM9(), 1), "Cheat Level Up"))
        JR.rput(this, :LEVEL_UP, GameKey.jnew(JR.add(MidpCanvas.jstatic_KEY_NUM9(), 2), "Cheat Level Down"))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameKeyFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameKeyFactory.jstatic_set_instance(GameKeyFactory.jnew())
        end
        throw({:jreturn, GameKeyFactory.jstatic_instance()})
    end)
  end
end


