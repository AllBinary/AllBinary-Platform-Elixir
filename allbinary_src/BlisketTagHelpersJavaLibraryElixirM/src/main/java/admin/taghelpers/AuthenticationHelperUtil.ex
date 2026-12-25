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
# package admin.taghelpers

defmodule AuthenticationHelperUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AuthenticationHelperUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
    AuthenticationHelperUtil.jstatic_instance()
  end


  def jm_isAuthorized(this, p_authenticationHelper, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_filePath), this, "isAuthorized()"])
        end
        l_endIndex = JR.call(HttpRequestUtil.jm_getInstance(), :jm_getLastSeparatorIndex, [p_filePath])
        l_fullPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.substring(p_filePath, 0, l_endIndex)), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_downloadFilePermissions = HttpFilePermissions.jnew(l_fullPath)
        l_userRoles = JR.call(l_downloadFilePermissions, :jm_getUserRoles, [])
        l_userRole = JR.call(p_authenticationHelper, :jm_getRole, [])
        l_basicUserRole = JR.call(l_userRole, :jm_getBasicUserRole, [])
        if JR.call(l_userRoles, :jm_contains, [l_basicUserRole]) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Authorized", this, "isAuthorized()"])
            end
            throw({:jreturn, true})
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Not Authorized: " <> JR.str(JR.call(l_basicUserRole, :jm_toString, [])), this, "isAuthorized()"])
            end
            throw({:jreturn, false})
        end
    end)
  end
end


