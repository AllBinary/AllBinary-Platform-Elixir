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
# package admin.taghelpers

defmodule HelperFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 5), do: true
  def jstatic_method?(:jm_getInstance, 6), do: true
  def jstatic_method?(:jm_getInstance, 3), do: true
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


  def jm_getInstance(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_httpServletRequest) when (is_binary(p_factoryName) or is_nil(p_factoryName)) and (is_binary(p_className) or is_nil(p_className)) do
    cond do
      JR.instance_of(p_httpServletRequest, HttpServletRequest) -> jm_getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LHttpServletRequest_2(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_httpServletRequest)
      true -> jm_getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LPageContext_2(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_httpServletRequest)
    end
  end

  # Java overload getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className, HashMap hashMap, PageContext pageContext) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LHttpServletRequest_2(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_httpServletRequest) when (is_binary(p_factoryName) or is_nil(p_factoryName)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_params = JR.anew(2, nil)
            l_classes = JR.anew(2, nil)
            l_abeFactory = AbeFactory.jm_getInstance()
            JR.aset(l_classes, 0, JR.class_name(p_hashMap))
            JR.aset(l_classes, 1, JR.call(l_abeFactory, :jm_getClass, [p_abeClientInformation, "javax.servlet.http.HttpServletRequest"]))
            JR.aset(l_params, 0, p_hashMap)
            JR.aset(l_params, 1, p_httpServletRequest)
            l_anyType = JR.call(l_abeFactory, :jm_getInstance, [p_abeClientInformation, p_className, l_classes, l_params])
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed To Get Instance Args: HashMap=" <> JR.str(JR.call(p_hashMap, :jm_toString, [])) <> " HttpServletRequest=" <> JR.str(p_httpServletRequest))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(l_logUtil, :jm_put, [JR.lget(f, :error), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed To Get Instance")
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(l_logUtil, :jm_put, [JR.lget(f, :error), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LPageContext_2(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_pageContext) when (is_binary(p_factoryName) or is_nil(p_factoryName)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_params = JR.anew(2, nil)
            l_classes = JR.anew(2, nil)
            l_abeFactory = AbeFactory.jm_getInstance()
            JR.aset(l_classes, 0, JR.class_name(p_hashMap))
            JR.aset(l_classes, 1, JR.call(l_abeFactory, :jm_getClass, [p_abeClientInformation, "javax.servlet.jsp.PageContext"]))
            JR.aset(l_params, 0, p_hashMap)
            JR.aset(l_params, 1, p_pageContext)
            l_anyType = JR.call(l_abeFactory, :jm_getInstance, [p_abeClientInformation, p_className, l_classes, l_params])
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_error = "Failed To Get Instance Args: HashMap=" <> JR.str(JR.call(p_hashMap, :jm_toString, [])) <> " PageContext=" <> JR.str(p_pageContext)
                JR.call(l_logUtil, :jm_put, [l_error, JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_getInstance(p_abeClientInformation, p_factoryName, p_className, p_hashMap, p_specialhashMap, p_pageContext) when (is_binary(p_factoryName) or is_nil(p_factoryName)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_params = JR.anew(3, nil)
            l_classes = JR.anew(3, nil)
            l_abeFactory = AbeFactory.jm_getInstance()
            JR.aset(l_classes, 0, JR.class_name(p_hashMap))
            JR.aset(l_classes, 1, JR.class_name(p_specialhashMap))
            JR.aset(l_classes, 2, JR.call(l_abeFactory, :jm_getClass, [p_abeClientInformation, "javax.servlet.jsp.PageContext"]))
            JR.aset(l_params, 0, p_hashMap)
            JR.aset(l_params, 1, p_specialhashMap)
            JR.aset(l_params, 2, p_pageContext)
            l_anyType = JR.call(l_abeFactory, :jm_getInstance, [p_abeClientInformation, p_className, l_classes, l_params])
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_error = "Failed To Get Instance Args: HashMap=" <> JR.str(JR.call(p_hashMap, :jm_toString, [])) <> " PageContext=" <> JR.str(p_pageContext)
                JR.call(l_logUtil, :jm_put, [l_error, JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(p_abeClientInformation, p_factoryName, p_className) when (is_binary(p_factoryName) or is_nil(p_factoryName)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_anyType = JR.call(AbeFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, p_className])
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(l_logUtil, :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(l_logUtil, :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.str(p_factoryName) <> "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


