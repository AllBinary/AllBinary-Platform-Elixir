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
# package org.allbinary.android.input.api3

defmodule HideVirtualKeyboardRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :activity, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_activity) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_activity)
    this
  end

  def jinit(this, p_activity) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :activity, p_activity)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            l_inputMethodManager = JR.call(JR.get(this, :activity), :jm_getSystemService, [Context.jstatic_INPUT_METHOD_SERVICE()])
            l_viewCompositeInterface = JR.get(this, :activity)
            if (l_viewCompositeInterface == nil) do
                ForcedLogUtil.jm_log("Activity Null", this)
            end
            l_view = JR.call(l_viewCompositeInterface, :jm_getView, [])
            if (JR.call(l_view, :jm_getWindowToken, []) == nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, JR.get(l_commonStrings, :RUN)])
                throw({:jreturn, nil})
            end
            l_token = JR.call(l_view, :jm_getWindowToken, [])
            JR.call(l_inputMethodManager, :jm_hideSoftInputFromWindow, [l_token, 0])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


