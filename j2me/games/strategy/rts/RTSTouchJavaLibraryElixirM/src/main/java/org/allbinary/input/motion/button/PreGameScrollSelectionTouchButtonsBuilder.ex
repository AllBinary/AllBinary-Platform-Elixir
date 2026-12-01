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

defmodule PreGameScrollSelectionTouchButtonsBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BaseTouchInput
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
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


  def jm_getList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :GET_LIST)])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.lset(f, :touchButtonLocationHelper, TouchButtonLocationHelper.jnew())
            JR.lset(f, :commonButtons, CommonButtons.jm_getInstance())
            JR.lset(f, :basicTouchButtonCellPositionFactory, BasicTouchButtonCellPositionFactory.jnew())
            JR.lset(f, :LEFT, TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :LEFT), TouchButtonStrafeLeftResource.jm_getInstance(), JR.get(JR.lget(f, :commonButtons), :NORMAL_BUTTON), JR.get(JR.lget(f, :basicTouchButtonCellPositionFactory), :TOP_LEFT), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, []), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getRowsRemainderHalf, [])))
            JR.lset(f, :RIGHT, TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :RIGHT), TouchButtonStrafeRightResource.jm_getInstance(), JR.get(JR.lget(f, :commonButtons), :NORMAL_BUTTON), JR.get(JR.lget(f, :basicTouchButtonCellPositionFactory), :TOP_RIGHT), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, []), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getRowsRemainderHalf, [])))
            JR.lset(f, :START, TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :SPECIAL_BUTTON_FIVE), TouchButtonStartResource.jm_getInstance(), JR.get(JR.lget(f, :commonButtons), :NORMAL_BUTTON), JR.get(JR.lget(f, :basicTouchButtonCellPositionFactory), :BOTTOM_RIGHT), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, []), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getRowsRemainderHalf, [])))
            JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :LEFT)])
            JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :RIGHT)])
            JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :START)])
            throw({:jreturn, JR.lget(f, :list)})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :GET_LIST), JR.lget(f, :e)])
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
        end
    end)
  end
end


