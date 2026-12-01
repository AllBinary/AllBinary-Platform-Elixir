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
      f = JR.frame()
      _ = f
      JR.lset(f, :formLabel, p_formLabel)
      JR.lset(f, :items, p_items)
        JR.lset(f, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.lset(f, :touchButtonLocationHelper, TouchButtonLocationHelper.jnew())
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.lset(f, :menuX, JR.add(JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, [])))
        JR.lset(f, :width, (JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, []) - (JR.int32(JR.lget(f, :menuX) * 2))))
        JR.lset(f, :menuRectangle, Rectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.lget(f, :menuX), 16]), JR.lget(f, :width), JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE)))
        throw({:jreturn, MultipleScrollSelectionHorizontalForm.jm_createForm(JR.lget(f, :formLabel), JR.lget(f, :items), JR.lget(f, :menuRectangle), JR.get(FormTypeFactory.jm_getInstance(), :HORIZONTAL_FORM), 0, JR.get(JR.lget(f, :basicColorFactory), :BLACK), JR.get(JR.lget(f, :basicColorFactory), :WHITE))})
    end)
  end
end


