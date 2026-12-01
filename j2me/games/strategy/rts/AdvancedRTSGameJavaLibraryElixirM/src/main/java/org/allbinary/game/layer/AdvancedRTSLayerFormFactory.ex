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

defmodule AdvancedRTSLayerFormFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSLayerFormFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: RTSLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :scrollSelectionForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_label, p_itemArrayFactoryInterface) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_itemArrayFactoryInterface)
    this
  end

  def jinit(this, p_label, p_itemArrayFactoryInterface) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :label, p_label)
      JR.lset(f, :itemArrayFactoryInterface, p_itemArrayFactoryInterface)
      RTSLayerFormFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :scrollSelectionForm, ScrollSelectionForm.jm_getNullScrollSelectionForm())
        try do
            JR.lset(f, :items, JR.call(JR.lget(f, :itemArrayFactoryInterface), :jm_getItems, []))
            JR.lset(f, :scrollSelectionForm, RTSScrollSelectionFormFactory.jm_getInstance(JR.lget(f, :label), JR.lget(f, :items)))
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
        end
        JR.put(this, :scrollSelectionForm, JR.lget(f, :scrollSelectionForm))
    end)
  end


  def jm_getInstance(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        throw({:jreturn, JR.get(this, :scrollSelectionForm)})
    end)
  end
end


