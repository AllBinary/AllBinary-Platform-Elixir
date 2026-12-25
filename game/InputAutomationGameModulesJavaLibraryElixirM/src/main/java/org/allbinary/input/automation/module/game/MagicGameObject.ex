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
# package org.allbinary.input.automation.module.game

defmodule MagicGameObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MeteredGameObject
  def jinterfaces(), do: [MagicGameObjectInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :MP_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :MP_LABEL, "MP:")
    nil
  end


  def jnew(p_bufferedImage, p_minX, p_maxX, p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bufferedImage, p_minX, p_maxX, p_y)
    this
  end

  def jinit(this, p_bufferedImage, p_minX, p_maxX, p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MeteredGameObject.jinit(this, p_bufferedImage, p_minX, p_maxX, p_y)
        MagicGameObject.jinitfields(this)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :MP_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.scall(MeteredGameObject, :jm_toString, [this])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


