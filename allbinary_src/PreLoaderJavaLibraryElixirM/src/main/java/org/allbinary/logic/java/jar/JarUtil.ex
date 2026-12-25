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
# package org.allbinary.logic.java.jar

defmodule JarUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jarURL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jarURL) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarURL)
    this
  end

  def jinit(this, p_jarURL) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jarURL, p_jarURL)
    end)
  end


  def jm_show(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :cache, JR.anew(1024, 0, "B"))
        try do
            l_conn = JR.call(JR.get(this, :jarURL), :jm_openConnection, [])
            l_jis = JarInputStream.jnew(JR.call(l_conn, :jm_getInputStream, []))
            JR.jwhile(fn -> true end, fn ->
                l_entry = JR.call(l_jis, :jm_getNextJarEntry, [])
                if (l_entry != nil) do
                    if !JR.call(l_entry, :jm_isDirectory, []) do
                        JR.lset(f, :offset, 0)
                        JR.lset(f, :i, 0)
                        JR.jwhile(fn -> ((JR.lset(f, :i, JR.call(l_jis, :jm_read, [JR.lget(f, :cache), JR.lget(f, :offset), JR.int32(JR.alength(JR.lget(f, :cache)) - JR.lget(f, :offset))]))) != -1) end, fn ->
                            JR.lset(f, :offset, JR.int32(JR.lget(f, :offset) + JR.lget(f, :i)))
                            if (JR.lget(f, :offset) >= JR.alength(JR.lget(f, :cache))) do
                                l_newcache = JR.anew(JR.int32(JR.alength(JR.lget(f, :cache)) + 1024), 0, "B")
                                JR.arraycopy(JR.lget(f, :cache), 0, l_newcache, 0, JR.alength(JR.lget(f, :cache)))
                                JR.lset(f, :cache, l_newcache)
                            end
                        end)
                        l_tmp = JR.anew(JR.lget(f, :offset), 0, "B")
                        JR.arraycopy(JR.lget(f, :cache), 0, l_tmp, 0, JR.lget(f, :offset))
                        IO.puts(JR.str(JR.call(l_entry, :jm_getName, [])))
                    end
                else
                    throw(:jbreak)
                end
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :ex, jexception)
            IO.puts(:stderr, JR.str(JR.lget(f, :ex)))
            JR.call(JR.lget(f, :ex), :jm_printStackTrace, [])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        JR.call(JarUtil.jnew(URL.jnew("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")), :jm_show, [])
    end)
  end
end


