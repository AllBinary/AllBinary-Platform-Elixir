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
# package org.allbinary.input

defmodule KeyUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isNormallyDisplayed, 1), do: true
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isNormallyDisplayed(p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = nil
        jswitch = p_keyCode
        cond do
            jswitch == 32 or jswitch == 44 or jswitch == 45 or jswitch == 46 or jswitch == 47 or jswitch == 48 or jswitch == 49 or jswitch == 50 or jswitch == 51 or jswitch == 52 or jswitch == 53 or jswitch == 54 or jswitch == 55 or jswitch == 56 or jswitch == 57 or jswitch == 59 or jswitch == 61 or jswitch == 65 or jswitch == 66 or jswitch == 67 or jswitch == 68 or jswitch == 69 or jswitch == 70 or jswitch == 71 or jswitch == 72 or jswitch == 73 or jswitch == 74 or jswitch == 75 or jswitch == 76 or jswitch == 77 or jswitch == 78 or jswitch == 79 or jswitch == 80 or jswitch == 81 or jswitch == 82 or jswitch == 83 or jswitch == 84 or jswitch == 85 or jswitch == 86 or jswitch == 87 or jswitch == 88 or jswitch == 89 or jswitch == 90 or jswitch == 91 or jswitch == 92 or jswitch == 93 or jswitch == 96 or jswitch == 97 or jswitch == 98 or jswitch == 99 or jswitch == 100 or jswitch == 101 or jswitch == 102 or jswitch == 103 or jswitch == 104 or jswitch == 105 or jswitch == 106 or jswitch == 107 or jswitch == 108 or jswitch == 109 or jswitch == 110 or jswitch == 111 ->
                throw({:jreturn, true})
            true ->
                throw({:jreturn, false})
        end
    end)
  end
end


