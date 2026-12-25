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
# package org.allbinary.input.automation.robot

defmodule InputRobotFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_loadLibraries, 1), do: true
  def jstatic_method?(:jm_loadLibrary, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: HelpSetListener
  def jparam_type(:jm_add), do: InputRobotInterface
  def jparam_type(:jm_get), do: String
  def jparam_type(_), do: nil

def jstatic_inputRobotFactory(), do: JR.static_get(__MODULE__, :inputRobotFactory, fn -> nil end)
  def jstatic_set_inputRobotFactory(value), do: JR.static_put(__MODULE__, :inputRobotFactory, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :inputRobotFactory, fn -> jstatic_set_inputRobotFactory(InputRobotFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :helpSetListenerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InputRobotFactory.jstatic_inputRobotFactory()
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
        try do
            l_graphenv = GraphicsEnvironment.jm_getLocalGraphicsEnvironment()
            l_screens = JR.call(l_graphenv, :jm_getScreenDevices, [])
            JR.lset(f, :inputRobotInterface, nil)
            (jloop_n70597 = fn jloop_n70597, l_i ->
              if (l_i < JR.alength(l_screens)) do
                JR.lset(f, :inputRobotInterface, InputRobot.jnew(JR.aget(l_screens, l_i)))
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Robot: " <> JR.str(JR.call(JR.lget(f, :inputRobotInterface), :jm_getName, [])), this, "getRobots"])
                JR.call(JR.call(this, :jm_get, []), :jm_put, [JR.call(JR.lget(f, :inputRobotInterface), :jm_getName, []), JR.lget(f, :inputRobotInterface)])
                jloop_n70597.(jloop_n70597, JR.int32(l_i + 1))
              end
            end
            jloop_n70597.(jloop_n70597, 0))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Robots: " <> JR.str(JR.call(JR.get(this, :hashtable), :jm_size, [])), this, "getRobots"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addListener(this, p_helpSetListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :helpSetListenerInterface, p_helpSetListenerInterface)
    end)
  end


  def jm_add(this, p_inputRobotInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding InputRobotInterface: " <> JR.str(JR.call(p_inputRobotInterface, :jm_getName, [])), this, "add"])
        JR.call(JR.call(this, :jm_get, []), :jm_put, [JR.call(p_inputRobotInterface, :jm_getName, []), p_inputRobotInterface])
        l_helpSet = JR.call(p_inputRobotInterface, :jm_getHelpSet, [])
        if (JR.get(this, :helpSetListenerInterface) != nil) do
            if (l_helpSet != nil) do
                if !JavaHelpSetNotifier.jm_isNotified(l_helpSet) do
                    l_helpSetEvent = HelpSetEvent.jnew(this, l_helpSet, HelpSetEvent.jstatic_HELPSET_ADDED())
                    JR.call(JR.get(this, :helpSetListenerInterface), :jm_helpSetAdded, [l_helpSetEvent])
                end
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Null HelpSet For: " <> JR.str(JR.call(p_inputRobotInterface, :jm_getName, [])), this, "add"])
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No HelpSet Listener", this, "add"])
        end
    end)
  end


  def jm_loadLibraries(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_set = JR.call(JR.call(this, :jm_get, []), :jm_keySet, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Loading Libraries", this, "loadLibraries"])
        l_nameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_nameArray)
        (jloop_n71846 = fn jloop_n71846, l_index ->
          if (l_index < l_size) do
            l_inputRobotInterface = JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [JR.aget(l_nameArray, l_index)])
            InputRobotFactory.jm_loadLibrary(l_inputRobotInterface)
            jloop_n71846.(jloop_n71846, JR.int32(l_index + 1))
          end
        end
        jloop_n71846.(jloop_n71846, 0))
    end)
  end

  def jm_loadLibraries(p_collection) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, ["Loading Libraries", "InputRobotFactory", "loadLibraries"])
        l_iterator = JR.call(p_collection, :jm_iterator, [])
        JR.jwhile(fn -> JR.call(l_iterator, :jm_hasNext, []) end, fn ->
            InputRobotFactory.jm_loadLibrary(JR.call(l_iterator, :jm_next, []))
        end)
    end)
  end



  def jm_loadLibrary(p_inputRobotInterface) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        if InterfaceUtil.jm_isImplemented("SecuredNativeLibraryInterface", p_inputRobotInterface) do
            JR.call(l_logUtil, :jm_putF, ["Loading Library: " <> JR.str(JR.call(p_inputRobotInterface, :jm_getName, [])), "InputRobotFactory", "loadLibraries"])
            l_securedNativeLibraryInterface = p_inputRobotInterface
            JR.call(l_securedNativeLibraryInterface, :jm_load, [])
        end
    end)
  end


  def jm_unloadLibraries(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Unloading Libraries", this, "unloadLibraries"])
        l_set = JR.call(JR.call(this, :jm_get, []), :jm_keySet, [])
        JR.lset(f, :inputRobotInterface, nil)
        l_inputRobotArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_inputRobotArray)
        (jloop_n72861 = fn jloop_n72861, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :inputRobotInterface, JR.call(this, :jm_get, [JR.aget(l_inputRobotArray, l_index)]))
            if InterfaceUtil.jm_isImplemented("SecuredNativeLibraryInterface", JR.lget(f, :inputRobotInterface)) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Unloading Library: " <> JR.str(JR.call(JR.lget(f, :inputRobotInterface), :jm_getName, [])), this, "unloadLibraries"])
                l_securedNativeLibraryInterface = JR.lget(f, :inputRobotInterface)
                JR.call(l_securedNativeLibraryInterface, :jm_unload, [])
            end
            jloop_n72861.(jloop_n72861, JR.int32(l_index + 1))
          end
        end
        jloop_n72861.(jloop_n72861, 0))
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :hashtable)
  end


  def jm_get(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting Robot: " <> JR.str(p_name), this, "getRobots"])
        throw({:jreturn, JR.call(JR.get(this, :hashtable), :jm_get, [p_name])})
    end)
  end
end


