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

  def jrc(), do: 1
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
      _ = nil
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n67066 = fn jloop_n67066, l_index ->
          if (l_index < l_size) do
            l_anyType = JR.call(p_list, :jm_get, [l_index])
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["pathList.add(cellPositionFactory.getInstance"]), :jm_append, [JR.call(l_anyType, :jm_toString, [])]), :jm_append, [");"]), :jm_toString, []), this, "printPath")
            jloop_n67066.(jloop_n67066, JR.int32(l_index + 1))
          end
        end
        jloop_n67066.(jloop_n67066, 0))
    end)
  end


  def jm_printPaths(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n67396 = fn jloop_n67396, l_index ->
          if (l_index < l_size) do
            IO.puts(JR.str(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [" Path "]), :jm_appendint, [l_index]), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)]), :jm_toString, [])))
            __MODULE__.jm_printPath(this, JR.call(p_list, :jm_get, [l_index]))
            jloop_n67396.(jloop_n67396, JR.int32(l_index + 1))
          end
        end
        jloop_n67396.(jloop_n67396, 0))
    end)
  end
end


