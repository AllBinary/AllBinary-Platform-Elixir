# Generated Code Do Not Modify
# package org.allbinary.time

defmodule StupidTimer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visitBool), do: Visitor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :threadObjectUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :threadObjectUtil, ThreadObjectUtil.jm_getInstance())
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


  def jm_visitBool(this, p_visitorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_result = JR.call(p_visitorInterface, :jm_visit, [JR.get(JR.get(this, :nullUtil), :NULL_OBJECT)])
        l_result2 = JR.call(l_result, :jm_booleanValue, [])
        throw({:jreturn, l_result2})
    end)
  end


  def jm_visit(this, p_visitorInterface, p_timeDelayHelper) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :tookTooLong, false)
        l_WAITING_FOR = "Waiting for: "
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_WAITING_FOR]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_visitorInterface])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :VISIT))
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> __MODULE__.jm_visitBool(this, p_visitorInterface) end, fn ->
            if (rem(JR.lget(f, :index), 10) == 0) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_WAITING_FOR]), :jm_appendint, [JR.lget(f, :index)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :VISIT))
            end
            JR.lpostinc(f, :index, 1, :int32)
            JR.synchronized(this, fn ->
                JR.call(JR.get(this, :threadObjectUtil), :jm_waitObjectFor, [this, 1800])
            end)
            if JR.call(p_timeDelayHelper, :jm_isTimeTNT, []) do
                JR.lset(f, :tookTooLong, true)
                throw(:jbreak)
            end
        end)
        if JR.lget(f, :tookTooLong) do
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :VISIT), JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Took Too Long: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_visitorInterface])]), :jm_toString, []))])
        else
            PreLogUtil.jm_put(JR.call(p_timeDelayHelper, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :VISIT))
        end
    end)
  end


  def jm_stopWaiting(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(this, fn ->
            JR.call(JR.get(this, :threadObjectUtil), :jm_notifyObject, [this])
        end)
    end)
  end
end


