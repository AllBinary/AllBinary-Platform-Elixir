# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

defmodule TouchButtonResource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :RESOURCE, nil)
    JR.put(this, :HINT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_resource, p_hint) when (is_binary(p_resource) or is_nil(p_resource)) and (is_binary(p_hint) or is_nil(p_hint)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resource, p_hint)
    this
  end

  def jinit(this, p_resource, p_hint) when (is_binary(p_resource) or is_nil(p_resource)) and (is_binary(p_hint) or is_nil(p_hint)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :RESOURCE, p_resource)
        JR.rput(this, :HINT, p_hint)
    end)
  end
end


