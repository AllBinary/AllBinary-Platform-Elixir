# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button

defmodule TouchButtonsListBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BaseTouchInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addList), do: BasicArrayList
  def jparam_type(:jm_add), do: BaseTouchInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :baseTouchInputList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :baseTouchInputList, BasicArrayListD.jnew())
    nil
  end

  def jinit(this) do
    BaseTouchInput.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_addList(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :size, JR.call(JR.get(this, :baseTouchInputList), :jm_size, []))
        JR.lset(f, :baseTouchInput, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :baseTouchInput, JR.call(JR.get(this, :baseTouchInputList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :list), :jm_addAllList, [JR.call(JR.lget(f, :baseTouchInput), :jm_getList, [])])
        end)
    end)
  end


  def jm_add(this, p_baseTouchInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :baseTouchInput, p_baseTouchInput)
        JR.call(JR.get(this, :baseTouchInputList), :jm_add, [JR.lget(f, :baseTouchInput)])
    end)
  end
end


