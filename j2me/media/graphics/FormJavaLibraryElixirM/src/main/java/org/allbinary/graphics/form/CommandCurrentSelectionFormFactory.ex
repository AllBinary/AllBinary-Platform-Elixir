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
# package org.allbinary.graphics.form

defmodule CommandCurrentSelectionFormFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 8), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_getInstance(p_title, p_items, p_rectangle, p_formType, p_border, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_boolean(p_moveForSmallScreen) do
    JR.method(fn ->
      _ = nil
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(TouchFeatureFactory.jm_getInstance(), :TOUCH_ENABLED)]) do
            l_scrollSelectionForm = CommandCurrentSelectionForm.jnew(p_title, p_items, p_border, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor)
            JR.call(l_scrollSelectionForm, :jm_init, [p_rectangle, p_formType])
            throw({:jreturn, l_scrollSelectionForm})
        else
            throw({:jreturn, ScrollSelectionFormNoneFactory.jm_getInstance()})
        end
    end)
  end
end


