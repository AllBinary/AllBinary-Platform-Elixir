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

defmodule SmallInsert do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_atBeginning), do: String
  def jparam_type(:jm_atEnd), do: String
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


  def jm_atBeginning(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
            l_idOutData = DataOutputStream.jnew(l_idFile)
            JR.call(l_idOutData, :jm_writeBytes, [JR.str(p_text) <> JR.str(JR.get(this, :string))])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insertAtBeginning", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_after(this, p_text, p_after) when (is_binary(p_text) or is_nil(p_text)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :index, JR.index_of(JR.get(this, :string), p_after))
            if (JR.lget(f, :index) < 0) do
                IO.puts(JR.str("No such start: " <> JR.str(p_after) <> " in: " <> JR.str(JR.get(this, :string))))
                throw({:jreturn, false})
            end
            JR.lset(f, :index, JR.int32(JR.lget(f, :index) + JR.string_length(p_after)))
            l_start = JR.substring(JR.get(this, :string), 0, JR.lget(f, :index))
            l_end = JR.substring(JR.get(this, :string), JR.int32(JR.lget(f, :index) + 1), JR.string_length(JR.get(this, :string)))
            l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
            l_idOutData = DataOutputStream.jnew(l_idFile)
            JR.call(l_idOutData, :jm_writeBytes, [JR.str(l_start) <> JR.str(p_text) <> JR.str(l_end)])
            JR.call(l_idOutData, :jm_close, [])
            JR.call(l_idFile, :jm_close, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "after", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_atEnd(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_idFile = FileOutputStream.jnew(JR.get(this, :fileName))
            l_idOutData = DataOutputStream.jnew(l_idFile)
            JR.call(l_idOutData, :jm_writeBytes, [JR.str(JR.get(this, :string)) <> JR.str(p_text)])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insertAtEnd", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


