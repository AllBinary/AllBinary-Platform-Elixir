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
# package org.allbinary.logic.system.loader

defmodule AbeFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :useCustomLoader, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :useCustomLoader, false)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbeFactory.jstatic_instance()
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


  def jm_getInstance(this, p_abeClientInformation, p_className) when (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(JR.call(this, :jm_getClass, [p_abeClientInformation, p_className]), :jm_newInstance, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure for: " <> JR.str(p_className), this, "getInstance(classname)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure for: " <> JR.str(p_className), this, "getInstance(classname)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_className, p_classes, p_params) when (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :constructor, nil)
        try do
            l_parent = WebappClassLoaderInfo.jm_getLoader()
            if JR.get(this, :useCustomLoader) do
                l_loader = AbeClassLoader.jnew(l_parent, JR.call(AbKeys.jm_getInstance(), :jm_getKey, [p_abeClientInformation, p_className]))
                JR.lset(f, :myClass, JR.call(l_loader, :jm_loadClass, [p_className]))
                JR.lset(f, :constructor, JR.call(JR.lget(f, :myClass), :jm_getConstructor, [p_classes]))
                throw({:jreturn, JR.call(JR.lget(f, :constructor), :jm_newInstance, [p_params])})
            else
                JR.lset(f, :myClass, JR.call(l_parent, :jm_loadClass, [p_className]))
                JR.lset(f, :constructor, JR.call(JR.lget(f, :myClass), :jm_getConstructor, [p_classes]))
                throw({:jreturn, JR.call(JR.lget(f, :constructor), :jm_newInstance, [p_params])})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Failure for: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_className])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [ConstructorUtil.jm_view(JR.lget(f, :constructor), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "getInstance(className,params)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Failure for: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_className])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [ConstructorUtil.jm_view(JR.lget(f, :constructor), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "getInstance(className,params)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getClass(this, p_abeClientInformation, p_className) when (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_parent = WebappClassLoaderInfo.jm_getLoader()
            if JR.get(this, :useCustomLoader) do
                l_loader = AbeClassLoader.jnew(l_parent, JR.call(AbKeys.jm_getInstance(), :jm_getKey, [p_abeClientInformation, p_className]))
                JR.lset(f, :c, JR.call(l_loader, :jm_loadClass, [p_className]))
                throw({:jreturn, JR.lget(f, :c)})
            else
                JR.lset(f, :c, JR.call(l_parent, :jm_loadClass, [p_className]))
                throw({:jreturn, JR.lget(f, :c)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure for: " <> JR.str(p_className), this, "getClass(className)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure for: " <> JR.str(p_className), this, "getClass(className)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


