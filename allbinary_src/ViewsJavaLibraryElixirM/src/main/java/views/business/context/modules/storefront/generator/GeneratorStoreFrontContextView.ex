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
# package views.business.context.modules.storefront.generator

defmodule GeneratorStoreFrontContextView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_view), do: String
  def jparam_type(_), do: nil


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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        GeneratorStoreFrontContextView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_view(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_result = JR.call(TransformsGeneratorUtil.jm_getInstance(), :jm_generateComponentsFromObjectConfig, [JR.get(this, :abeClientInformation), JR.call(this, :jm_getTransformInfoInterface, []), p_group])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPEXTRAOUTPUT)]) do
            throw({:jreturn, l_result})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end

  def jm_view(this, a1), do: JR.scall(HttpStoreComponentView, :jm_view, [this, a1])


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_view, [JR.get(TransformInfosData.jm_getInstance(), :ALL)])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


