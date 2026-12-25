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
# package org.allbinary.game.input.mapping

#GameInputNoPersistanceLibrary
defmodule PersistentInputMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDefault), do: AbeClientInformationInterface
  def jparam_type(:jm_update), do: AbeClientInformationInterface
  def jparam_type(:jm_save), do: AbeClientInformationInterface
  def jparam_type(:jm_init), do: AbeClientInformationInterface
  def jparam_type(:jm_setInputMappingEventListenerInterface), do: InputMappingEventListenerInterface
  def jparam_type(:jm_isDelete), do: JavaInput
  def jparam_type(:jm_isSystemInput), do: JavaInput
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
    JR.put(this, :commonStrings, nil)
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :inputMapping, nil)
    JR.put(this, :inputMappingEventListenerInterface, nil)
    JR.put(this, :inputPersistance, nil)
    JR.put(this, :inputMappingEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        JR.rput(this, :inputMapping, InputToGameKeyMapping.jnew())
        JR.rput(this, :inputMappingEventListenerInterface, NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER())
        
        JR.rput(this, :inputMappingEvent, InputMappingEvent.jnew(this))
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (PersistentInputMapping.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            PersistentInputMapping.jstatic_set_instance(PersistentInputMapping.jnew(JR.get(GamePersistanceStrings.jm_getInstance(), :SAVED_INPUT_CONFIGURATION_RECORD_ID)))
        end
        throw({:jreturn, PersistentInputMapping.jstatic_instance()})
    end)
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :inputPersistance, InputPersistance.jnew(p_name))
    end)
  end


  def jm_getTotalMapped(this) do
    _ = this
    JR.call(JR.call(JR.call(this, :jm_getInputMapping, []), :jm_getHashtable, []), :jm_size, [])
  end


  def jm_isDefaultNew(this) do
    _ = this
    false
  end


  def jm_getDefault(this) do
    _ = this
    InputToGameKeyMapping.jm_getNullInstance()
  end


  def jm_setDefault(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getInputMapping, []), :jm_removeAll, [])
        JR.call(JR.call(this, :jm_getInputMapping, []), :jm_addMapping, [JR.call(this, :jm_getDefault, [])])
        JR.call(this, :jm_save, [p_abeClientInformation])
    end)
  end


  def jm_update(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputPersistance), :jm_deleteAll, [p_abeClientInformation])
        JR.call(this, :jm_save, [p_abeClientInformation])
    end)
  end


  def jm_save(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputPersistance), :jm_save, [p_abeClientInformation, JR.call(JR.call(this, :jm_getInputMapping, []), :jm_getHashtable, [])])
        JR.call(JR.get(this, :inputMappingEvent), :jm_setInputToGameKeyMapping, [JR.call(this, :jm_getInputMapping, [])])
        if (__MODULE__.jm_getInputMappingEventListenerInterface(this) != nil) do
            JR.call(__MODULE__.jm_getInputMappingEventListenerInterface(this), :jm_onInputMappingEvent, [JR.get(this, :inputMappingEvent)])
        end
    end)
  end


  def jm_init(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        try do
            JR.call(JR.get(this, :inputPersistance), :jm_loadAll, [p_abeClientInformation])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e))
            JR.call(JR.get(this, :inputPersistance), :jm_deleteRecoreStore, [p_abeClientInformation])
            JR.call(this, :jm_setDefault, [p_abeClientInformation])
            JR.call(JR.get(this, :inputPersistance), :jm_loadAll, [p_abeClientInformation])
                    true -> throw({:jexception, jexception})
                end
        end
        l_list = JR.call(JR.get(this, :inputPersistance), :jm_getList, [])
        JR.lset(f, :totalMappedTo, 0)
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :hashtable, nil)
        JR.lset(f, :enumeration, nil)
        JR.lset(f, :mappedToInput, nil)
        JR.lset(f, :gameActionInput, nil)
        (jloop_n72143 = fn jloop_n72143, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :hashtable, JR.aget(JR.get(l_list, :objectArray), l_index))
            JR.lset(f, :enumeration, JR.call(JR.lget(f, :hashtable), :jm_keys, []))
            JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [JR.lget(f, :enumeration)]) end, fn ->
                JR.lset(f, :mappedToInput, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [JR.lget(f, :enumeration)]))
                JR.lset(f, :gameActionInput, JR.call(JR.lget(f, :hashtable), :jm_get, [JR.lget(f, :mappedToInput)]))
                JR.lpostinc(f, :totalMappedTo, 1, :int32)
                JR.call(JR.call(this, :jm_getInputMapping, []), :jm_add, [JR.lget(f, :gameActionInput), JR.lget(f, :mappedToInput)])
            end)
            jloop_n72143.(jloop_n72143, JR.int32(l_index + 1))
          end
        end
        jloop_n72143.(jloop_n72143, 0))
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["End - Total Loaded Keys Mapped: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getTotalMapped, [])])
        JR.call(l_stringBuffer, :jm_append, [" to: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :totalMappedTo)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT)])
    end)
  end


  def jm_setInputMappingEventListenerInterface(this, p_inputMappingEventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputMappingEventListenerInterface, p_inputMappingEventListenerInterface)
    end)
  end


  def jm_getInputMappingEventListenerInterface(this) do
    _ = this
    JR.get(this, :inputMappingEventListenerInterface)
  end


  def jm_getInputMapping(this) do
    _ = this
    JR.get(this, :inputMapping)
  end


  def jm_isDelete(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_isSystemInput(this, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end
end


