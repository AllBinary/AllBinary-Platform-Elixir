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

  def jrc(), do: 1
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
        JR.rput(this, :baseTouchInputList, BasicArrayListD.jnew())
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
        l_size = JR.call(JR.get(this, :baseTouchInputList), :jm_size, [])
        JR.lset(f, :baseTouchInput, nil)
        (jloop_n66821 = fn jloop_n66821, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :baseTouchInput, JR.call(JR.get(this, :baseTouchInputList), :jm_get, [l_index]))
            JR.call(p_list, :jm_addAllList, [JR.call(JR.lget(f, :baseTouchInput), :jm_getList, [])])
            jloop_n66821.(jloop_n66821, JR.int32(l_index + 1))
          end
        end
        jloop_n66821.(jloop_n66821, 0))
    end)
  end


  def jm_add(this, p_baseTouchInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :baseTouchInputList), :jm_add, [p_baseTouchInput])
    end)
  end
end


