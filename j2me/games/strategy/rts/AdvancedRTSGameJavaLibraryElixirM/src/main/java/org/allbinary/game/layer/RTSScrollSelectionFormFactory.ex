# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

defmodule RTSScrollSelectionFormFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 2), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(p_formLabel, p_items) when (is_binary(p_formLabel) or is_nil(p_formLabel)) do
    JR.method(fn ->
      _ = nil
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        l_touchButtonLocationHelper = TouchButtonLocationHelper.jnew()
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_menuX = JR.int32(JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE) + JR.call(l_touchButtonLocationHelper, :jm_getColumnsRemainderHalf, []))
        l_width = JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - (JR.int32(l_menuX * 2)))
        l_menuRectangle = GameRectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [l_menuX, 16]), l_width, JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE))
        throw({:jreturn, MultipleScrollSelectionHorizontalForm.jm_createForm(p_formLabel, p_items, l_menuRectangle, JR.get(FormTypeFactory.jm_getInstance(), :HORIZONTAL_FORM), 0, JR.get(l_basicColorFactory, :BLACK), JR.get(l_basicColorFactory, :WHITE))})
    end)
  end
end


