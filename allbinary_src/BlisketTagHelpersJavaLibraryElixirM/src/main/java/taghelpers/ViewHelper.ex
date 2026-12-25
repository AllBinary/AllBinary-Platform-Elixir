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
# package taghelpers

defmodule ViewHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTransformDocumentInterface), do: TransformDocumentInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :componentInterface, nil)
    JR.put(this, :NO_TYPE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        JR.put(this, :NO_TYPE, 0)
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :componentInterface, JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), p_hashMap, p_pageContext]))
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    JR.get(this, :NO_TYPE)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(JR.get(this, :componentInterface), :jm_view, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed to View: ")
            if (JR.get(this, :componentInterface) != nil) do
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str(JR.class_name(JR.get(this, :componentInterface))))
            else
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str("Unknown"))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jexception, JR.exception("Exception", "Hmm: " <> JR.str(JR.call(JR.call(JR.get(this, :componentInterface), :jm_getTransformDocumentInterface, []), :jm_getDoc, [])))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed to View: ")
            if (JR.get(this, :componentInterface) != nil) do
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str(JR.class_name(JR.get(this, :componentInterface))))
            else
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str("Unknown"))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getViewObject(this) do
    _ = this
    JR.get(this, :componentInterface)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.call(JR.get(this, :componentInterface), :jm_getTransformInfoInterface, [])
  end


  def jm_getTransformDocumentInterface(this) do
    _ = this
    nil
  end


  def jm_setTransformDocumentInterface(this, p_viewDocumentInterface) do
    _ = this
    nil
  end
end


