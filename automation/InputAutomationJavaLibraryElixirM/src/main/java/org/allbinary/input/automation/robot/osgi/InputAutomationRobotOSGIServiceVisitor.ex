#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.input.automation.robot.osgi

defmodule InputAutomationRobotOSGIServiceVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [OSGIServiceVisitorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_visit(this, p_anyType) do
    cond do
      JR.instance_of(p_anyType, OSGIServiceInterface) -> jm_visit__LOSGIServiceInterface_2(this, p_anyType)
      true -> jm_visit__LAny_2(this, p_anyType)
    end
  end

  # Java overload visit(OSGIServiceInterface osgiServiceInterface) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_visit__LAny_2(this, p_anyType) do
    _ = this
    JR.call(this, :jm_visit, [p_anyType])
  end

  def jm_visit__LOSGIServiceInterface_2(this, p_osgiServiceInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "visit"])
            l_inputAutomationRobotServiceInterface = p_osgiServiceInterface
            l_inputRobotInterfaceArray = JR.call(l_inputAutomationRobotServiceInterface, :jm_getInputRobotInterfaceArray, [])
            (jloop_n68986 = fn jloop_n68986, l_index ->
              if (l_index < JR.alength(l_inputRobotInterfaceArray)) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding: " <> JR.str(JR.call(JR.aget(l_inputRobotInterfaceArray, l_index), :jm_getName, [])), this, "visit"])
                JR.call(InputRobotFactory.jm_getInstance(), :jm_add, [JR.aget(l_inputRobotInterfaceArray, l_index)])
                jloop_n68986.(jloop_n68986, JR.int32(l_index + 1))
              end
            end
            jloop_n68986.(jloop_n68986, 0))
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "visit", JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

end


