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
# package org.allbinary.game.paint.help

defmodule UpdateMyFontProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :actionStringArray, nil)
    JR.put(this, :keymappingBeginWidthArray, nil)
    JR.put(this, :actionStringDeltaXArray, nil)
    JR.put(this, :inputDeltaXArray, nil)
    JR.put(this, :sepArray, nil)
    JR.put(this, :sepWidthArray, nil)
    JR.put(this, :charHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :actionStringArray, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []))
        JR.rput(this, :keymappingBeginWidthArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.rput(this, :actionStringDeltaXArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.rput(this, :inputDeltaXArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY))
        JR.rput(this, :sepArray, JR.get(StringUtil.jm_getInstance(), :ONE_EMPTY_STRING_ARRAY_OF_ARRAYS))
        JR.rput(this, :sepWidthArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY))
        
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
end


