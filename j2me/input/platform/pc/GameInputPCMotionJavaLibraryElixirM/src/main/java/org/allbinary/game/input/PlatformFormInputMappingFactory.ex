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
# package org.allbinary.game.input

defmodule PlatformFormInputMappingFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT) end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :inputToGameKeyMapping, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :inputToGameKeyMapping, InputToGameKeyMapping.jm_getNullInstance())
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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if (PlatformFormInputMappingFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            PlatformFormInputMappingFactory.jstatic_set_instance(PlatformFormInputMappingFactory.jnew())
        end
        throw({:jreturn, PlatformFormInputMappingFactory.jstatic_instance()})
    end)
  end


  def jm_getOrCreate(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :inputToGameKeyMapping) == InputToGameKeyMapping.jm_getNullInstance()) do
                JR.lset(f, :pcKeyFactory, PCKeyFactory.jm_getInstance())
                JR.lset(f, :inputToGameKeyMapping, InputToGameKeyMapping.jnew())
                JR.lset(f, :gameKeyFactory, GameKeyFactory.jm_getInstance())
                JR.lset(f, :basicTouchInputFactory, BasicTouchInputFactory.jm_getInstance())
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :UP), JR.get(JR.lget(f, :pcKeyFactory), :DPAD_UP)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :DOWN), JR.get(JR.lget(f, :pcKeyFactory), :DPAD_DOWN)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :LEFT), JR.get(JR.lget(f, :pcKeyFactory), :DPAD_LEFT)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :RIGHT), JR.get(JR.lget(f, :pcKeyFactory), :DPAD_RIGHT)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :KEY_NUM1), JR.get(JR.lget(f, :pcKeyFactory), :ENTER)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :UP), JR.get(JR.lget(f, :basicTouchInputFactory), :UP)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :LEFT), JR.get(JR.lget(f, :basicTouchInputFactory), :LEFT)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :RIGHT), JR.get(JR.lget(f, :basicTouchInputFactory), :RIGHT)])
                JR.call(JR.lget(f, :inputToGameKeyMapping), :jm_add, [JR.get(JR.lget(f, :gameKeyFactory), :DOWN), JR.get(JR.lget(f, :basicTouchInputFactory), :DOWN)])
                JR.put(this, :inputToGameKeyMapping, JR.lget(f, :inputToGameKeyMapping))
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
        end
        throw({:jreturn, JR.get(this, :inputToGameKeyMapping)})
    end)
  end
end


