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
# package org.allbinary.logic.io.file

defmodule FileLockUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAllPossible), do: BasicArrayList
  def jparam_type(:jm_getAllOrNone), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FileLockUtil.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FileLockUtil.jstatic_instance()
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


  def jm_getAll(this, p_vector, p_isReturnOnFailure) when is_boolean(p_isReturnOnFailure) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileLockVector = BasicArrayListD.jnew()
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n69586 = fn jloop_n69586, l_index ->
          if (l_index < l_size) do
            l_file = JR.call(p_vector, :jm_get, [l_index])
            l_fileLock = JR.call(this, :jm_getLock, [l_file])
            if (l_fileLock != nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["File Lock Obtained: " <> JR.str(JR.call(l_file, :jm_getAbsolutePath, [])), this, "getAll"])
                JR.call(l_fileLockVector, :jm_add, [l_fileLock])
            else
                if p_isReturnOnFailure do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Total Locks Obtained: " <> JR.str(JR.call(l_fileLockVector, :jm_size, [])), this, "getAll"])
                throw({:jreturn, l_fileLockVector})
            end
            end
            jloop_n69586.(jloop_n69586, JR.int32(l_index + 1))
          end
        end
        jloop_n69586.(jloop_n69586, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Total Locks Obtained: " <> JR.str(JR.call(l_fileLockVector, :jm_size, [])), this, "getAll"])
        throw({:jreturn, l_fileLockVector})
    end)
  end


  def jm_getAllPossible(this, p_vector) do
    _ = this
    JR.call(this, :jm_getAll, [p_vector, false])
  end


  def jm_getAllOrNone(this, p_vector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileLockVector = JR.call(this, :jm_getAll, [p_vector, true])
        if (JR.call(p_vector, :jm_size, []) != JR.call(l_fileLockVector, :jm_size, [])) do
            throw({:jreturn, BasicArrayListD.jnew()})
        else
            throw({:jreturn, l_fileLockVector})
        end
    end)
  end


  def jm_getLock(this, p_file) do
    cond do
      JR.instance_of(p_file, AbFile) -> jm_getLock__LAbFile_2(this, p_file)
      JR.instance_of(p_file, AbFileOutputStream) -> jm_getLock__LAbFileOutputStream_2(this, p_file)
      true -> jm_getLock__LFileChannel_2(this, p_file)
    end
  end

  # Java overload getLock(AbFileOutputStream fileOutputStream) has the guards of an earlier clause: that clause picks it by the argument classes

  # Java overload getLock(FileChannel fileChannel) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getLock__LAbFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_getLock, [AbFileOutputStream.jm_createFromAbFileAppend(p_file, true)])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Exception returns null", this, "getLock", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        after
            nil
        end
    end)
  end

  def jm_getLock__LAbFileOutputStream_2(this, p_fileOutputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_fileLock = JR.call(this, :jm_getLock, [JR.call(p_fileOutputStream, :jm_getChannel, [])])
            throw({:jreturn, l_fileLock})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Exception returns null", this, "getLock", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Finally - Closing FileOutputStream", this, "getLock"])
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [p_fileOutputStream])
        end
    end)
  end

  def jm_getLock__LFileChannel_2(this, p_fileChannel) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_fileLock = JR.call(p_fileChannel, :jm_tryLock, [])
            throw({:jreturn, l_fileLock})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Exception returns null", this, "getLock", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Finally - Closing FileChannel", this, "getLock"])
            JR.call(p_fileChannel, :jm_close, [])
        end
    end)
  end


end


