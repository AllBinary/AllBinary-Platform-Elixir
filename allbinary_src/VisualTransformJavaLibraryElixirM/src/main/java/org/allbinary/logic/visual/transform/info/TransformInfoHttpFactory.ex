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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfoHttpFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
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


  def jm_getInstance(p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_weblisketSession = WeblisketSession.jnew(p_propertiesHashMap, p_pageContext)
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.call(l_weblisketSession, :jm_getStoreName, [])]) do
                l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(l_weblisketSession, :jm_getStoreName, []))
                if (l_storeFrontInterface != nil) do
                    throw({:jreturn, TransformInfoHttpStore.jnew(l_storeFrontInterface, p_propertiesHashMap, p_pageContext)})
                else
                    throw({:jexception, JR.exception("Exception", "No StoreFront with: " <> JR.str(JR.call(l_weblisketSession, :jm_getStoreName, [])))})
                end
            else
                throw({:jreturn, TransformInfoHttpContext.jnew(p_propertiesHashMap, p_pageContext)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), "TransformInfoFactory", JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


