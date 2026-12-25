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

defmodule FileWrapperUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_wrapFiles, 1), do: true
  def jstatic_method?(:jm_wrapFile, 1), do: true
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


  def jm_wrapFiles(p_files) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_abFileArray = JR.anew(JR.alength(p_files), nil)
            (jloop_n67363 = fn jloop_n67363, l_index ->
              if (l_index >= 0) do
                JR.aset(l_abFileArray, l_index, AbFile.jnew(JR.aget(p_files, l_index)))
                jloop_n67363.(jloop_n67363, JR.int32(l_index - 1))
              end
            end
            jloop_n67363.(jloop_n67363, JR.int32(JR.alength(p_files) - 1)))
            throw({:jreturn, l_abFileArray})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putSE("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", JR.lget(f, :e))
            throw({:jreturn, JR.anew(0, nil)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_wrapFile(p_file) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, AbFile.jnew(p_file)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putSE("Exception Wrapping File", "FileWrapperUtil", "wrapFile", JR.lget(f, :e))
            throw({:jreturn, AbFile.jstatic_NULL_FILE()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


