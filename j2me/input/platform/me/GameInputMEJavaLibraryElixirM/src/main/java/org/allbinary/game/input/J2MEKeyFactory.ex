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

defmodule J2MEKeyFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isSubmission), do: JavaInput
  def jparam_type(:jm_isDelete), do: JavaInput
  def jparam_type(:jm_isBackSpace), do: JavaInput
  def jparam_type(:jm_isUp), do: JavaInput
  def jparam_type(:jm_isDown), do: JavaInput
  def jparam_type(:jm_isLeft), do: JavaInput
  def jparam_type(:jm_isRight), do: JavaInput
  def jparam_type(:jm_isEnter), do: JavaInput
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(J2MEKeyFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameKeyFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    J2MEKeyFactory.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gameKeyArray = JR.afrom([JR.get(JR.get(this, :gameKeyFactory), :DOWN), JR.get(JR.get(this, :gameKeyFactory), :FIRE), JR.get(JR.get(this, :gameKeyFactory), :GAME_A), JR.get(JR.get(this, :gameKeyFactory), :GAME_B), JR.get(JR.get(this, :gameKeyFactory), :GAME_C), JR.get(JR.get(this, :gameKeyFactory), :GAME_D), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM0), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM1), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM2), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM3), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM4), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM5), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM6), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM7), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM8), JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM9), JR.get(JR.get(this, :gameKeyFactory), :KEY_POUND), JR.get(JR.get(this, :gameKeyFactory), :KEY_STAR), JR.get(JR.get(this, :gameKeyFactory), :LEFT), JR.get(JR.get(this, :gameKeyFactory), :LEVEL_DOWN), JR.get(JR.get(this, :gameKeyFactory), :LEVEL_UP), JR.get(JR.get(this, :gameKeyFactory), :NONE), JR.get(JR.get(this, :gameKeyFactory), :RIGHT), JR.get(JR.get(this, :gameKeyFactory), :UP)])
        l_inputFactory = InputFactory.jm_getInstance()
        JR.lset(f, :index, JR.alength(l_gameKeyArray))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(l_inputFactory, :jm_add, [JR.call(JR.aget(l_gameKeyArray, JR.lget(f, :index)), :jm_getId, []), JR.aget(l_gameKeyArray, JR.lget(f, :index))])
        end)
    end)
  end


  def jm_isSubmission(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :FIRE)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isDelete(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :GAME_D)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isBackSpace(this, p_input) do
    _ = this
    false
  end


  def jm_isUp(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :UP)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isDown(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :DOWN)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isLeft(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :LEFT)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isRight(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :RIGHT)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isEnter(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(JR.get(this, :gameKeyFactory), :FIRE)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


