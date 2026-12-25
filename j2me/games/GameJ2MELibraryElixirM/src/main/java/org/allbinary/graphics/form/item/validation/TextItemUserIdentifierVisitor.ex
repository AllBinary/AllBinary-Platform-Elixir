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
# package org.allbinary.graphics.form.item.validation

defmodule TextItemUserIdentifierVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Visitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: JObject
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Visitor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_value = p_anyType
        if (JR.string_length(l_value) < 2) do
            l_charValue = JR.char_at(l_value, 0)
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if JR.call(l_stringValidationUtil, :jm_isNumber, [l_value]) do
                throw({:jreturn, JR.get(BooleanFactory.jm_getInstance(), :TRUE)})
            else
                if JR.call(this, :jm_isLetter, [l_charValue]) do
                throw({:jreturn, JR.get(BooleanFactory.jm_getInstance(), :TRUE)})
            else
                try do
                    JR.call(TextNotificationUtil.jm_getInstance(), :jm_fireError, ["Only Letters & Numbers Allowed"])
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e, jexception)
                    l_commonStrings = CommonStrings.jm_getInstance()
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :VISIT), JR.lget(f, :e)])
                            true -> throw({:jexception, jexception})
                        end
                end
                throw({:jreturn, JR.get(BooleanFactory.jm_getInstance(), :FALSE)})
            end
            end
        else
            throw({:jreturn, JR.get(BooleanFactory.jm_getInstance(), :FALSE)})
        end
    end)
  end


  def jm_isLetter(this, p_charValue) when is_integer(p_charValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = JR.int32(p_charValue)
        throw({:jreturn, ((((l_value > 64) && (l_value < 91))) || (((l_value > 96) && (l_value < 123))))})
    end)
  end

  def jm_isLetter(this, a1), do: JR.scall(Visitor, :jm_isLetter, [this, a1])
end


