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
# package org.allbinary.business.init

defmodule InitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: J.HashMap
  def jparam_type(:jm_setTesting), do: String
  def jparam_type(:jm_setTestHtmlPath), do: AbPath
  def jparam_type(:jm_setMainPath), do: AbPath
  def jparam_type(:jm_isMainPathValid), do: AbPath
  def jparam_type(:jm_isTestHtmlPathValid), do: AbPath
  def jparam_type(:jm_isTestingValid), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InitInfo.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TESTING, nil)
    JR.put(this, :MAINPATH, nil)
    JR.put(this, :TESTHTMLPATH, nil)
    JR.put(this, :testing, nil)
    JR.put(this, :mainPath, nil)
    JR.put(this, :testHtmlPath, nil)
    JR.put(this, :hasRead, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TESTING, "TESTING")
        JR.rput(this, :MAINPATH, "MAINPATH")
        JR.rput(this, :TESTHTMLPATH, "TESTHTMLPATH")
        JR.rput(this, :testing, nil)
        JR.rput(this, :mainPath, nil)
        JR.rput(this, :testHtmlPath, nil)
        JR.put(this, :hasRead, false)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InitInfo.jstatic_instance()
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


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_initInfoEntity = InitInfoEntity.jnew()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                PreLogUtil.jm_put("created entity", "InitInfo", "set()")
            end
            if !JR.call(l_initInfoEntity, :jm_is, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    PreLogUtil.jm_put("adding", "InitInfo", "set()")
                end
                JR.call(l_initInfoEntity, :jm_add, [])
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    PreLogUtil.jm_put("update", "InitInfo", "set()")
                end
                JR.call(l_initInfoEntity, :jm_update, [])
            end
            JR.put(this, :hasRead, false)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("error", "InitInfo", "set()", JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_set(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.rput(this, :testing, JR.call(p_hashMap, :jm_get, [JR.get(this, :TESTING)]))
            JR.rput(this, :mainPath, AbPath.jnew(JR.call(p_hashMap, :jm_get, [JR.get(this, :MAINPATH)]), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
            JR.rput(this, :testHtmlPath, AbPath.jnew(JR.call(p_hashMap, :jm_get, [JR.get(this, :TESTHTMLPATH)]), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("error", "InitInfo", "set()", JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.rput(this, :testing, nil)
            JR.rput(this, :mainPath, nil)
            JR.rput(this, :testHtmlPath, nil)
            l_initInfoEntity = InitInfoEntity.jnew()
            JR.call(l_initInfoEntity, :jm_get, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("error", "InitInfo", "set()", JR.lget(f, :e))
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setHasRead(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hasRead, p_value)
    end)
  end


  def jm_updateIfNeeded(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.get(this, :hasRead) do
                JR.put(this, :hasRead, true)
                __MODULE__.jm_get(this)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("error", "InitInfo", "updateIfNeeded()", JR.lget(f, :e))
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isTesting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_updateIfNeeded(this)
            throw({:jreturn, JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :testing)])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("error", "InitInfo", "updateIfNeeded()", JR.lget(f, :e))
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getTesting(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, JR.get(this, :testing)})
    end)
  end


  def jm_getTestHtmlPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        if (JR.get(this, :testHtmlPath) != nil) do
            throw({:jreturn, JR.call(JR.get(this, :testHtmlPath), :jm_toString, [])})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_getMainPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        if (JR.get(this, :mainPath) != nil) do
            throw({:jreturn, JR.call(JR.get(this, :mainPath), :jm_toString, [])})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_setTesting(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testing, p_value)
    end)
  end


  def jm_setTestHtmlPath(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testHtmlPath, p_value)
    end)
  end


  def jm_setMainPath(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mainPath, p_value)
    end)
  end


  def jm_isMainPathValid(this, p_abPath) do
    _ = this
    true
  end


  def jm_isTestHtmlPathValid(this, p_abPath) do
    _ = this
    true
  end


  def jm_isTestingValid(this, p_testing) when (is_binary(p_testing) or is_nil(p_testing)) do
    _ = this
    JR.call(BooleanUtil.jm_getInstance(), :jm_isStringBoolean, [p_testing])
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(this, :TESTING), JR.call(this, :jm_getTesting, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(this, :MAINPATH), JR.call(this, :jm_getMainPath, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(this, :TESTHTMLPATH), JR.call(this, :jm_getTestHtmlPath, [])])
        throw({:jreturn, l_hashMap})
    end)
  end
end


