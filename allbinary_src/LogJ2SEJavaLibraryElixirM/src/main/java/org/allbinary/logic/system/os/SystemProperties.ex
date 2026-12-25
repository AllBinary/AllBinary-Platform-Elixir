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
# package org.allbinary.logic.system.os

defmodule SystemProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_printUsage), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SystemProperties.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :OS_NAME, nil)
    JR.put(this, :OS_ARCH, nil)
    JR.put(this, :OS_VERSION, nil)
    JR.put(this, :USER_HOME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :OS_NAME, "os.name")
        JR.rput(this, :OS_ARCH, "os.arch")
        JR.rput(this, :OS_VERSION, "os.version")
        JR.rput(this, :USER_HOME, "user.home")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SystemProperties.jstatic_instance()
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


  def jm_getName(this) do
    _ = this
    J.System.jm_getProperty(JR.get(this, :OS_NAME))
  end


  def jm_getArch(this) do
    _ = this
    J.System.jm_getProperty(JR.get(this, :OS_ARCH))
  end


  def jm_getVersion(this) do
    _ = this
    J.System.jm_getProperty(JR.get(this, :OS_VERSION))
  end


  def jm_getUserHomePath(this) do
    _ = this
    J.System.jm_getProperty(JR.get(this, :USER_HOME))
  end


  def jm_getJavaHome(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("java.java.home")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getJavaHome()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getTempDir(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("java.io.tmpdir")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getTempDir()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getLibraryPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("java.library.path")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getLibraryPath()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getClassPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("java.class.path")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getClassPath()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getUserHome(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("user.home")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getUserHome()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getUserDir(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, J.System.jm_getProperty("user.dir")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getUserDir()", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_printUsage(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        IO.puts(JR.str(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Usage: java -cp "]), :jm_append, [JR.call(this, :jm_getClassPath, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.class_name(p_anyType)]), :jm_toString, [])))
    end)
  end
end


