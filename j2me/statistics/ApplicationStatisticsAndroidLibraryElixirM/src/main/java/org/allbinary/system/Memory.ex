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
# package org.allbinary.system

#ActualPlatform
defmodule Memory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInfo, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInfo() do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_maxUtilizedMemoryAvailable = JR.call(J.Runtime.jm_getRuntime(), :jm_maxMemory, [])
        l_memoryUsed = JR.call(J.Runtime.jm_getRuntime(), :jm_totalMemory, [])
        JR.call(l_stringBuffer, :jm_append, ["APK Memory: Available: "])
        JR.call(l_stringBuffer, :jm_appendlong, [l_maxUtilizedMemoryAvailable])
        JR.call(l_stringBuffer, :jm_append, ["/"])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.call(J.Runtime.jm_getRuntime(), :jm_maxMemory, [])])
        JR.call(l_stringBuffer, :jm_append, [" Used: "])
        JR.call(l_stringBuffer, :jm_appendlong, [l_memoryUsed])
        JR.call(l_stringBuffer, :jm_append, [" Free: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.int64(l_maxUtilizedMemoryAvailable - l_memoryUsed)])
        JR.call(l_stringBuffer, :jm_append, ["/"])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.int64(JR.call(J.Runtime.jm_getRuntime(), :jm_maxMemory, []) - l_memoryUsed)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


