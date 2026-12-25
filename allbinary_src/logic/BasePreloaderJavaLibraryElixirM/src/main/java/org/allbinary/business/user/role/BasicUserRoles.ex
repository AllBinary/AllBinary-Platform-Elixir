# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.business.user.role

defmodule BasicUserRoles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRole), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicUserRoles.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :roleVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :roleVector, BasicArrayListD.jnew())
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
    BasicUserRoles.jstatic_instance()
  end


  def jm_getRole(this, p_role) when (is_binary(p_role) or is_nil(p_role)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_roleVector = JR.call(this, :jm_getAll, [])
        l_size = JR.call(l_roleVector, :jm_size, [])
        (jloop_n66732 = fn jloop_n66732, l_index ->
          if (l_index < l_size) do
            l_userRole = JR.call(l_roleVector, :jm_get, [l_index])
            if (JR.call(p_role, :jm_compareTo, [JR.call(l_userRole, :jm_toString, [])]) == 0) do
                throw({:jreturn, l_userRole})
            end
            jloop_n66732.(jloop_n66732, JR.int32(l_index + 1))
          end
        end
        jloop_n66732.(jloop_n66732, 0))
        throw({:jexception, JR.exception("Exception", "Unable to get role - Unknown Role")})
    end)
  end


  def jm_getAll(this) do
    _ = this
    JR.get(this, :roleVector)
  end
end


