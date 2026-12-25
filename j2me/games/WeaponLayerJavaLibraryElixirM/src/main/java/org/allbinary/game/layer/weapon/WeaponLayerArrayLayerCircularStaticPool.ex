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
# package org.allbinary.game.layer.weapon

defmodule WeaponLayerArrayLayerCircularStaticPool do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(WeaponLayerArrayLayerCircularStaticPool.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :MAX, 0)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :WEAPONLAYER_ARRAY, nil)
    JR.put(this, :TWO_WEAPONLAYER_ARRAY, nil)
    JR.put(this, :THREE_WEAPONLAYER_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MAX, 5)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.get(this, :MAX)))
        JR.rput(this, :WEAPONLAYER_ARRAY, JR.anew(JR.int32(JR.get(this, :MAX) * 2), nil))
        JR.rput(this, :TWO_WEAPONLAYER_ARRAY, JR.anew(JR.get(this, :MAX), nil))
        JR.rput(this, :THREE_WEAPONLAYER_ARRAY, JR.anew(JR.get(this, :MAX), nil))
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
    JR.class_init(__MODULE__)
    WeaponLayerArrayLayerCircularStaticPool.jstatic_instance()
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n72242 = fn jloop_n72242, l_index ->
          if (l_index < JR.get(this, :MAX)) do
            JR.aset(JR.get(this, :WEAPONLAYER_ARRAY), l_index, JR.anew(1, nil))
            JR.aset(JR.get(this, :TWO_WEAPONLAYER_ARRAY), l_index, JR.anew(2, nil))
            JR.aset(JR.get(this, :THREE_WEAPONLAYER_ARRAY), l_index, JR.anew(3, nil))
            jloop_n72242.(jloop_n72242, JR.int32(l_index + 1))
          end
        end
        jloop_n72242.(jloop_n72242, 0))
        JR.rput(this, :WEAPONLAYER_ARRAY, JR.get(this, :WEAPONLAYER_ARRAY))
        JR.rput(this, :TWO_WEAPONLAYER_ARRAY, JR.get(this, :TWO_WEAPONLAYER_ARRAY))
        JR.rput(this, :THREE_WEAPONLAYER_ARRAY, JR.get(this, :THREE_WEAPONLAYER_ARRAY))
    end)
  end


  def jm_getWeaponLayerArrays(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_size == 1) do
            throw({:jreturn, JR.get(this, :WEAPONLAYER_ARRAY)})
        else
            if (p_size == 2) do
            throw({:jreturn, JR.get(this, :TWO_WEAPONLAYER_ARRAY)})
        else
            if (p_size == 3) do
            throw({:jreturn, JR.get(this, :THREE_WEAPONLAYER_ARRAY)})
        end
        end
        end
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getInstanceArray(this, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_weaponLayerArray = JR.aget(__MODULE__.jm_getWeaponLayerArrays(this, p_size), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
        throw({:jreturn, l_weaponLayerArray})
    end)
  end
end


