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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTracksPathPrinter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_printPath), do: BasicArrayList
  def jparam_type(:jm_printPaths), do: BasicArrayList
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


  def jm_printPath(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :anyType, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["pathList.add(cellPositionFactory.getInstance"]), :jm_append, [JR.call(JR.lget(f, :anyType), :jm_toString, [])]), :jm_append, [");"]), :jm_toString, []), this, "printPath")
        end)
    end)
  end


  def jm_printPaths(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            IO.puts(JR.str(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [" Path "]), :jm_appendint, [JR.lget(f, :index)]), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)]), :jm_toString, [])))
            JR.call(this, :jm_printPath, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)])])
        end)
    end)
  end
end


