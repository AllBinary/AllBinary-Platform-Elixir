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
# package org.allbinary.game.displayable.canvas

defmodule CanvasUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getKeyName, 1), do: true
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


  def jm_getKeyName(p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = nil
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        if (p_key == MidpCanvas.jstatic_UP()) do
            throw({:jreturn, JR.get(l_commonPhoneStrings, :UP)})
        else
            if (p_key == MidpCanvas.jstatic_DOWN()) do
            throw({:jreturn, JR.get(l_commonPhoneStrings, :DOWN)})
        else
            if (p_key == MidpCanvas.jstatic_RIGHT()) do
            throw({:jreturn, JR.get(l_commonPhoneStrings, :RIGHT)})
        else
            if (p_key == MidpCanvas.jstatic_LEFT()) do
            throw({:jreturn, JR.get(l_commonPhoneStrings, :LEFT)})
        else
            if (p_key == MidpCanvas.jstatic_FIRE()) do
            throw({:jreturn, JR.get(l_commonPhoneStrings, :FIRE)})
        end
        end
        end
        end
        end
        throw({:jreturn, "UNKNOWN KEY"})
    end)
  end
end


