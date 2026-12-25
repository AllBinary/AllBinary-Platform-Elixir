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

defmodule PCKeyFactory do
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

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(PCKeyFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :UNKNOWN, nil)
    JR.put(this, :ENTER, nil)
    JR.put(this, :_A, nil)
    JR.put(this, :_B, nil)
    JR.put(this, :_C, nil)
    JR.put(this, :_D, nil)
    JR.put(this, :_E, nil)
    JR.put(this, :_F, nil)
    JR.put(this, :_G, nil)
    JR.put(this, :_H, nil)
    JR.put(this, :_I, nil)
    JR.put(this, :_J, nil)
    JR.put(this, :_K, nil)
    JR.put(this, :_L, nil)
    JR.put(this, :_M, nil)
    JR.put(this, :_N, nil)
    JR.put(this, :_O, nil)
    JR.put(this, :_P, nil)
    JR.put(this, :_Q, nil)
    JR.put(this, :_R, nil)
    JR.put(this, :_S, nil)
    JR.put(this, :_T, nil)
    JR.put(this, :_U, nil)
    JR.put(this, :_V, nil)
    JR.put(this, :_W, nil)
    JR.put(this, :_X, nil)
    JR.put(this, :_Y, nil)
    JR.put(this, :_Z, nil)
    JR.put(this, :a, nil)
    JR.put(this, :b, nil)
    JR.put(this, :c, nil)
    JR.put(this, :d, nil)
    JR.put(this, :e, nil)
    JR.put(this, :f, nil)
    JR.put(this, :g, nil)
    JR.put(this, :h, nil)
    JR.put(this, :i, nil)
    JR.put(this, :j, nil)
    JR.put(this, :k, nil)
    JR.put(this, :l, nil)
    JR.put(this, :m, nil)
    JR.put(this, :n, nil)
    JR.put(this, :o, nil)
    JR.put(this, :p, nil)
    JR.put(this, :q, nil)
    JR.put(this, :r, nil)
    JR.put(this, :s, nil)
    JR.put(this, :t, nil)
    JR.put(this, :u, nil)
    JR.put(this, :v, nil)
    JR.put(this, :w, nil)
    JR.put(this, :x, nil)
    JR.put(this, :y, nil)
    JR.put(this, :z, nil)
    JR.put(this, :ZERO, nil)
    JR.put(this, :ONE, nil)
    JR.put(this, :TWO, nil)
    JR.put(this, :THREE, nil)
    JR.put(this, :FOUR, nil)
    JR.put(this, :FIVE, nil)
    JR.put(this, :SIX, nil)
    JR.put(this, :SEVEN, nil)
    JR.put(this, :EIGHT, nil)
    JR.put(this, :NINE, nil)
    JR.put(this, :DPAD_UP, nil)
    JR.put(this, :DPAD_DOWN, nil)
    JR.put(this, :DPAD_LEFT, nil)
    JR.put(this, :DPAD_RIGHT, nil)
    JR.put(this, :DPAD_UP2, nil)
    JR.put(this, :DPAD_DOWN2, nil)
    JR.put(this, :DPAD_LEFT2, nil)
    JR.put(this, :DPAD_RIGHT2, nil)
    JR.put(this, :COMMA, nil)
    JR.put(this, :SPACE, nil)
    JR.put(this, :DEL, nil)
    JR.put(this, :STAR, nil)
    JR.put(this, :QUESTION, nil)
    JR.put(this, :PERIOD, nil)
    JR.put(this, :ESCAPE, nil)
    JR.put(this, :BACK_SPACE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :UNKNOWN, PCGameKey.jnew(254, "UNKNOWN"))
        JR.rput(this, :ENTER, PCGameKey.jnew(13, "Enter"))
        JR.rput(this, :_A, PCGameKey.jnew(65, "A"))
        JR.rput(this, :_B, PCGameKey.jnew(66, "B"))
        JR.rput(this, :_C, PCGameKey.jnew(67, "C"))
        JR.rput(this, :_D, PCGameKey.jnew(68, "D"))
        JR.rput(this, :_E, PCGameKey.jnew(69, "E"))
        JR.rput(this, :_F, PCGameKey.jnew(70, "F"))
        JR.rput(this, :_G, PCGameKey.jnew(71, "G"))
        JR.rput(this, :_H, PCGameKey.jnew(72, "H"))
        JR.rput(this, :_I, PCGameKey.jnew(73, "I"))
        JR.rput(this, :_J, PCGameKey.jnew(74, "J"))
        JR.rput(this, :_K, PCGameKey.jnew(75, "K"))
        JR.rput(this, :_L, PCGameKey.jnew(76, "L"))
        JR.rput(this, :_M, PCGameKey.jnew(77, "M"))
        JR.rput(this, :_N, PCGameKey.jnew(78, "N"))
        JR.rput(this, :_O, PCGameKey.jnew(79, "O"))
        JR.rput(this, :_P, PCGameKey.jnew(80, "P"))
        JR.rput(this, :_Q, PCGameKey.jnew(81, "Q"))
        JR.rput(this, :_R, PCGameKey.jnew(82, "R"))
        JR.rput(this, :_S, PCGameKey.jnew(83, "S"))
        JR.rput(this, :_T, PCGameKey.jnew(84, "T"))
        JR.rput(this, :_U, PCGameKey.jnew(85, "U"))
        JR.rput(this, :_V, PCGameKey.jnew(86, "V"))
        JR.rput(this, :_W, PCGameKey.jnew(87, "W"))
        JR.rput(this, :_X, PCGameKey.jnew(88, "X"))
        JR.rput(this, :_Y, PCGameKey.jnew(89, "Y"))
        JR.rput(this, :_Z, PCGameKey.jnew(90, "Z"))
        JR.rput(this, :a, PCGameKey.jnew(97, "a"))
        JR.rput(this, :b, PCGameKey.jnew(98, "b"))
        JR.rput(this, :c, PCGameKey.jnew(99, "c"))
        JR.rput(this, :d, PCGameKey.jnew(100, "d"))
        JR.rput(this, :e, PCGameKey.jnew(101, "e"))
        JR.rput(this, :f, PCGameKey.jnew(102, "f"))
        JR.rput(this, :g, PCGameKey.jnew(103, "g"))
        JR.rput(this, :h, PCGameKey.jnew(104, "h"))
        JR.rput(this, :i, PCGameKey.jnew(105, "i"))
        JR.rput(this, :j, PCGameKey.jnew(106, "j"))
        JR.rput(this, :k, PCGameKey.jnew(107, "k"))
        JR.rput(this, :l, PCGameKey.jnew(108, "l"))
        JR.rput(this, :m, PCGameKey.jnew(109, "m"))
        JR.rput(this, :n, PCGameKey.jnew(110, "n"))
        JR.rput(this, :o, PCGameKey.jnew(111, "o"))
        JR.rput(this, :p, PCGameKey.jnew(112, "p"))
        JR.rput(this, :q, PCGameKey.jnew(113, "q"))
        JR.rput(this, :r, PCGameKey.jnew(114, "r"))
        JR.rput(this, :s, PCGameKey.jnew(115, "s"))
        JR.rput(this, :t, PCGameKey.jnew(116, "t"))
        JR.rput(this, :u, PCGameKey.jnew(117, "u"))
        JR.rput(this, :v, PCGameKey.jnew(118, "v"))
        JR.rput(this, :w, PCGameKey.jnew(119, "w"))
        JR.rput(this, :x, PCGameKey.jnew(120, JR.get(PositionStrings.jm_getInstance(), :X)))
        JR.rput(this, :y, PCGameKey.jnew(121, JR.get(PositionStrings.jm_getInstance(), :Y)))
        JR.rput(this, :z, PCGameKey.jnew(122, "z"))
        JR.rput(this, :ZERO, PCGameKey.jnew(48, JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)))
        JR.rput(this, :ONE, PCGameKey.jnew(49, JR.get(CommonPhoneStrings.jm_getInstance(), :ONE)))
        JR.rput(this, :TWO, PCGameKey.jnew(50, JR.get(CommonPhoneStrings.jm_getInstance(), :TWO)))
        JR.rput(this, :THREE, PCGameKey.jnew(51, JR.get(CommonPhoneStrings.jm_getInstance(), :THREE)))
        JR.rput(this, :FOUR, PCGameKey.jnew(52, JR.get(CommonPhoneStrings.jm_getInstance(), :FOUR)))
        JR.rput(this, :FIVE, PCGameKey.jnew(53, JR.get(CommonPhoneStrings.jm_getInstance(), :FIVE)))
        JR.rput(this, :SIX, PCGameKey.jnew(54, JR.get(CommonPhoneStrings.jm_getInstance(), :SIX)))
        JR.rput(this, :SEVEN, PCGameKey.jnew(55, JR.get(CommonPhoneStrings.jm_getInstance(), :SEVEN)))
        JR.rput(this, :EIGHT, PCGameKey.jnew(56, JR.get(CommonPhoneStrings.jm_getInstance(), :EIGHT)))
        JR.rput(this, :NINE, PCGameKey.jnew(57, JR.get(CommonPhoneStrings.jm_getInstance(), :NINE)))
        JR.rput(this, :DPAD_UP, PCGameKey.jnew(38, JR.get(CommonPhoneStrings.jm_getInstance(), :UP)))
        JR.rput(this, :DPAD_DOWN, PCGameKey.jnew(40, JR.get(CommonPhoneStrings.jm_getInstance(), :DOWN)))
        JR.rput(this, :DPAD_LEFT, PCGameKey.jnew(37, JR.get(CommonPhoneStrings.jm_getInstance(), :LEFT)))
        JR.rput(this, :DPAD_RIGHT, PCGameKey.jnew(39, JR.get(CommonPhoneStrings.jm_getInstance(), :RIGHT)))
        JR.rput(this, :DPAD_UP2, JR.get(this, :DPAD_UP))
        JR.rput(this, :DPAD_DOWN2, JR.get(this, :DPAD_DOWN))
        JR.rput(this, :DPAD_LEFT2, JR.get(this, :DPAD_LEFT))
        JR.rput(this, :DPAD_RIGHT2, JR.get(this, :DPAD_RIGHT))
        JR.rput(this, :COMMA, PCGameKey.jnew(44, "COMMA"))
        JR.rput(this, :SPACE, PCGameKey.jnew(32, "SPACE"))
        JR.rput(this, :DEL, PCGameKey.jnew(46, "DEL"))
        JR.rput(this, :STAR, PCGameKey.jnew(42, JR.get(CommonPhoneStrings.jm_getInstance(), :STAR)))
        JR.rput(this, :QUESTION, PCGameKey.jnew(47, "?"))
        JR.rput(this, :PERIOD, PCGameKey.jnew(46, JR.get(CommonSeps.jm_getInstance(), :PERIOD)))
        JR.rput(this, :ESCAPE, PCGameKey.jnew(27, "Esc"))
        JR.rput(this, :BACK_SPACE, PCGameKey.jnew(8, "Backspace"))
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
    JR.class_init(__MODULE__)
    PCKeyFactory.jstatic_SINGLETON()
  end


  def jm_isSubmission(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(this, :ENTER)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isDelete(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(this, :DEL)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isBackSpace(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(this, :BACK_SPACE)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isUp(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_input == JR.get(this, :DPAD_UP)) || (p_input == JR.get(this, :DPAD_UP2))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isDown(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_input == JR.get(this, :DPAD_DOWN)) || (p_input == JR.get(this, :DPAD_DOWN2))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isLeft(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_input == JR.get(this, :DPAD_LEFT)) || (p_input == JR.get(this, :DPAD_LEFT2))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isRight(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_input == JR.get(this, :DPAD_RIGHT)) || (p_input == JR.get(this, :DPAD_RIGHT2))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isEnter(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_input == JR.get(this, :ENTER)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


