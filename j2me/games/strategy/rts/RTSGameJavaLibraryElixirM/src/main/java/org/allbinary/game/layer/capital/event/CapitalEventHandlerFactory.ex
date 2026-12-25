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
# package org.allbinary.game.layer.capital.event

defmodule CapitalEventHandlerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_removeAll, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_capitalEventHandlerArray(), do: JR.static_get(__MODULE__, :capitalEventHandlerArray, fn -> nil end)
  def jstatic_set_capitalEventHandlerArray(value), do: JR.static_put(__MODULE__, :capitalEventHandlerArray, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :capitalEventHandlerArray, fn -> jstatic_set_capitalEventHandlerArray(JR.anew(10, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        (jloop_n66792 = fn jloop_n66792, l_index ->
          if (l_index >= 0) do
            JR.aset(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), l_index, CapitalEventHandler.jnew())
            jloop_n66792.(jloop_n66792, JR.int32(l_index - 1))
          end
        end
        jloop_n66792.(jloop_n66792, JR.int32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1)))
    end)
    nil
  end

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



  def jm_getInstance(p_groupInterface) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_groupId = JR.int32(JR.call(p_groupInterface, :jm_getGroupId, []))
        throw({:jreturn, JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), l_groupId)})
    end)
  end


  def jm_removeAll() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        (jloop_n67092 = fn jloop_n67092, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), l_index), :jm_removeAllListeners, [])
            jloop_n67092.(jloop_n67092, JR.int32(l_index - 1))
          end
        end
        jloop_n67092.(jloop_n67092, JR.int32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1)))
    end)
  end
end


