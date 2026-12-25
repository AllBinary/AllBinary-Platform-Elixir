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
# package org.allbinary.business.installer

defmodule InitializeCloud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CLOUD(), do: "cloud/"
  def jstatic_set_CLOUD(value), do: JR.static_put(__MODULE__, :CLOUD, value)
def jstatic_CLOUD_UPDATE(), do: "cloudupdate/"
  def jstatic_set_CLOUD_UPDATE(value), do: JR.static_put(__MODULE__, :CLOUD_UPDATE, value)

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


  def jm_initialize(this, p_cloud, p_overwriteNewer, p_overwriteAll, p_current, p_total) when (is_binary(p_cloud) or is_nil(p_cloud)) and is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) and is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(AbIOSystem.jm_getInstance(), :jm_isType, ["com.vobject.appengine.java.io"]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
                JR.call(l_stringBuffer, :jm_append, [p_cloud])
                JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :DATA_PATH)])
                l_path = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
                l_realPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                l_file = AbFile.jm_createAbFileFromAbPath(l_path)
                l_fileBasicArrayList = JR.call(Directory.jm_getInstance(), :jm_search, [l_file, true])
                l_size = JR.call(l_fileBasicArrayList, :jm_size, [])
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Searched: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_path, :jm_toFileSystemString, [])])
                JR.call(l_stringBuffer, :jm_append, [" BasicArrayList: "])
                JR.call(l_stringBuffer, :jm_appendint, [l_size])
                l_portion = JR.int32(JR.idiv(l_size, p_total) + 1)
                l_start = JR.int32(l_portion * p_current)
                JR.lset(f, :end, JR.int32(l_start + l_portion))
                if (JR.lget(f, :end) > l_size) do
                    JR.lset(f, :end, l_size)
                end
                JR.call(l_stringBuffer, :jm_append, [" Section: "])
                JR.call(l_stringBuffer, :jm_appendint, [l_start])
                JR.call(l_stringBuffer, :jm_append, [" - "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :end)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "initialize()"])
                JR.lset(f, :nextFile, nil)
                (jloop_n71585 = fn jloop_n71585, l_index ->
                  if (l_index < JR.lget(f, :end)) do
                    JR.lset(f, :nextFile, JR.call(l_fileBasicArrayList, :jm_get, [l_index]))
                    if JR.call(JR.lget(f, :nextFile), :jm_isDirectory, []) do
                        nil
                    else
                        JR.call(FileUtil.jm_getInstance(), :jm_copyToCloud, [JR.lget(f, :nextFile), l_path, l_realPath, p_cloud, p_overwriteNewer, p_overwriteAll])
                    end
                    jloop_n71585.(jloop_n71585, JR.int32(l_index + 1))
                  end
                end
                jloop_n71585.(jloop_n71585, l_start))
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Copied Files To Cloud", this, "initialize()"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to copy installer files into cloud", this, "initialize()", JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


