# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item

defmodule LayerInterfaceFactoryImageItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ABCustomImageItem
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationArray, nil)
    JR.put(this, :layerInterfaceFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_label, p_img, p_layout, p_altText, p_basicColor, p_animationArray, p_layerInterfaceFactoryInterface) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_img, p_layout, p_altText, p_basicColor, p_animationArray, p_layerInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_label, p_img, p_layout, p_altText, p_basicColor, p_animationArray, p_layerInterfaceFactoryInterface) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :label, p_label)
      JR.lset(f, :img, p_img)
      JR.lset(f, :layout, p_layout)
      JR.lset(f, :altText, p_altText)
      JR.lset(f, :basicColor, p_basicColor)
      JR.lset(f, :animationArray, p_animationArray)
      JR.lset(f, :layerInterfaceFactoryInterface, p_layerInterfaceFactoryInterface)
        ABCustomImageItem.jinit(this, JR.lget(f, :label), JR.lget(f, :img), JR.lget(f, :layout), JR.lget(f, :altText), JR.lget(f, :basicColor), 0)
        LayerInterfaceFactoryImageItem.jinitfields(this)
        JR.put(this, :animationArray, JR.lget(f, :animationArray))
        JR.put(this, :layerInterfaceFactoryInterface, JR.lget(f, :layerInterfaceFactoryInterface))
    end)
  end


  def jm_getLayerInterfaceFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :layerInterfaceFactoryInterface)})
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.scall(ABCustomImageItem, :jm_paintXY, [this, JR.lget(f, :graphics), JR.lget(f, :x), JR.lget(f, :y)])
        JR.lset(f, :index, JR.alength(JR.get(this, :animationArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationArray), JR.lget(f, :index)), :jm_paintXY, [JR.lget(f, :graphics), JR.lget(f, :x), JR.lget(f, :y)])
        end)
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ABCustomImageItem, :jm_paintXY, [this, a1, a2, a3])
end


