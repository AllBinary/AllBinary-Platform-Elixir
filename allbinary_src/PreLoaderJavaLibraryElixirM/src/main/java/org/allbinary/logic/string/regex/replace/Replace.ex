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
# package org.allbinary.logic.string.regex.replace

defmodule Replace do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_all), do: String
  def jparam_type(:jm_line), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :j2seUtil, nil)
    JR.put(this, :REPLACERS_, nil)
    JR.put(this, :ALL, nil)
    JR.put(this, :FOUND_KEY, nil)
    JR.put(this, :hashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :j2seUtil, J2SEUtil.jm_getInstance())
        JR.rput(this, :REPLACERS_, "Replacers: ")
        JR.rput(this, :ALL, "all")
        JR.rput(this, :FOUND_KEY, "found key total: ")
        
    nil
  end


  def jnew(p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_key, p_value)
    this
  end

  def jnew(p_keys, p_values) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keys, p_values)
    this
  end

  def jinit(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(JR.get(this, :hashMap), :jm_put, [JR.afrom([p_key]), JR.afrom([p_value])])
    end)
  end

  def jinit(this, p_keys, p_values) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(JR.get(this, :hashMap), :jm_put, [p_keys, p_values])
    end)
  end
  def jctors_2(), do: [{:jctor_N70075, [String, String]}, {:jctor_N70284, [nil, nil]}]


  def jctor_N70075(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(JR.get(this, :hashMap), :jm_put, [JR.afrom([p_key]), JR.afrom([p_value])])
    end)
  end

  def jctor_N70284(this, p_keys, p_values) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(JR.get(this, :hashMap), :jm_put, [p_keys, p_values])
    end)
  end



  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, p_hashMap)
    end)
  end


  def jm_all(this, p_replace) when (is_binary(p_replace) or is_nil(p_replace)) do
    _ = this
    JR.call(this, :jm_upTo, [p_replace, J.Integer.jstatic_MIN_VALUE()])
  end


  def jm_upTo(this, p_replace, p_total) when (is_binary(p_replace) or is_nil(p_replace)) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :replace, p_replace)
        l_newStringBuffer = StringMaker.jnew()
        JR.lset(f, :totalNumberOfReplaces, 0)
        JR.lset(f, :keys, nil)
        JR.lset(f, :values, nil)
        l_keyArray = JR.call(JR.get(this, :j2seUtil), :jm_getHashMapAsArray, [JR.get(this, :hashMap)])
        l_size = JR.alength(l_keyArray)
        JR.lset(f, :index2, 0)
        JR.jfor(fn -> (JR.lget(f, :index2) < l_size) end, fn -> JR.lpostinc(f, :index2, 1, :int32) end, fn ->
            JR.lset(f, :keys, JR.aget(l_keyArray, JR.lget(f, :index2)))
            JR.lset(f, :values, JR.call(JR.get(this, :hashMap), :jm_get, [JR.lget(f, :keys)]))
            JR.lset(f, :foundTotal, 0)
            JR.lset(f, :index, 0)
            JR.lset(f, :nextKey, nil)
            JR.lset(f, :end, 0)
            JR.lset(f, :nextSecondKey, nil)
            JR.lset(f, :begin2, 0)
            JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(JR.lget(f, :replace))) end, fn ->
                l_begin = JR.index_of(JR.lget(f, :replace), JR.aget(JR.lget(f, :keys), 0))
                if (l_begin != -1) do
                    JR.lpostinc(f, :foundTotal, 1, :int64)
                    if (rem(JR.lget(f, :foundTotal), 100) == 0) do
                        IO.puts(JR.str(JR.str(JR.get(this, :FOUND_KEY)) <> JR.str(JR.lget(f, :foundTotal))))
                    end
                    JR.lset(f, :nextKey, JR.aget(JR.lget(f, :keys), 0))
                    JR.lset(f, :end, JR.int32(l_begin + JR.string_length(JR.lget(f, :nextKey))))
                    JR.call(l_newStringBuffer, :jm_delete, [0, JR.call(l_newStringBuffer, :jm_length, [])])
                    JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), 0, l_begin)])
                    JR.call(l_newStringBuffer, :jm_append, [JR.aget(JR.lget(f, :values), 0)])
                    JR.lset(f, :index, JR.call(l_newStringBuffer, :jm_length, []))
                    JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), JR.lget(f, :end), JR.string_length(JR.lget(f, :replace)))])
                    JR.lset(f, :replace, JR.call(l_newStringBuffer, :jm_toString, []))
                    if (JR.alength(JR.lget(f, :keys)) > 1) do
                        JR.lset(f, :nextSecondKey, JR.aget(JR.lget(f, :keys), 1))
                        JR.lset(f, :begin2, JR.index_of(JR.lget(f, :replace), JR.lget(f, :nextSecondKey)))
                        if (JR.lget(f, :begin2) != -1) do
                            l_end2 = JR.int32(JR.lget(f, :begin2) + JR.string_length(JR.lget(f, :nextSecondKey)))
                            JR.call(l_newStringBuffer, :jm_delete, [0, JR.call(l_newStringBuffer, :jm_length, [])])
                            JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), 0, JR.lget(f, :begin2))])
                            JR.call(l_newStringBuffer, :jm_append, [JR.aget(JR.lget(f, :values), 1)])
                            JR.lset(f, :index, JR.call(l_newStringBuffer, :jm_length, []))
                            JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), l_end2, JR.string_length(JR.lget(f, :replace)))])
                            JR.lset(f, :replace, JR.call(l_newStringBuffer, :jm_toString, []))
                        end
                    end
                    JR.lpostinc(f, :totalNumberOfReplaces, 1, :int32)
                    if ((p_total != J.Integer.jstatic_MIN_VALUE()) && (JR.lget(f, :totalNumberOfReplaces) >= p_total)) do
                        throw(:jbreak)
                    end
                else
                    throw(:jbreak)
                end
            end)
        end)
        if (JR.lget(f, :totalNumberOfReplaces) > 0) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :REPLACE)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Total Number Of Replaces: " <> JR.str(JR.lget(f, :totalNumberOfReplaces)), this, JR.get(this, :ALL)])
            end
        end
        throw({:jreturn, JR.lget(f, :replace)})
    end)
  end


  def jm_line(this, p_replace) when (is_binary(p_replace) or is_nil(p_replace)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :replace, p_replace)
        l_newStringBuffer = StringMaker.jnew()
        JR.lset(f, :totalNumberOfReplaces, 0)
        JR.lset(f, :key, nil)
        JR.lset(f, :value, nil)
        l_keyArray = JR.call(JR.get(this, :j2seUtil), :jm_getHashMapAsArray, [JR.get(this, :hashMap)])
        l_size = JR.alength(l_keyArray)
        JR.lset(f, :index2, 0)
        JR.jfor(fn -> (JR.lget(f, :index2) < l_size) end, fn -> JR.lpostinc(f, :index2, 1, :int32) end, fn ->
            JR.lset(f, :key, JR.aget(l_keyArray, JR.lget(f, :index2)))
            JR.lset(f, :value, JR.call(JR.get(this, :hashMap), :jm_get, [JR.lget(f, :key)]))
            JR.lset(f, :index, 0)
            JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(JR.lget(f, :replace))) end, fn ->
                JR.call(l_newStringBuffer, :jm_delete, [0, JR.call(l_newStringBuffer, :jm_length, [])])
                l_begin = JR.index_of(JR.lget(f, :replace), JR.lget(f, :key))
                if (l_begin != -1) do
                    IO.puts(JR.str(JR.get(this, :FOUND_KEY)))
                    l_end = JR.int32(JR.index_of(JR.lget(f, :replace), ?\n) + 1)
                    if (l_end >= 0) do
                        JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), 0, l_begin)])
                        JR.lset(f, :index, JR.call(l_newStringBuffer, :jm_length, []))
                        JR.call(l_newStringBuffer, :jm_append, [JR.substring(JR.lget(f, :replace), l_end, JR.string_length(JR.lget(f, :replace)))])
                        JR.lset(f, :replace, JR.call(l_newStringBuffer, :jm_toString, []))
                        JR.lpostinc(f, :totalNumberOfReplaces, 1, :int32)
                    end
                else
                    throw(:jbreak)
                end
            end)
        end)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :REPLACE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Total Number Of Replaces: " <> JR.str(JR.lget(f, :totalNumberOfReplaces)), this, JR.get(this, :ALL)])
        end
        throw({:jreturn, JR.lget(f, :replace)})
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_stringUtil = StringUtil.jm_getInstance()
            l_appUrlGlobals = AppUrlGlobals.jnew()
            JR.call(l_appUrlGlobals, :jm_setWebappPath, ["G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools"])
            URLGLOBALS.jm_init(l_appUrlGlobals)
            JR.lset(f, :testString, "\"super gun\" big tank \"goodgunriflegun")
            l_replace = Replace.jnew("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
            IO.puts(JR.str("Old String: " <> JR.str(JR.lget(f, :testString))))
            JR.lset(f, :testString, JR.call(l_replace, :jm_all, [JR.lget(f, :testString)]))
            IO.puts(JR.str("New String: " <> JR.str(JR.lget(f, :testString))))
            l_replaceCat = Replace.jnew("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", JR.get(l_stringUtil, :EMPTY_STRING))
            JR.lset(f, :testString, JR.call(l_replaceCat, :jm_all, [JR.lget(f, :testString)]))
            IO.puts(JR.str("New String: " <> JR.str(JR.lget(f, :testString))))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


