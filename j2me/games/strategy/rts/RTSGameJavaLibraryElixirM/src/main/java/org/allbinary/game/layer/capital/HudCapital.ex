# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.capital

defmodule HudCapital do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Capital
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :capitalGraphic, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_moneyGraphic) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_moneyGraphic)
    this
  end

  def jinit(this, p_moneyGraphic) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :moneyGraphic, p_moneyGraphic)
      Capital.jinit(this)
      jinitfields(this)
        JR.put(this, :capitalGraphic, JR.lget(f, :moneyGraphic))
    end)
  end


  def jm_removeMoney(this, p_points) when is_integer(p_points) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :points, p_points)
        JR.scall(Capital, :jm_removeMoney, [this, JR.lget(f, :points)])
        JR.call(JR.get(this, :capitalGraphic), :jm_reduce, [JR.lget(f, :points)])
    end)
  end

  def jm_removeMoney(this, a1), do: JR.scall(Capital, :jm_removeMoney, [this, a1])


  def jm_getTotalMoney(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :capitalGraphic), :jm_get, [])})
    end)
  end


  def jm_addMoney(this, p_points) when is_integer(p_points) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :points, p_points)
        JR.scall(Capital, :jm_addMoney, [this, JR.lget(f, :points)])
        JR.call(JR.get(this, :capitalGraphic), :jm_add, [JR.lget(f, :points)])
    end)
  end

  def jm_addMoney(this, a1), do: JR.scall(Capital, :jm_addMoney, [this, a1])
end


