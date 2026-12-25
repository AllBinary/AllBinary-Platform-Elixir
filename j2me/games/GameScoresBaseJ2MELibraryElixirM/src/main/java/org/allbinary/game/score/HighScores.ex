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
# package org.allbinary.game.score

defmodule HighScores do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HighScoresInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setList), do: BasicArrayList
  def jparam_type(:jm_addHighScore), do: HighScore
  def jparam_type(:jm_isBestScore), do: HighScore
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :orderedHighScoresList, nil)
    JR.put(this, :name, nil)
    JR.put(this, :heading, nil)
    JR.put(this, :columnOneHeading, nil)
    JR.put(this, :columnTwoHeading, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :orderedHighScoresList, BasicArrayListD.jnew())
        
        
        JR.rput(this, :columnOneHeading, "Name")
        
    nil
  end


  def jnew(p_name, p_heading, p_columnTwoHeading) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_heading, p_columnTwoHeading)
    this
  end

  def jinit(this, p_name, p_heading, p_columnTwoHeading) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :heading, p_heading)
        JR.rput(this, :columnTwoHeading, p_columnTwoHeading)
    end)
  end


  def jm_setList(this, p_orderedHighScoresList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :orderedHighScoresList, p_orderedHighScoresList)
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :orderedHighScoresList)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getTotal(this) do
    _ = this
    JR.call(JR.call(this, :jm_getList, []), :jm_size, [])
  end


  def jm_addHighScore(this, p_newHighScore) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :orderedHighScoresList), :jm_add, [p_newHighScore])
    end)
  end


  def jm_getHeading(this) do
    _ = this
    JR.get(this, :heading)
  end


  def jm_getColumnOneHeading(this) do
    _ = this
    JR.get(this, :columnOneHeading)
  end


  def jm_getColumnTwoHeading(this) do
    _ = this
    JR.get(this, :columnTwoHeading)
  end


  def jm_isBestScore(this, p_newHighScore) do
    _ = this
    false
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["HighScores: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :heading)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :orderedHighScoresList), :jm_size, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


