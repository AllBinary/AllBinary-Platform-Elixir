# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.opengles.shader.NullShaderComposite

defmodule NullShaderComposite_Anon_instance_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NullShaderComposite
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: GL10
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


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7) when (is_binary(p_jarg0) or is_nil(p_jarg0)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7) when (is_binary(p_jarg0) or is_nil(p_jarg0)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        NullShaderComposite.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7)
        NullShaderComposite_Anon_instance_1.jinitfields(this)
    end)
  end


  def jm_init(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


