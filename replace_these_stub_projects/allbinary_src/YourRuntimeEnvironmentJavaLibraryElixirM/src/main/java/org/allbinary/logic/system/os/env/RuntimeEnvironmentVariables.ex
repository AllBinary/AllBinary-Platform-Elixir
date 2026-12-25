# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env

defmodule RuntimeEnvironmentVariables do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getVariable), do: String
  def jparam_type(:jm_updateLibraryPath), do: String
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


  def jm_getTest1(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, J.System.jm_getProperty("java.java.home")})
    end)
  end


  def jm_getVariable(this, p_var) when (is_binary(p_var) or is_nil(p_var)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_environmentVariables = JR.call(this, :jm_get, [])
        throw({:jreturn, JR.call(l_environmentVariables, :jm_getProperty, [p_var])})
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :process, nil)
            l_environmentVariables = J.Properties.jnew()
            l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
            l_osName = JR.call(l_operatingSystemInterface, :jm_getName, [])
            l_linuxCommand = "env"
            l_windowsCommand = "cmd.exe /c set"
            l_solarisCommand = l_linuxCommand
            l_operatingSystems = OperatingSystems.jm_getInstance()
            if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :LINUX)]) == 0) do
                JR.lset(f, :process, JR.call(J.Runtime.jm_getRuntime(), :jm_exec, [l_linuxCommand]))
            else
                if (JR.index_of(l_osName, JR.get(l_operatingSystems, :WINDOWS)) >= 0) do
                JR.lset(f, :process, JR.call(J.Runtime.jm_getRuntime(), :jm_exec, [l_windowsCommand]))
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :SOLARIS)]) == 0) do
                JR.lset(f, :process, JR.call(J.Runtime.jm_getRuntime(), :jm_exec, [l_solarisCommand]))
            else
                throw({:jexception, JR.exception("Exception", "")})
            end
            end
            end
            l_processInputStreamReader = InputStreamReader.jnew(JR.call(JR.lget(f, :process), :jm_getInputStream, []))
            l_bufferedReader = BufferedReader.jnew(l_processInputStreamReader)
            JR.lset(f, :keyValuePair, nil)
            JR.jwhile(fn -> ((JR.lset(f, :keyValuePair, JR.call(l_bufferedReader, :jm_readLine, []))) != nil) end, fn ->
                l_index = JR.index_of(JR.lget(f, :keyValuePair), ?=)
                l_key = JR.substring(JR.lget(f, :keyValuePair), 0, l_index)
                l_value = JR.substring(JR.lget(f, :keyValuePair), JR.int32(l_index + 1))
                JR.call(l_environmentVariables, :jm_put, [l_key, l_value])
            end)
            throw({:jreturn, l_environmentVariables})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "get()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getTempDir()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getLibraryPath()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getClassPath()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateLibraryPath(this, p_libPath) when (is_binary(p_libPath) or is_nil(p_libPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_existingPath = JR.call(this, :jm_getLibraryPath, [])
            J.System.jm_setProperty("java.library.path", JR.str(p_libPath) <> ":" <> JR.str(l_existingPath))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updateLibraryPath()", JR.lget(f, :e)])
            end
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getUserHome()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getUserDir()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            nil
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "get()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setVariable(this, p_var, p_val) when (is_binary(p_var) or is_nil(p_var)) and (is_binary(p_val) or is_nil(p_val)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :process, nil)
            l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
            l_operatingSystems = OperatingSystems.jm_getInstance()
            l_osName = JR.call(l_operatingSystemInterface, :jm_getName, [])
            l_windowsCommand = "cmd.exe /c set" <> JR.str(p_var) <> "=" <> JR.str(p_val)
            if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :LINUX)]) == 0) do
                throw({:jexception, JR.exception("Exception", "")})
            else
                if (JR.index_of(l_osName, JR.get(l_operatingSystems, :WINDOWS)) >= 0) do
                JR.lset(f, :process, JR.call(J.Runtime.jm_getRuntime(), :jm_exec, [l_windowsCommand]))
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :SOLARIS)]) == 0) do
                throw({:jexception, JR.exception("Exception", "")})
            else
                throw({:jexception, JR.exception("Exception", "")})
            end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setVariable()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


