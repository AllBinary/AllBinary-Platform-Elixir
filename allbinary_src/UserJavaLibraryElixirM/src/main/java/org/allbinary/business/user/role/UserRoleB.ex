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
# package org.allbinary.business.user.role

defmodule UserRoleB do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: UserRole
  def jstatic_method?(:jm_getRole, 1), do: true
  def jstatic_method?(:jm_getAll, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_roleVector(), do: JR.static_get(__MODULE__, :roleVector, fn -> nil end)
  def jstatic_set_roleVector(value), do: JR.static_put(__MODULE__, :roleVector, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :roleVector, fn -> jstatic_set_roleVector(BasicArrayListD.jnew()) end)
    end)
    nil
  end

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


  def jnew(p_aBasicUserRole, p_aUserFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aBasicUserRole, p_aUserFactoryInterface)
    this
  end

  def jinit(this, p_aBasicUserRole, p_aUserFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        UserRole.jinit(this, p_aBasicUserRole, p_aUserFactoryInterface)
        UserRoleB.jinitfields(this)
        JR.call(UserRoleB.jstatic_roleVector(), :jm_add, [this])
    end)
  end


  def jm_getRole(p_role) when (is_binary(p_role) or is_nil(p_role)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        UserRoleFactory.jm_getInstance()
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [p_role]) do
            l_roleVector = UserRoleB.jm_getAll()
            l_size = JR.call(l_roleVector, :jm_size, [])
            (jloop_n68818 = fn jloop_n68818, l_index ->
              if (l_index < l_size) do
                l_userRole = JR.call(l_roleVector, :jm_get, [l_index])
                if (JR.call(p_role, :jm_compareTo, [JR.call(l_userRole, :jm_toString, [])]) == 0) do
                    throw({:jreturn, l_userRole})
                end
                jloop_n68818.(jloop_n68818, JR.int32(l_index + 1))
              end
            end
            jloop_n68818.(jloop_n68818, 0))
        end
        throw({:jexception, JR.exception("Exception", "Unable to get role - Unknown Role = " <> JR.str(p_role))})
    end)
  end

  def jm_getRole(a1), do: JR.scall(UserRole, :jm_getRole, [a1])


  def jm_getAll() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        UserRoleFactory.jm_getInstance()
        throw({:jreturn, UserRoleB.jstatic_roleVector()})
    end)
  end
end


