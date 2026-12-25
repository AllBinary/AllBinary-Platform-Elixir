# 
# AllBinary Open License Version 1 
# Copyright (c) 2019 AllBinary 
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
# package org.allbinary.android

defmodule AndroidServicesUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isServiceRunning), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AndroidServicesUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :resourceUtil, nil)
    JR.put(this, :SERVICE_LIMIT_MAX, 0)
    JR.put(this, :IS_SERVICE_RUNNING, nil)
    JR.put(this, :SERVICE_NOT_FOUND_RUNNING, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :resourceUtil, ResourceUtil.jm_getInstance())
        JR.put(this, :SERVICE_LIMIT_MAX, 1000)
        JR.rput(this, :IS_SERVICE_RUNNING, "isServiceRunning")
        JR.rput(this, :SERVICE_NOT_FOUND_RUNNING, "Service not found Running: ")
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AndroidServicesUtil.jstatic_instance()
  end


  def jm_isServiceRunning(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_activityManager = JR.call(JR.call(JR.get(this, :resourceUtil), :jm_getContext, []), :jm_getSystemService, [Context.jstatic_ACTIVITY_SERVICE()])
        l_runningServicesList = JR.call(l_activityManager, :jm_getRunningServices, [JR.get(this, :SERVICE_LIMIT_MAX)])
        JR.lset(f, :runningServiceInfo, nil)
        JR.lset(f, :serviceComponent, nil)
        JR.lset(f, :serviceName, nil)
        l_size = JR.call(l_runningServicesList, :jm_size, [])
        (jloop_n70134 = fn jloop_n70134, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :runningServiceInfo, JR.call(l_runningServicesList, :jm_get, [l_index]))
            JR.lset(f, :serviceComponent, JR.get(JR.lget(f, :runningServiceInfo), :service))
            JR.lset(f, :serviceName, JR.call(JR.lget(f, :serviceComponent), :jm_toString, []))
            if (JR.index_of(JR.lget(f, :serviceName), p_name) >= 0) do
                throw({:jreturn, true})
            end
            jloop_n70134.(jloop_n70134, JR.int32(l_index + 1))
          end
        end
        jloop_n70134.(jloop_n70134, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SERVICE_NOT_FOUND_RUNNING)) <> JR.str(p_name), this, JR.get(this, :IS_SERVICE_RUNNING)])
        throw({:jreturn, false})
    end)
  end
end


