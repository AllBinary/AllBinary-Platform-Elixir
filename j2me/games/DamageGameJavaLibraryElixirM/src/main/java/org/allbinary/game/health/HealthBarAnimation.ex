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
# package org.allbinary.game.health

defmodule HealthBarAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :x2, 0)
    JR.put(this, :thickness, 0)
    JR.put(this, :location, 0)
    JR.put(this, :allbinaryLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_layerInterface, p_location) when is_integer(p_location) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface, p_location)
    this
  end

  def jinit(this, p_layerInterface, p_location) when is_integer(p_location) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :allbinaryLayer, p_layerInterface)
        JR.put(this, :location, p_location)
        l_basicHudFactory = BasicHudFactory.jm_getInstance()
        if ((JR.get(this, :location) != JR.get(l_basicHudFactory, :TOPLEFT)) && (JR.get(this, :location) != JR.get(l_basicHudFactory, :BOTTOMLEFT))) do
            throw({:jexception, JR.exception("Exception", "Location Not Valid")})
        end
        if (JR.call(p_layerInterface, :jm_getWidth, []) > 40) do
            JR.put(this, :thickness, 3)
        else
            if (JR.call(p_layerInterface, :jm_getWidth, []) > 20) do
            JR.put(this, :thickness, 2)
        else
            JR.put(this, :thickness, 1)
        end
        end
    end)
  end


  def jm_onHealthChange(this, p_newX2) when is_integer(p_newX2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x2, p_newX2)
        l_quarter = (Bitwise.bsr(JR.call(JR.get(this, :allbinaryLayer), :jm_getWidth, []), 2))
        if (JR.get(this, :x2) > JR.int32(l_quarter * 3)) do
            JR.rput(this, :basicColor, JR.get(JR.get(this, :basicColorFactory), :GREEN))
            JR.rput(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        else
            if (JR.get(this, :x2) > JR.int32(l_quarter * 2)) do
            JR.rput(this, :basicColor, JR.get(JR.get(this, :basicColorFactory), :YELLOW))
            JR.rput(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        else
            if (JR.get(this, :x2) > l_quarter) do
            JR.rput(this, :basicColor, JR.get(JR.get(this, :basicColorFactory), :ORANGE))
            JR.rput(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        else
            JR.rput(this, :basicColor, JR.get(JR.get(this, :basicColorFactory), :RED))
            JR.rput(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
        end
        end
        end
    end)
  end

  def jm_onHealthChange(this, a1), do: JR.scall(Animation, :jm_onHealthChange, [this, a1])


  def jm_getY(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicHudFactory = BasicHudFactory.jm_getInstance()
        if (JR.get(this, :location) == JR.get(l_basicHudFactory, :TOPLEFT)) do
            throw({:jreturn, (JR.call(JR.call(JR.get(this, :allbinaryLayer), :jm_getViewPosition, []), :jm_getY, []) - 4)})
        else
            if (JR.get(this, :location) == JR.get(l_basicHudFactory, :BOTTOMLEFT)) do
            throw({:jreturn, JR.int32(JR.call(JR.call(JR.get(this, :allbinaryLayer), :jm_getViewPosition, []), :jm_getY2, []) + 4)})
        end
        end
        throw({:jreturn, -1})
    end)
  end
end


