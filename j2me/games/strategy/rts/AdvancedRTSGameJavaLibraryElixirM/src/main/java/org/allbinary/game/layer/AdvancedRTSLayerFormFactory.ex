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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
      RTSLayerFormFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :scrollSelectionForm, ScrollSelectionForm.jm_getNullScrollSelectionForm())
        try do
            l_items = JR.call(p_itemArrayFactoryInterface, :jm_getItems, [])
            JR.lset(f, :scrollSelectionForm, RTSScrollSelectionFormFactory.jm_getInstance(p_label, l_items))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :scrollSelectionForm, JR.lget(f, :scrollSelectionForm))
    end)
  end


  def jm_getInstance(this, p_rtsLayer) do
    _ = this
    JR.get(this, :scrollSelectionForm)
  end
end


