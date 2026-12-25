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
# package tags.generic.user

defmodule UserTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StoreValidationTransformTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRole), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :role, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      StoreValidationTransformTag.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setRole(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :role, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [UserRoleData.jstatic_NAME(), JR.get(this, :role)])
    end)
  end

  def jm_setRole(this, a1), do: JR.scall(StoreValidationTransformTag, :jm_setRole, [this, a1])


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(this, :jm_getCommand, []) != nil) do
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.str(GLOBALS2.jstatic_EDIT()) <> JR.str(GLOBALS2.jstatic_EDIT())]) == 0) do
                    JR.call(this, :jm_setName, ["Edit Session Validation User View - i.e. User Profile Edit"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.EditValidationView"])
                end
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_NEW()]) == 0) do
                    JR.call(this, :jm_setName, ["New User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.NewUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :INSERT)]) == 0) do
                    JR.call(this, :jm_setName, ["Add Validation User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.AddValidationUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEW()]) == 0) do
                    JR.call(this, :jm_setName, ["Validation User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.ViewValidationUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_EDIT()]) == 0) do
                    JR.call(this, :jm_setName, ["Validation User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.EditValidationUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :UPDATE)]) == 0) do
                    JR.call(this, :jm_setName, ["Update Validation User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.UpdateValidationUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DELETE)]) == 0) do
                    JR.call(this, :jm_setName, ["Delete Validation User View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.user.DeleteValidationUserView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_BACKUP()]) == 0) do
                    throw({:jexception, JR.exception("Exception", "View not implemented")})
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_RESTORE()]) == 0) do
                    throw({:jexception, JR.exception("Exception", "View not implemented")})
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DROP)]) == 0) do
                    throw({:jexception, JR.exception("Exception", "View not implemented")})
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :CREATE)]) == 0) do
                    throw({:jexception, JR.exception("Exception", "View not implemented")})
                else
                    throw({:jexception, JR.exception("Exception", "No Such View Command: " <> JR.str(JR.call(this, :jm_getCommand, [])))})
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end
                throw({:jreturn, JR.scall(StoreValidationTransformTag, :jm_doStartTag, [this])})
            end
            throw({:jexception, JR.exception("Exception", "Command Null")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


