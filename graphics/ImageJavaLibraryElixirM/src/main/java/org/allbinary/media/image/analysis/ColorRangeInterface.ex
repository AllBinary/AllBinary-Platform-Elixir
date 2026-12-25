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
# package org.allbinary.media.image.analysis

defmodule ColorRangeInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isInRange), do: J.Color
  def jparam_type(_), do: nil



  def jm_getMinRed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMinRed")})
    end)
  end


  def jm_setMinRed(this, p_minRed) when is_integer(p_minRed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMinRed")})
    end)
  end


  def jm_getMaxRed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMaxRed")})
    end)
  end


  def jm_setMaxRed(this, p_maxRed) when is_integer(p_maxRed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMaxRed")})
    end)
  end


  def jm_getMinGreen(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMinGreen")})
    end)
  end


  def jm_setMinGreen(this, p_minGreen) when is_integer(p_minGreen) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMinGreen")})
    end)
  end


  def jm_getMaxGreen(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMaxGreen")})
    end)
  end


  def jm_setMaxGreen(this, p_maxGreen) when is_integer(p_maxGreen) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMaxGreen")})
    end)
  end


  def jm_getMinBlue(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMinBlue")})
    end)
  end


  def jm_setMinBlue(this, p_minBlue) when is_integer(p_minBlue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMinBlue")})
    end)
  end


  def jm_getMaxBlue(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMaxBlue")})
    end)
  end


  def jm_setMaxBlue(this, p_maxBlue) when is_integer(p_maxBlue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setMaxBlue")})
    end)
  end


  def jm_isInRange(this, p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isInRange")})
    end)
  end
end


