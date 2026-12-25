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
# package org.allbinary.input.automation.module.osgi

defmodule InputAutomationNewBundleRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RunnableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(:jm_isInstalled), do: String
  def jparam_type(:jm_install), do: URL
  def jparam_type(_), do: nil

def jstatic_FILE(), do: "file:"
  def jstatic_set_FILE(value), do: JR.static_put(__MODULE__, :FILE, value)
def jstatic_JAR_DIR_PROP(), do: "org.knopflerfish.gosg.jars"
  def jstatic_set_JAR_DIR_PROP(value), do: JR.static_put(__MODULE__, :JAR_DIR_PROP, value)
def jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH(), do: "ia/auto"
  def jstatic_set_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH(value), do: JR.static_put(__MODULE__, :INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH, value)
def jstatic_MODULES_START_LEVEL(), do: 8
  def jstatic_set_MODULES_START_LEVEL(value), do: JR.static_put(__MODULE__, :MODULES_START_LEVEL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputAutomationBundleActivator, nil)
    JR.put(this, :running, false)
    JR.put(this, :fileBasicArrayList, nil)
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


  def jnew(p_inputAutomationBundleActivator) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationBundleActivator)
    this
  end

  def jinit(this, p_inputAutomationBundleActivator) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :inputAutomationBundleActivator, p_inputAutomationBundleActivator)
        JR.rput(this, :fileBasicArrayList, BasicArrayListD.jnew())
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isRunning(this) do
    _ = this
    JR.get(this, :running)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :running, p_running)
    end)
  end


  def jm_updateModules(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "updateModules"])
        l_list = __MODULE__.jm_findNewModules(this)
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :bundle, nil)
        (jloop_n73732 = fn jloop_n73732, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bundle, __MODULE__.jm_install(this, JR.call(l_list, :jm_get, [l_index])))
            if (JR.lget(f, :bundle) != nil) do
                JR.call(JR.lget(f, :bundle), :jm_start, [InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL()])
            end
            jloop_n73732.(jloop_n73732, JR.int32(l_index + 1))
          end
        end
        jloop_n73732.(jloop_n73732, 0))
    end)
  end


  def jm_getAllJarSymbolicNameHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getAllJarSymbolicNameHashMap"])
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_jarFileBasicArrayList = __MODULE__.jm_getJarModuleFileBasicArrayList(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Jar Module Files: " <> JR.str(l_jarFileBasicArrayList), this, "getAllJarSymbolicNameHashMap"])
        l_size = JR.call(l_jarFileBasicArrayList, :jm_size, [])
        JR.lset(f, :file, nil)
        (jloop_n74260 = fn jloop_n74260, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :file, JR.call(l_jarFileBasicArrayList, :jm_get, [l_index]))
            if !JR.call(JR.lget(f, :file), :jm_isDirectory, []) do
                l_fileInputStream = FileInputStream.jnew(JR.lget(f, :file))
                l_jarInputStream = JarInputStream.jnew(l_fileInputStream)
                l_manifest = JR.call(l_jarInputStream, :jm_getManifest, [])
                if (l_manifest == nil) do
                    nil
                else
                    l_symbolicName = JR.call(JR.call(l_manifest, :jm_getMainAttributes, []), :jm_getValue, [Constants.jstatic_BUNDLE_SYMBOLICNAME()])
                    if (l_symbolicName != nil) do
                        JR.call(l_hashMap, :jm_put, [l_symbolicName, URL.jnew(JR.str(InputAutomationNewBundleRunnable.jstatic_FILE()) <> JR.str(JR.call(JR.lget(f, :file), :jm_getAbsolutePath, [])))])
                    end
                end
            end
            jloop_n74260.(jloop_n74260, JR.int32(l_index + 1))
          end
        end
        jloop_n74260.(jloop_n74260, 0))
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getJarModuleFileBasicArrayList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getJarModuleFileBasicArrayList"])
        JR.lset(f, :baseJarPath, J.System.jm_getProperty(InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP()))
        if String.starts_with?(JR.lget(f, :baseJarPath), InputAutomationNewBundleRunnable.jstatic_FILE()) do
            JR.lset(f, :baseJarPath, JR.substring(JR.lget(f, :baseJarPath), JR.call(InputAutomationNewBundleRunnable.jstatic_FILE(), :jm_length, [])))
        end
        l_jarFileFilter = BasicFileFilterUtil.jm_getInstance(".jar")
        l_path = JR.str(JR.lget(f, :baseJarPath)) <> JR.str(InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH())
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Path: " <> JR.str(l_path), this, "getJarModuleFileBasicArrayList"])
        l_file = J.File.jnew(l_path)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["File: " <> JR.str(JR.call(l_file, :jm_getAbsolutePath, [])) <> " isDirectory: " <> JR.str(JR.call(l_file, :jm_isDirectory, [])), this, "getJarModuleFileBasicArrayList"])
        throw({:jreturn, JR.call(SubDirectory.jm_getInstance(), :jm_search, [l_jarFileFilter, FileWrapperUtil.jm_wrapFile(l_file)])})
    end)
  end


  def jm_getInstalledJarSymbolicNameBasicArrayList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getInstalledJarSymbolicNameBasicArrayList"])
        l_vector = BasicArrayListD.jnew()
        l_bundleContext = InputAutomationBundleActivator.jm_getBundleContext()
        l_bundleArray = JR.call(l_bundleContext, :jm_getBundles, [])
        if (l_bundleArray != nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["bundleArray: " <> JR.str(JR.alength(l_bundleArray)), this, "getInputAutomationModuleServices"])
            (jloop_n75708 = fn jloop_n75708, l_index ->
              if (l_index < JR.alength(l_bundleArray)) do
                l_bundle = JR.aget(l_bundleArray, l_index)
                JR.call(l_vector, :jm_add, [JR.call(l_bundle, :jm_getSymbolicName, [])])
                jloop_n75708.(jloop_n75708, JR.int32(l_index + 1))
              end
            end
            jloop_n75708.(jloop_n75708, 0))
        end
        throw({:jreturn, l_vector})
    end)
  end


  def jm_isInstalled(this, p_symbolicName) when (is_binary(p_symbolicName) or is_nil(p_symbolicName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_symbolicName), this, "isInstalled"])
        l_list = __MODULE__.jm_getInstalledJarSymbolicNameBasicArrayList(this)
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :nextSymbolicName, nil)
        (jloop_n76120 = fn jloop_n76120, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextSymbolicName, JR.call(l_list, :jm_get, [l_index]))
            if (JR.call(JR.lget(f, :nextSymbolicName), :jm_compareTo, [p_symbolicName]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n76120.(jloop_n76120, JR.int32(l_index + 1))
          end
        end
        jloop_n76120.(jloop_n76120, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_findNewModules(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "findNewModules"])
        l_vector = BasicArrayListD.jnew()
        l_hashMap = __MODULE__.jm_getAllJarSymbolicNameHashMap(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["All: " <> JR.str(l_hashMap), this, "findNewModules"])
        l_set = JR.call(l_hashMap, :jm_keySet, [])
        l_symbolicNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_symbolicNameArray)
        (jloop_n76693 = fn jloop_n76693, l_index ->
          if (l_index < l_size) do
            l_symbolicName = JR.aget(l_symbolicNameArray, l_index)
            if !__MODULE__.jm_isInstalled(this, l_symbolicName) do
                JR.call(l_vector, :jm_add, [JR.call(l_hashMap, :jm_get, [l_symbolicName])])
            end
            jloop_n76693.(jloop_n76693, JR.int32(l_index + 1))
          end
        end
        jloop_n76693.(jloop_n76693, 0))
        throw({:jreturn, l_vector})
    end)
  end


  def jm_install(this, p_url) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_url), this, "install"])
        l_bundleContext = InputAutomationBundleActivator.jm_getBundleContext()
        throw({:jreturn, JR.call(l_bundleContext, :jm_installBundle, [JR.call(p_url, :jm_toString, [])])})
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(this, :jm_setRunning, [true])
            l_timeHelper = TimeDelayHelper.jnew(1000)
            JR.jwhile(fn -> JR.call(this, :jm_isRunning, []) end, fn ->
                JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :ELAPSED)) <> JR.str(JR.call(l_timeHelper, :jm_getElapsedTNT, [])), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                __MODULE__.jm_updateModules(this)
                throw(:jbreak)
            end)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


