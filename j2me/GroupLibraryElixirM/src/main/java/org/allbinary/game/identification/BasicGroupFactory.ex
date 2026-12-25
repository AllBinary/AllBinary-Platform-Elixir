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
# package org.allbinary.game.identification

defmodule BasicGroupFactory do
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
    JR.put(this, :NAME, nil)
    JR.put(this, :NO_SUCH_GROUP, nil)
    JR.put(this, :GOOD, nil)
    JR.put(this, :ENEMY, nil)
    JR.put(this, :ENEMY_ON_LEVEL, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :GOOD_ARRAY, nil)
    JR.put(this, :ENEMY_ARRAY, nil)
    JR.put(this, :ENEMY_ON_LEVEL_ARRAY, nil)
    JR.put(this, :NONE_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "GROUP_NAME")
        JR.rput(this, :NO_SUCH_GROUP, "No Such Group: ")
        JR.rput(this, :GOOD, GameGroup.jnew("Good Guys", JR.int16(0)))
        JR.rput(this, :ENEMY, GameGroup.jnew("Bad Guys", JR.int16(1)))
        JR.rput(this, :ENEMY_ON_LEVEL, GameGroup.jnew("Bad Guys on Level", JR.int16(2)))
        JR.rput(this, :NONE, GameGroup.jnew("Not On A Team", JR.int16(3)))
        JR.rput(this, :GOOD_ARRAY, JR.afrom([JR.get(this, :GOOD)]))
        JR.rput(this, :ENEMY_ARRAY, JR.afrom([JR.get(this, :ENEMY)]))
        JR.rput(this, :ENEMY_ON_LEVEL_ARRAY, JR.afrom([JR.get(this, :ENEMY), JR.get(this, :ENEMY_ON_LEVEL)]))
        JR.rput(this, :NONE_ARRAY, JR.afrom([JR.get(this, :NONE)]))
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
        if (BasicGroupFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            BasicGroupFactory.jstatic_set_instance(BasicGroupFactory.jnew())
        end
        throw({:jreturn, BasicGroupFactory.jstatic_instance()})
    end)
  end
end


