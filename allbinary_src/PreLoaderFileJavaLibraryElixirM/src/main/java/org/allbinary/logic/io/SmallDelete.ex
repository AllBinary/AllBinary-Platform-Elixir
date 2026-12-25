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
# package org.allbinary.logic.io

defmodule SmallDelete do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :fileName, nil)
    JR.put(this, :string, nil)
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


  def jnew(p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileName)
    this
  end

  def jinit(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileName, p_fileName)
        JR.rput(this, :string, JR.call(AbFileSystem.jm_getInstance(), :jm_readAsString, [p_fileName]))
    end)
  end


  def jm_deleteAtStart(this, p_start, p_end) when (is_binary(p_start) or is_nil(p_start)) and (is_binary(p_end) or is_nil(p_end)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :beginIndex, 0)
            JR.lset(f, :endIndex, 0)
            JR.lset(f, :beginIndex, JR.index_of(JR.get(this, :string), p_start))
            JR.lset(f, :endIndex, JR.index_of(JR.get(this, :string), p_end))
            if (((((JR.lget(f, :endIndex) > JR.lget(f, :beginIndex)) && (JR.lget(f, :beginIndex) >= 0)) && (JR.lget(f, :endIndex) >= 0)) && (JR.lget(f, :beginIndex) < 10)) && (JR.lget(f, :endIndex) < 525)) do
                l_text = JR.substring(JR.get(this, :string), JR.lget(f, :endIndex), JR.string_length(JR.get(this, :string)))
                l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
                l_idOutData = DataOutputStream.jnew(l_idFile)
                JR.call(l_idOutData, :jm_writeBytes, [l_text])
                throw({:jreturn, true})
            end
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "deleteAtStart", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_deleteBetween(this, p_start, p_end, p_newText) when (is_binary(p_start) or is_nil(p_start)) and (is_binary(p_end) or is_nil(p_end)) and (is_binary(p_newText) or is_nil(p_newText)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :beginIndex, 0)
            JR.lset(f, :endIndex, 0)
            JR.lset(f, :beginIndex, JR.index_of(JR.get(this, :string), p_start))
            JR.lset(f, :endIndex, JR.index_of(JR.get(this, :string), p_end))
            if (((((JR.lget(f, :endIndex) > JR.lget(f, :beginIndex)) && (JR.lget(f, :beginIndex) >= 0)) && (JR.lget(f, :endIndex) >= 0)) && (JR.lget(f, :beginIndex) < 50)) && (JR.lget(f, :endIndex) < 425)) do
                l_newStart = JR.substring(JR.get(this, :string), 0, JR.lget(f, :beginIndex))
                l_text = JR.substring(JR.get(this, :string), JR.int32(JR.lget(f, :endIndex) + JR.string_length(p_end)), JR.string_length(JR.get(this, :string)))
                l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
                l_idOutData = DataOutputStream.jnew(l_idFile)
                JR.call(l_idOutData, :jm_writeBytes, [JR.str(l_newStart) <> JR.str(p_newText) <> JR.str(l_text)])
                throw({:jreturn, true})
            end
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "deleteAtStart", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


