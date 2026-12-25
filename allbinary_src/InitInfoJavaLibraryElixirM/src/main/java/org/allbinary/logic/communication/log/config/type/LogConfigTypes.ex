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
# package org.allbinary.logic.communication.log.config.type

defmodule LogConfigTypes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_JSP_ERROR_NO_FUNCTION(), do: "in JSP Not In Function"
  def jstatic_set_JSP_ERROR_NO_FUNCTION(value), do: JR.static_put(__MODULE__, :JSP_ERROR_NO_FUNCTION, value)
def jstatic_LOGGING(), do: JR.static_get(__MODULE__, :LOGGING, fn -> nil end)
  def jstatic_set_LOGGING(value), do: JR.static_put(__MODULE__, :LOGGING, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :LOGGING, fn -> jstatic_set_LOGGING(BasicArrayListD.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        LogConfigTypes.jm_init()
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


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            PreLogUtil.jm_put("Initialize LogconfigTypes", "LogConfigTypes", "init()")
            LogConfigTypeFactory.jm_getInstance()
            l_loggingInitInfo = LoggingInitInfo.jnew()
            l_logConfigTypeVector = JR.call(l_loggingInitInfo, :jm_getTypeList, [])
            PreLogUtil.jm_put("Number Of Log Configs: " <> JR.str(JR.call(l_loggingInitInfo, :jm_getNumberOfLogConfigs, [])), "LogConfigTypes", "init()")
            PreLogUtil.jm_put("Number Of Log Config Type Names: " <> JR.str(JR.call(l_logConfigTypeVector, :jm_size, [])), "LogConfigTypes", "init()")
            JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_addAllList, [l_logConfigTypeVector])
            JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_add, [JR.get(LogConfigTypeFactory.jm_getInstance(), :NETBEANS_MODULE)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(p_node) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_nameValueNode = DomSearchHelper.jm_getNode(JR.get(LogConfigTypeData.jm_getInstance(), :NAME), JR.call(p_node, :jm_getChildNodes, []))
        l_name = DomNodeHelper.jm_getTextNodeValue(l_nameValueNode)
        l_descriptionValueNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(LogConfigTypeData.jm_getInstance(), :DESCRIPTION), JR.call(p_node, :jm_getChildNodes, []))
        if (l_descriptionValueNode != nil) do
            l_description = DomNodeHelper.jm_getTextNodeValue(l_descriptionValueNode)
        end
        l_availableLogConfigTypes = LogConfigType.jstatic_availableLogConfigTypes()
        l_size = JR.call(l_availableLogConfigTypes, :jm_size, [])
        JR.lset(f, :logConfigType, nil)
        (jloop_n70424 = fn jloop_n70424, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :logConfigType, JR.call(l_availableLogConfigTypes, :jm_get, [l_index]))
            if (JR.call(JR.call(JR.lget(f, :logConfigType), :jm_getName, []), :jm_compareTo, [l_name]) == 0) do
                throw({:jreturn, JR.lget(f, :logConfigType)})
            end
            jloop_n70424.(jloop_n70424, JR.int32(l_index + 1))
          end
        end
        jloop_n70424.(jloop_n70424, 0))
        throw({:jexception, JR.exception("Exception", "No Such LogConfigType: " <> JR.str(l_name))})
    end)
  end
end


