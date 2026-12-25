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
# package org.allbinary.logic.system.hardware.linux

defmodule PCComponentFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getComponentType), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PCComponentFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :componentFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :componentFactory, ComponentFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PCComponentFactory.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(this, p_component, p_componentData) when (is_binary(p_component) or is_nil(p_component)) and (is_binary(p_componentData) or is_nil(p_componentData)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_component != nil) do
                if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :ETHERNET), :jm_toString, [])]) == 0) do
                    throw({:jreturn, Ethernet.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :BRIDGE), :jm_toString, [])]) == 0) do
                    throw({:jreturn, Bridge.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :IDE), :jm_toString, [])]) == 0) do
                    throw({:jreturn, HardDriveController.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :MULTIMEDIA), :jm_toString, [])]) == 0) do
                    throw({:jreturn, Media.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :SCSI), :jm_toString, [])]) == 0) do
                    throw({:jreturn, HardDriveController.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :USB), :jm_toString, [])]) == 0) do
                    throw({:jreturn, Usb.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :VGA), :jm_toString, [])]) == 0) do
                    throw({:jreturn, Video.jnew(p_componentData)})
                else
                    if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :PCI), :jm_toString, [])]) == 0) do
                    throw({:jreturn, PCI.jnew(p_componentData)})
                end
                end
                end
                end
                end
                end
                end
                end
            end
            throw({:jreturn, Unknown.jnew(p_componentData)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jreturn, Unknown.jnew(JR.get(l_commonStrings, :EXCEPTION))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getComponentType(this, p_component) when (is_binary(p_component) or is_nil(p_component)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :ETHERNET), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :ETHERNET), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :BRIDGE), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :BRIDGE), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :IDE), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :IDE), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :MULTIMEDIA), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :MULTIMEDIA), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :SCSI), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :SCSI), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :USB), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :USB), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :VGA), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :VGA), :jm_toString, [])})
        else
            if (JR.call(p_component, :jm_compareTo, [JR.call(JR.get(JR.get(this, :componentFactory), :PCI), :jm_toString, [])]) == 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :PCI), :jm_toString, [])})
        end
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :UNKNOWN), :jm_toString, [])})
    end)
  end
end


