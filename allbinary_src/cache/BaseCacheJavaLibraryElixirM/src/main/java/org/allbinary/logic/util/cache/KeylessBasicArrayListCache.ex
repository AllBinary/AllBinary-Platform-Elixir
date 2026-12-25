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
# package org.allbinary.logic.util.cache

defmodule KeylessBasicArrayListCache do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedBasicArrayListCache
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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
      IndexedBasicArrayListCache.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :index) >= JR.call(JR.get(this, :list), :jm_size, [])) do
                JR.call(this, :jm_addDefault, [])
            end
            l_list = JR.call(this, :jm_getAt, [JR.postinc(this, :index, 1, :auto)])
            throw({:jreturn, l_list})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(IndexedBasicArrayListCache, :jm_clear, [this])
        JR.lset(f, :basicArrayList, nil)
        (jloop_n68473 = fn jloop_n68473, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :basicArrayList, (JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index)))
            JR.call(JR.lget(f, :basicArrayList), :jm_clear, [])
            jloop_n68473.(jloop_n68473, JR.int32(l_index - 1))
          end
        end
        jloop_n68473.(jloop_n68473, JR.int32(JR.call(JR.get(this, :list), :jm_size, []) - 1)))
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["S: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :list), :jm_size, [])])
        l_S_LABEL = " s: "
        JR.lset(f, :basicArrayList, nil)
        (jloop_n68867 = fn jloop_n68867, l_index ->
          if (l_index >= 0) do
            JR.call(l_stringBuffer, :jm_append, [l_S_LABEL])
            JR.lset(f, :basicArrayList, (JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index)))
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.lget(f, :basicArrayList), :jm_size, [])])
            jloop_n68867.(jloop_n68867, JR.int32(l_index - 1))
          end
        end
        jloop_n68867.(jloop_n68867, JR.int32(JR.call(JR.get(this, :list), :jm_size, []) - 1)))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


