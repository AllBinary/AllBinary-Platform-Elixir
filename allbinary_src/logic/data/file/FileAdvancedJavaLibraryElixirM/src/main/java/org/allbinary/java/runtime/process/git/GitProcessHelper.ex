# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.java.runtime.process.git

#Do not use this instead just skip target, build, Application paths.
defmodule GitProcessHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isTracked), do: AbFile
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GitProcessHelper.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :trackedStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :trackedStrings, TrackedStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GitProcessHelper.jstatic_instance()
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
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        l_THIS_IS_SLOW = "This is slow consider path exclusion instead"
        JR.call(l_logUtil, :jm_putF, [l_THIS_IS_SLOW, this, JR.get(l_commonStrings, :CONSTRUCTOR)])
    end)
  end


  def jm_trackedFiles(this, p_rootAsString, p_pathspec) when (is_binary(p_rootAsString) or is_nil(p_rootAsString)) and (is_binary(p_pathspec) or is_nil(p_pathspec)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_trackedFiles, [p_rootAsString, p_pathspec, ".java"])})
    end)
  end


  def jm_trackedFiles(this, p_rootAsString, p_pathspec, p_suffix) when (is_binary(p_rootAsString) or is_nil(p_rootAsString)) and (is_binary(p_pathspec) or is_nil(p_pathspec)) and (is_binary(p_suffix) or is_nil(p_suffix)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_process = JR.call(JR.call(ProcessBuilder.jnew(JR.get(JR.get(this, :trackedStrings), :GIT_COMMAND), JR.get(JR.get(this, :trackedStrings), :CHANGE_DIRECTORY_OPTION), p_rootAsString, JR.get(JR.get(this, :trackedStrings), :LIST_FILES_COMMAND), JR.get(JR.get(this, :trackedStrings), :SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE), JR.get(JR.get(this, :trackedStrings), :PATHSPEC_SEPARATOR), p_pathspec), :jm_redirectError, [JR.get(ProcessBuilder.jstatic_Redirect(), :INHERIT)]), :jm_start, [])
        l_output = JR.call(JR.call(l_process, :jm_getInputStream, []), :jm_readAllBytes, [])
        l_exitCode = JR.call(l_process, :jm_waitFor, [])
        if (l_exitCode != 0) do
            throw({:jexception, JR.exception("IllegalStateException", JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["git ls-files failed for "]), :jm_append, [p_rootAsString]), :jm_append, [" with exit code "]), :jm_appendint, [l_exitCode]), :jm_toString, []))})
        end
        l_files = J.ArrayList.jnew()
        JR.lset(f, :start, 0)
        JR.lset(f, :relativePath, nil)
        (jloop_n71074 = fn jloop_n71074, l_index ->
          if (l_index < JR.alength(l_output)) do
            if (JR.int32(JR.aget(l_output, l_index)) == 0) do
                JR.lset(f, :relativePath, JR.from_chars(l_output, JR.lget(f, :start), JR.int32(l_index - JR.lget(f, :start)), StandardCharsets.jstatic_UTF_8()))
                if String.ends_with?(JR.lget(f, :relativePath), p_suffix) do
                    JR.call(l_files, :jm_add, [JR.lget(f, :relativePath)])
                end
                JR.lset(f, :start, JR.int32(l_index + 1))
            end
            jloop_n71074.(jloop_n71074, JR.int32(l_index + 1))
          end
        end
        jloop_n71074.(jloop_n71074, 0))
        throw({:jreturn, l_files})
    end)
  end


  def jm_isTracked(this, p_file) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_nativeFile = AbFileNativeUtil.jm_get(p_file)
            l_parentFile = JR.call(l_nativeFile, :jm_getParentFile, [])
            l_process = JR.call(JR.call(ProcessBuilder.jnew(JR.get(JR.get(this, :trackedStrings), :GIT_COMMAND), JR.get(JR.get(this, :trackedStrings), :CHANGE_DIRECTORY_OPTION), JR.call(l_parentFile, :jm_getPath, []), JR.get(JR.get(this, :trackedStrings), :LIST_FILES_COMMAND), JR.get(JR.get(this, :trackedStrings), :ERROR_UNMATCH_OPTION), JR.get(JR.get(this, :trackedStrings), :PATHSPEC_SEPARATOR), JR.call(l_nativeFile, :jm_getName, [])), :jm_redirectErrorStream, [true]), :jm_start, [])
            JR.call(JR.call(l_process, :jm_getInputStream, []), :jm_readAllBytes, [])
            throw({:jreturn, (JR.call(l_process, :jm_waitFor, []) == 0)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


