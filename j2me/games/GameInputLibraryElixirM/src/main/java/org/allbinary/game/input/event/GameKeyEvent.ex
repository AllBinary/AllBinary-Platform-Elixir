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
# package org.allbinary.game.input.event

defmodule GameKeyEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(:jm_createEvent, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: JObject
  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GameKeyEvent.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), -1, -1, -1, -1, false)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :sourceId, 0)
    JR.put(this, :repeated, false)
    JR.put(this, :key, 0)
    JR.put(this, :gameActionKey, 0)
    JR.put(this, :originalKey, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jm_createEvent(p_anyType, p_sourceId, p_key) when is_integer(p_sourceId) and is_integer(p_key) do
    JR.class_init(__MODULE__)
    GameKeyEvent.jnew(p_anyType, p_sourceId, 0, 0, p_key, false)
  end

  def jm_createEvent(a1, a2, a3), do: JR.scall(AllBinaryEventObject, :jm_createEvent, [a1, a2, a3])


  def jnew(p_anyType, p_sourceId, p_originalKey, p_gameActionKey, p_key, p_repeated) when is_integer(p_sourceId) and is_integer(p_originalKey) and is_integer(p_gameActionKey) and is_integer(p_key) and is_boolean(p_repeated) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_sourceId, p_originalKey, p_gameActionKey, p_key, p_repeated)
    this
  end

  def jinit(this, p_anyType, p_sourceId, p_originalKey, p_gameActionKey, p_key, p_repeated) when is_integer(p_sourceId) and is_integer(p_originalKey) and is_integer(p_gameActionKey) and is_integer(p_key) and is_boolean(p_repeated) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        GameKeyEvent.jinitfields(this)
        JR.put(this, :sourceId, p_sourceId)
        JR.call(this, :jm_setOriginalKey, [p_originalKey])
        JR.put(this, :key, p_key)
        JR.call(this, :jm_setGameActionKey, [p_gameActionKey])
        __MODULE__.jm_setRepeatEvents(this, p_repeated)
    end)
  end


  def jm_init(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setSource, [p_anyType])
    end)
  end


  def jm_setRepeatEvents(this, p_repeated) when is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :repeated, p_repeated)
    end)
  end

  def jm_setRepeatEvents(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setRepeatEvents, [this, a1])


  def jm_hasRepeatEvents(this) do
    _ = this
    JR.get(this, :repeated)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :key)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["\nKey: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getKey, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getOriginalKey(this) do
    _ = this
    JR.get(this, :originalKey)
  end


  def jm_setOriginalKey(this, p_originalKey) when is_integer(p_originalKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :originalKey, p_originalKey)
    end)
  end

  def jm_setOriginalKey(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setOriginalKey, [this, a1])


  def jm_getGameActionKey(this) do
    _ = this
    JR.get(this, :gameActionKey)
  end


  def jm_setGameActionKey(this, p_gameActionKey) when is_integer(p_gameActionKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :gameActionKey, p_gameActionKey)
    end)
  end

  def jm_setGameActionKey(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setGameActionKey, [this, a1])


  def jm_getSourceId(this) do
    _ = this
    JR.get(this, :sourceId)
  end
end


