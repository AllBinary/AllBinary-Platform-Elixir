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

defmodule AbeClassLoader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ClassLoader
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_findLoadedClass1), do: String
  def jparam_type(:jm_loadClass), do: String
  def jparam_type(:jm_loadClassBytesFromFile), do: String
  def jparam_type(_), do: nil

def jstatic_classes(), do: JR.static_get(__MODULE__, :classes, fn -> nil end)
  def jstatic_set_classes(value), do: JR.static_put(__MODULE__, :classes, value)
def jstatic_PATH(), do: JR.static_get(__MODULE__, :PATH, fn -> nil end)
  def jstatic_set_PATH(value), do: JR.static_put(__MODULE__, :PATH, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :classes, fn -> jstatic_set_classes(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abCryptUtil, nil)
    JR.put(this, :LOAD_CLASS, nil)
    JR.put(this, :ENCRYPTED_EXTENSION, nil)
    JR.put(this, :key, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abCryptUtil, AbCryptUtil.jm_getInstance())
        JR.rput(this, :LOAD_CLASS, "loadClass")
        JR.rput(this, :ENCRYPTED_EXTENSION, JR.str(JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)) <> "abc")
        
    nil
  end


  def jnew(p_parent, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_key)
    this
  end

  def jinit(this, p_parent, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ClassLoader.jinit(this, p_parent)
        AbeClassLoader.jinitfields(this)
        JR.rput(this, :key, p_key)
        AbeClassLoader.jstatic_set_PATH(JR.str(URLGLOBALS.jm_getWebappPath()) <> "WEB-INF/classes/")
    end)
  end


  def jm_findLoadedClass1(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    JR.call(AbeClassLoader.jstatic_classes(), :jm_get, [p_name])
  end

  def jm_findLoadedClass1(this, a1), do: JR.scall(ClassLoader, :jm_findLoadedClass1, [this, a1])


  def jm_loadClass(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    JR.call(this, :jm_loadClass, [p_name, false])
  end

  def jm_loadClass(this, a1), do: JR.scall(ClassLoader, :jm_loadClass, [this, a1])


  def jm_loadClass(this, p_name, p_resolve) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_resolve) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :loadedWith, "findLoadedClass1")
        l_logBuffer = LogBuffer.jnew()
        try do
            JR.lset(f, :myClass, JR.call(this, :jm_findLoadedClass1, [p_name]))
            if (JR.lget(f, :myClass) == nil) do
                try do
                    JR.lset(f, :loadedWith, "super.loadClass")
                    l_normalClass = JR.scall(ClassLoader, :jm_loadClass, [this, p_name, p_resolve])
                    if (l_normalClass != nil) do
                        throw({:jreturn, l_normalClass})
                    end
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "ClassNotFoundException", J.ClassNotFoundException) ->
                                JR.lset(f, :e, jexception)
                    JR.call(l_logBuffer, :jm_add, [LogFactory.jm_getInstance("Failed to Load Class: " <> JR.str(p_name) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS), JR.lget(f, :e))])
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e, jexception)
                    JR.call(l_logBuffer, :jm_add, [LogFactory.jm_getInstance("Failed to Load Class: " <> JR.str(p_name) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS), JR.lget(f, :e))])
                            JR.exception_is(jexception, "NoClassDefFoundError", J.NoClassDefFoundError) ->
                                JR.lset(f, :e, jexception)
                    JR.call(l_logBuffer, :jm_add, [LogFactory.jm_getInstanceF("NoClassDefFoundError Failed Loaded Class: " <> JR.str(p_name) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS))])
                            true -> throw({:jexception, jexception})
                        end
                end
                l_classBytes = __MODULE__.jm_loadClassBytesFromFile(this, p_name)
                if (l_classBytes == nil) do
                    throw({:jexception, J.ClassNotFoundException.jnew("My Bytes not loaded for: " <> JR.str(p_name) <> "\nwith: " <> "loadClassBytes")})
                end
                JR.lset(f, :myClass, JR.implicit(this, __MODULE__, :jm_defineClass, [p_name, l_classBytes, 0, JR.alength(l_classBytes)]))
                if (JR.lget(f, :myClass) == nil) do
                    throw({:jexception, J.ClassNotFoundException.jnew("My Class Not Defineable for: " <> JR.str(p_name) <> "\nwith: " <> "loadClassBytes")})
                end
                JR.call(AbeClassLoader.jstatic_classes(), :jm_put, [p_name, JR.lget(f, :myClass)])
            else
                JR.call(l_logBuffer, :jm_add, [LogFactory.jm_getInstanceF("Already Loaded: " <> JR.str(p_name) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS))])
            end
            JR.implicit(this, __MODULE__, :jm_resolveClass, [JR.lget(f, :myClass)])
            throw({:jreturn, JR.lget(f, :myClass)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(l_logBuffer, :jm_logAll, [])
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure loading: " <> JR.str(p_name) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_loadClass(this, a1, a2), do: JR.scall(ClassLoader, :jm_loadClass, [this, a1, a2])


  def jm_loadClassBytesFromFile(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :in, nil)
        JR.lset(f, :cname, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        try do
            JR.lset(f, :cname, JR.str(AbeClassLoader.jstatic_PATH()) <> JR.str(JR.call(p_name, :jm_replace, [?., JR.get(AbPathData.jm_getInstance(), :SEPARATORCHAR)])) <> JR.str(JR.get(this, :ENCRYPTED_EXTENSION)))
            JR.lset(f, :in, FileInputStream.jnew(JR.lget(f, :cname)))
            l_decrypted = JR.call(JR.get(this, :abCryptUtil), :jm_decrypt, [JR.lget(f, :in), JR.get(this, :key)])
            throw({:jreturn, l_decrypted})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["(Before LogBuffer Output) Failure loading Encrypted: " <> JR.str(p_name) <> " File: " <> JR.str(JR.lget(f, :cname)), "AbeClassLoader", "loadClassBytes", JR.lget(f, :e)])
            end
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :in)])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :loadedWith, "loadClassBytes")
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["(Before LogBuffer Output) Failed to Loaded Class: " <> JR.str(p_name) <> " File: " <> JR.str(JR.lget(f, :cname)) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, "loadClassBytes", JR.lget(f, :e)])
            end
                    JR.exception_is(jexception, "NoClassDefFoundError", J.NoClassDefFoundError) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :loadedWith, "loadClassBytes")
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " <> JR.str(p_name) <> " File: " <> JR.str(JR.lget(f, :cname)) <> "\nwith: " <> JR.str(JR.lget(f, :loadedWith)), this, "loadClassBytes"])
            end
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end

  def jm_loadClassBytesFromFile(this, a1), do: JR.scall(ClassLoader, :jm_loadClassBytesFromFile, [this, a1])


  def jm_oldLoadClass(this, p_name, p_resolve) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_resolve) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :loadedWith, "findLoadedClass1")
        try do
            JR.lset(f, :myClass, JR.call(this, :jm_findLoadedClass1, [p_name]))
            if (JR.lget(f, :myClass) == nil) do
                try do
                    JR.lset(f, :loadedWith, "super.loadClass")
                    l_normalClass = JR.scall(ClassLoader, :jm_loadClass, [this, p_name, p_resolve])
                    if (l_normalClass != nil) do
                        throw({:jreturn, l_normalClass})
                    end
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "ClassNotFoundException", J.ClassNotFoundException) ->
                                JR.lset(f, :e, jexception)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADER)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed Loaded Class: " <> JR.str(p_name) <> " with: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS)])
                    end
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e, jexception)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADER)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed Loaded Class: " <> JR.str(p_name) <> " with: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS)])
                    end
                            JR.exception_is(jexception, "NoClassDefFoundError", J.NoClassDefFoundError) ->
                                JR.lset(f, :e, jexception)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADER)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed Loaded Class: " <> JR.str(p_name) <> " with: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS)])
                    end
                            true -> throw({:jexception, jexception})
                        end
                end
                JR.lset(f, :loadedWith, "loadClassBytes")
                l_classBytes = __MODULE__.jm_loadClassBytesFromFile(this, p_name)
                if (l_classBytes == nil) do
                    throw({:jexception, J.ClassNotFoundException.jnew("Bytes not loaded for: " <> JR.str(p_name))})
                end
                JR.lset(f, :myClass, JR.implicit(this, __MODULE__, :jm_defineClass, [p_name, l_classBytes, 0, JR.alength(l_classBytes)]))
                if (JR.lget(f, :myClass) == nil) do
                    throw({:jexception, J.ClassNotFoundException.jnew("Class Not Defineable for: " <> JR.str(p_name))})
                end
                JR.call(AbeClassLoader.jstatic_classes(), :jm_put, [p_name, JR.lget(f, :myClass)])
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Already Loaded: " <> JR.str(p_name) <> " with: " <> JR.str(JR.lget(f, :loadedWith)), this, JR.get(this, :LOAD_CLASS)])
                end
            end
            JR.implicit(this, __MODULE__, :jm_resolveClass, [JR.lget(f, :myClass)])
            throw({:jreturn, JR.lget(f, :myClass)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failure loading: " <> JR.str(p_name), "AbeClassLoader", JR.get(this, :LOAD_CLASS), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_oldLoadClass(this, a1, a2), do: JR.scall(ClassLoader, :jm_oldLoadClass, [this, a1, a2])
end


