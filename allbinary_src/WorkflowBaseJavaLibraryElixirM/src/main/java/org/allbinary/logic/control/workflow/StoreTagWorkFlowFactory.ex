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
# package org.allbinary.logic.control.workflow

defmodule StoreTagWorkFlowFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StoreTagWorkFlowFactory.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StoreTagWorkFlowFactory.jstatic_instance()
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


  def jm_getInstance(this, p_abeClientInformation, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :workFlowClassName, JR.call(p_propertiesHashMap, :jm_get, [DynamicObjectData.jstatic_NAME()]))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Creating WorkFlow: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :workFlowClassName)])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["->"])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.class_name(StoreTagWorkFlowFactory.jstatic_instance())])
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE)])
            end
            l_params = JR.anew(2, nil)
            l_classes = JR.anew(2, nil)
            JR.aset(l_classes, 0, JR.class_name(p_propertiesHashMap))
            JR.aset(l_classes, 1, JR.call(AbeFactory.jm_getInstance(), :jm_getClass, [p_abeClientInformation, "javax.servlet.jsp.PageContext"]))
            JR.aset(l_params, 0, p_propertiesHashMap)
            JR.aset(l_params, 1, p_pageContext)
            throw({:jreturn, JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, JR.lget(f, :workFlowClassName), l_classes, l_params])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.lset(f, :workFlowClassName, JR.call(p_propertiesHashMap, :jm_get, [DynamicObjectData.jstatic_NAME()]))
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Creating WorkFlow: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :workFlowClassName)])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["->"])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.class_name(StoreTagWorkFlowFactory.jstatic_instance())])
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.lset(f, :workFlowClassName, JR.call(p_propertiesHashMap, :jm_get, [DynamicObjectData.jstatic_NAME()]))
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Creating WorkFlow: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :workFlowClassName)])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["->"])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.class_name(StoreTagWorkFlowFactory.jstatic_instance())])
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


