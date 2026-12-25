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
# package org.allbinary.input.motion.button

defmodule CommonButtons do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonButtons.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :STANDARD_BUTTON_SIZE, 0)
    JR.put(this, :NORMAL_BUTTON, nil)
    JR.put(this, :LARGE_BUTTON, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CommonButtons.jstatic_instance()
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
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.lset(f, :commonButtonSize, 128)
        JR.jwhile(fn -> (JR.lget(f, :commonButtonSize) > 64) end, fn ->
            l_totalColumns = JR.idiv(JR.call(l_displayInfo, :jm_getLastWidth, []), JR.lget(f, :commonButtonSize))
            l_totalRows = JR.idiv(JR.call(l_displayInfo, :jm_getLastHeight, []), JR.lget(f, :commonButtonSize))
            JR.lset(f, :max, l_totalColumns)
            if (l_totalRows > JR.lget(f, :max)) do
                JR.lset(f, :max, l_totalRows)
            end
            if (JR.lget(f, :max) > 9) do
                throw(:jbreak)
            end
            JR.lset(f, :commonButtonSize, Bitwise.bsr(JR.lget(f, :commonButtonSize), 1))
        end)
        JR.put(this, :STANDARD_BUTTON_SIZE, JR.lget(f, :commonButtonSize))
        JR.rput(this, :NORMAL_BUTTON, GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.get(this, :STANDARD_BUTTON_SIZE), JR.get(this, :STANDARD_BUTTON_SIZE)))
        JR.rput(this, :LARGE_BUTTON, GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.int32(Bitwise.bsl(JR.get(this, :STANDARD_BUTTON_SIZE), 1)), JR.int32(Bitwise.bsl(JR.get(this, :STANDARD_BUTTON_SIZE), 1))))
    end)
  end
end


