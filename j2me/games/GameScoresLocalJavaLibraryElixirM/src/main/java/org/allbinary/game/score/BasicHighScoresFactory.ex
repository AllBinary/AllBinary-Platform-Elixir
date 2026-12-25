# Generated Code Do Not Modify
# package org.allbinary.game.score

defmodule BasicHighScoresFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScoresBase
  def jstatic_method?(:jm_loaded, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :highScoresArray, nil)
    JR.put(this, :TOP, nil)
    JR.put(this, :SCORES, nil)
    JR.put(this, :PERSONAL_HIGH_SCORES, nil)
    JR.put(this, :FETCH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :highScoresArray, JR.anew(1, nil))
        JR.rput(this, :TOP, "Top")
        JR.rput(this, :SCORES, "Scores")
        JR.rput(this, :PERSONAL_HIGH_SCORES, "Personal Top Scores")
        JR.rput(this, :FETCH, "fetchHighScores")
    nil
  end


  def jnew(p_abeClientInformation, p_softwareInformation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_softwareInformation)
    this
  end

  def jinit(this, p_abeClientInformation, p_softwareInformation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HighScoresBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
    end)
  end


  def jm_fetchHighScores(this, p_gameInfo, p_highScoresResultsListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting Local HighScores", this, JR.get(this, :FETCH)])
        JR.call(this, :jm_fetchHighScoresPreload, [p_gameInfo, p_highScoresResultsListener, true])
    end)
  end


  def jm_fetchHighScoresPreload(this, p_gameInfo, p_highScoresResultsListener, p_preload) when is_boolean(p_preload) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.aset(JR.get(this, :highScoresArray), 0, RecordStoreHighScores.jm_getInstance(JR.get(this, :abeClientInformation), p_gameInfo, JR.get(this, :TOP), JR.get(this, :PERSONAL_HIGH_SCORES), JR.get(this, :SCORES), ScoreComparator.jnew(true)))
            JR.call(p_highScoresResultsListener, :jm_setHighScoresArray, [JR.get(this, :highScoresArray)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :FETCH), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_fetchHighScoresPreload(this, a1, a2, a3), do: JR.scall(HighScoresBase, :jm_fetchHighScoresPreload, [this, a1, a2, a3])


  def jm_createHighScoresHelper(this) do
    _ = this
    HighScoresHelper2.jnew()
  end


  def jm_loaded(p_index2) when is_integer(p_index2) do
    JR.method(fn ->
      _ = nil
        if (p_index2 >= 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_loaded(a1), do: JR.scall(HighScoresBase, :jm_loaded, [a1])
end


