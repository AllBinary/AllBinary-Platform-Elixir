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
      JR.lset(f, :jarg0, p_jarg0)
      JR.lset(f, :jarg1, p_jarg1)
      JR.lset(f, :jarg2, p_jarg2)
      JR.lset(f, :jarg3, p_jarg3)
      JR.lset(f, :jarg4, p_jarg4)
      JR.lset(f, :jarg5, p_jarg5)
      JR.lset(f, :jarg6, p_jarg6)
      JR.lset(f, :jarg7, p_jarg7)
        NullShaderComposite.jinit(this, JR.lget(f, :jarg0), JR.lget(f, :jarg1), JR.lget(f, :jarg2), JR.lget(f, :jarg3), JR.lget(f, :jarg4), JR.lget(f, :jarg5), JR.lget(f, :jarg6), JR.lget(f, :jarg7))
        NullShaderComposite_Anon_instance_1.jinitfields(this)
    end)
  end


  def jm_init(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        nil
    end)
  end
end


