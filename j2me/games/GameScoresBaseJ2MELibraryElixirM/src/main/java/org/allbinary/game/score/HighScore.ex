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

defmodule HighScore do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    JR.put(this, :name, nil)
    JR.put(this, :gameInfo, nil)
    JR.put(this, :score, 0)
    JR.put(this, :scoreString, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_id, p_name, p_gameInfo, p_score) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_score) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name, p_gameInfo, p_score)
    this
  end

  def jinit(this, p_id, p_name, p_gameInfo, p_score) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_score) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :id, p_id)
        JR.rput(this, :name, p_name)
        JR.rput(this, :gameInfo, p_gameInfo)
        JR.put(this, :score, p_score)
        JR.rput(this, :scoreString, JR.str(JR.get(this, :score)))
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getScore(this) do
    _ = this
    JR.get(this, :score)
  end


  def jm_getAsBytes(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
        l_outputStream = DataOutputStream.jnew(l_byteArrayOutputStream)
        JR.call(l_outputStream, :jm_writeUTF, [JR.call(this, :jm_getName, [])])
        JR.call(l_outputStream, :jm_writeLong, [JR.call(this, :jm_getScore, [])])
        throw({:jreturn, JR.call(l_byteArrayOutputStream, :jm_toByteArray, [])})
    end)
  end


  def jm_getGameInfo(this) do
    _ = this
    JR.get(this, :gameInfo)
  end


  def jm_getScoreString(this) do
    _ = this
    JR.get(this, :scoreString)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :name)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendlong, [JR.get(this, :score)]), :jm_append, [JR.get(l_commonSeps, :FORWARD_SLASH)]), :jm_append, [JR.get(this, :scoreString)]), :jm_toString, [])})
    end)
  end
end


