# Generated Code Do Not Modify
# package org.allbinary.android.ToastUtil

#A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
defmodule MakeToast do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :context, nil)
    JR.put(this, :string, nil)
    JR.put(this, :time, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_context, p_string, p_time) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_context, p_string, p_time)
    this
  end

  def jinit(this, p_context, p_string, p_time) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :context, p_context)
        JR.rput(this, :string, p_string)
        JR.put(this, :time, p_time)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            JR.call(Toast.jm_makeText(JR.get(this, :context), JR.get(this, :string), JR.get(this, :time)), :jm_show, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


