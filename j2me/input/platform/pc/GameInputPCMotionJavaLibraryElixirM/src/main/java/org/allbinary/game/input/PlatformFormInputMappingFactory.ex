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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :inputToGameKeyMapping, InputToGameKeyMapping.jm_getNullInstance())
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
      JR.class_init(__MODULE__)
      _ = nil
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
                l_pcKeyFactory = PCKeyFactory.jm_getInstance()
                l_inputToGameKeyMapping = InputToGameKeyMapping.jnew()
                l_gameKeyFactory = GameKeyFactory.jm_getInstance()
                l_basicTouchInputFactory = BasicTouchInputFactory.jm_getInstance()
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_pcKeyFactory, :DPAD_UP)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_pcKeyFactory, :DPAD_DOWN)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_pcKeyFactory, :DPAD_LEFT)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_pcKeyFactory, :DPAD_RIGHT)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :KEY_NUM1), JR.get(l_pcKeyFactory, :ENTER)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :UP), JR.get(l_basicTouchInputFactory, :UP)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :LEFT), JR.get(l_basicTouchInputFactory, :LEFT)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :RIGHT), JR.get(l_basicTouchInputFactory, :RIGHT)])
                JR.call(l_inputToGameKeyMapping, :jm_add, [JR.get(l_gameKeyFactory, :DOWN), JR.get(l_basicTouchInputFactory, :DOWN)])
                JR.rput(this, :inputToGameKeyMapping, l_inputToGameKeyMapping)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.get(this, :inputToGameKeyMapping)})
    end)
  end
end


