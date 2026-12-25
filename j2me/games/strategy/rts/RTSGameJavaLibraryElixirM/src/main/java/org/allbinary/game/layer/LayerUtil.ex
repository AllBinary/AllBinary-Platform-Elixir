# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

defmodule LayerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_toString, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_HASHTABLE(), do: "Hashtable: "
  def jstatic_set_HASHTABLE(value), do: JR.static_put(__MODULE__, :HASHTABLE, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_toString(p_hashtable, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [LayerUtil.jstatic_HASHTABLE()])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_hashtable])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :X_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_x])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Y_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_y])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Z_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_z])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


