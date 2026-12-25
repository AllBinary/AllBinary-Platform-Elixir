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

defmodule BuildingScrollTouchButtonsBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_list = BasicArrayListD.jnew()
            l_touchButtonLocationHelper = TouchButtonLocationHelper.jnew()
            l_commonButtons = CommonButtons.jm_getInstance()
            l_basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.jnew()
            l_LEFT = TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :LEFT), TouchButtonStrafeLeftResource.jm_getInstance(), JR.get(l_commonButtons, :NORMAL_BUTTON), JR.get(l_basicTouchButtonCellPositionFactory, :TOP_LEFT), JR.call(l_touchButtonLocationHelper, :jm_getColumnsRemainderHalf, []), JR.call(l_touchButtonLocationHelper, :jm_getRowsRemainderHalf, []))
            l_RIGHT = TouchButton.jm_createButton(JR.get(BasicTouchInputFactory.jm_getInstance(), :RIGHT), TouchButtonStrafeRightResource.jm_getInstance(), JR.get(l_commonButtons, :NORMAL_BUTTON), JR.get(l_basicTouchButtonCellPositionFactory, :TOP_RIGHT), JR.call(l_touchButtonLocationHelper, :jm_getColumnsRemainderHalf, []), JR.call(l_touchButtonLocationHelper, :jm_getRowsRemainderHalf, []))
            JR.call(l_list, :jm_add, [l_LEFT])
            JR.call(l_list, :jm_add, [l_RIGHT])
            throw({:jreturn, l_list})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


