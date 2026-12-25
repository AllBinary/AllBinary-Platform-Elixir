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

defmodule LineReader do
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
    JR.put(this, :index, 0)
    JR.put(this, :idFile, nil)
    JR.put(this, :idData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.put(this, :index, 0)
        
        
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
        try do
            l_bytes = JR.anew(100000, 0, "B")
            JR.rput(this, :fileName, p_fileName)
            JR.rput(this, :idFile, AbFileInputStream.jnew(p_fileName))
            JR.call(JR.get(this, :idFile), :jm_read, [l_bytes])
            JR.rput(this, :string, JR.new_string(l_bytes))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["File: " <> JR.str(p_fileName), this, "LineReader", JR.lget(f, :e)])
            (
                nil
            )
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_hasNext(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_nextIndex = JR.index_of(JR.get(this, :string), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))
            if (l_nextIndex == -1) do
                throw({:jreturn, false})
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "hasNext", JR.lget(f, :e)])
            (
                nil
            )
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_next(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_nextIndex = JR.index_of(JR.get(this, :string), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))
            if (l_nextIndex == -1) do
                throw({:jexception, JR.exception("Exception", "next() should have been called first")})
            end
            l_temp = JR.substring(JR.get(this, :string), JR.get(this, :index), l_nextIndex)
            JR.put(this, :index, JR.int32(l_nextIndex + 1))
            throw({:jreturn, l_temp})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "next", JR.lget(f, :e)])
            (
                nil
            )
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


