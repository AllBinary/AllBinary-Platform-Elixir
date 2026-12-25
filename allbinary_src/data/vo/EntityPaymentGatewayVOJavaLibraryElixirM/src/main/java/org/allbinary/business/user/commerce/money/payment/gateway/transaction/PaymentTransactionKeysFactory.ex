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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

defmodule PaymentTransactionKeysFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PaymentTransactionKeysFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TRXTYPE, nil)
    JR.put(this, :TENDER, nil)
    JR.put(this, :ACCT, nil)
    JR.put(this, :EXPDATE, nil)
    JR.put(this, :AMT, nil)
    JR.put(this, :AUTHCODE, nil)
    JR.put(this, :MICR, nil)
    JR.put(this, :CHECKNUM, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :STREET, nil)
    JR.put(this, :CITY, nil)
    JR.put(this, :STATE, nil)
    JR.put(this, :ZIP, nil)
    JR.put(this, :DL, nil)
    JR.put(this, :EMAIL, nil)
    JR.put(this, :COMMENT1, nil)
    JR.put(this, :COMMENT2, nil)
    JR.put(this, :ORIGID, nil)
    JR.put(this, :PONUM, nil)
    JR.put(this, :DESC, nil)
    JR.put(this, :DESC1TO4, nil)
    JR.put(this, :INVNUM, nil)
    JR.put(this, :SHIPTOZIP, nil)
    JR.put(this, :SWIPE, nil)
    JR.put(this, :TAXAMT, nil)
    JR.put(this, :COMMCARD, nil)
    JR.put(this, :DUTYAMT, nil)
    JR.put(this, :FRIEGHTAMT, nil)
    JR.put(this, :ORDERDATE, nil)
    JR.put(this, :TAXEXEMPT, nil)
    JR.put(this, :COUNTRYCODE, nil)
    JR.put(this, :CUSTCODE, nil)
    JR.put(this, :CVV2, nil)
    JR.put(this, :ABA, nil)
    JR.put(this, :ACCTTYPE, nil)
    JR.put(this, :DISCOUNT, nil)
    JR.put(this, :FIRSTNAME, nil)
    JR.put(this, :LASTNAME, nil)
    JR.put(this, :SHIPFROMZIP, nil)
    JR.put(this, :PRENOTE, nil)
    JR.put(this, :CHKTYPE, nil)
    JR.put(this, :DOB, nil)
    JR.put(this, :PHONENUM, nil)
    JR.put(this, :SS, nil)
    JR.put(this, :COMPANYNAME, nil)
    JR.put(this, :COUNTRY, nil)
    JR.put(this, :FREIGHTAMT, nil)
    JR.put(this, :SHIPTOCITY, nil)
    JR.put(this, :SHIPTOFIRSTNAME, nil)
    JR.put(this, :SHIPTOLASTNAME, nil)
    JR.put(this, :SHIPTOSTATE, nil)
    JR.put(this, :SHIPTOSTREET, nil)
    JR.put(this, :SPECIAL1, nil)
    JR.put(this, :SPECIAL2, nil)
    JR.put(this, :SPECIAL3, nil)
    JR.put(this, :PARTNER, nil)
    JR.put(this, :VENDOR, nil)
    JR.put(this, :USER, nil)
    JR.put(this, :PWD, nil)
    JR.put(this, :CHKNUM, nil)
    JR.put(this, :AVSADDR, nil)
    JR.put(this, :AVSZIP, nil)
    JR.put(this, :PNREF, nil)
    JR.put(this, :RESPMSG, nil)
    JR.put(this, :RESULT, nil)
    JR.put(this, :ORIGRESULT, nil)
    JR.put(this, :STATUS, nil)
    JR.put(this, :FRAUDCODE, nil)
    JR.put(this, :FRAUDMSG, nil)
    JR.put(this, :ERRCODE, nil)
    JR.put(this, :SCORE, nil)
    JR.put(this, :REASON1, nil)
    JR.put(this, :REASON2, nil)
    JR.put(this, :REASON3, nil)
    JR.put(this, :EXCEPTION1, nil)
    JR.put(this, :EXCEPTION2, nil)
    JR.put(this, :EXCEPTION3, nil)
    JR.put(this, :EXCEPTION4, nil)
    JR.put(this, :EXCEPTION5, nil)
    JR.put(this, :EXCEPTION6, nil)
    JR.put(this, :EXCEPTION7, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TRXTYPE, PaymentTransactionKeys.jnew("TRXTYPE"))
        JR.rput(this, :TENDER, PaymentTransactionKeys.jnew("TENDER"))
        JR.rput(this, :ACCT, PaymentTransactionKeys.jnew("ACCT"))
        JR.rput(this, :EXPDATE, PaymentTransactionKeys.jnew("EXPDATE"))
        JR.rput(this, :AMT, PaymentTransactionKeys.jnew("AMT"))
        JR.rput(this, :AUTHCODE, PaymentTransactionKeys.jnew("AUTHCODE"))
        JR.rput(this, :MICR, PaymentTransactionKeys.jnew("MICR"))
        JR.rput(this, :CHECKNUM, PaymentTransactionKeys.jnew("CHECKNUM"))
        JR.rput(this, :NAME, PaymentTransactionKeys.jnew("NAME"))
        JR.rput(this, :STREET, PaymentTransactionKeys.jnew("STREET"))
        JR.rput(this, :CITY, PaymentTransactionKeys.jnew("CITY"))
        JR.rput(this, :STATE, PaymentTransactionKeys.jnew("STATE"))
        JR.rput(this, :ZIP, PaymentTransactionKeys.jnew("ZIP"))
        JR.rput(this, :DL, PaymentTransactionKeys.jnew("DL"))
        JR.rput(this, :EMAIL, PaymentTransactionKeys.jnew("EMAIL"))
        JR.rput(this, :COMMENT1, PaymentTransactionKeys.jnew("COMMENT1"))
        JR.rput(this, :COMMENT2, PaymentTransactionKeys.jnew("COMMENT2"))
        JR.rput(this, :ORIGID, PaymentTransactionKeys.jnew("ORIGID"))
        JR.rput(this, :PONUM, PaymentTransactionKeys.jnew("PONUM"))
        JR.rput(this, :DESC, PaymentTransactionKeys.jnew("PaymentTransactionDESC"))
        JR.rput(this, :DESC1TO4, PaymentTransactionKeys.jnew("DESC1TO4"))
        JR.rput(this, :INVNUM, PaymentTransactionKeys.jnew("INVNUM"))
        JR.rput(this, :SHIPTOZIP, PaymentTransactionKeys.jnew("SHIPTOZIP"))
        JR.rput(this, :SWIPE, PaymentTransactionKeys.jnew("SWIPE"))
        JR.rput(this, :TAXAMT, PaymentTransactionKeys.jnew("TAXAMT"))
        JR.rput(this, :COMMCARD, PaymentTransactionKeys.jnew("COMMCARD"))
        JR.rput(this, :DUTYAMT, PaymentTransactionKeys.jnew("DUTYAMT"))
        JR.rput(this, :FRIEGHTAMT, PaymentTransactionKeys.jnew("FRIEGHTAMT"))
        JR.rput(this, :ORDERDATE, PaymentTransactionKeys.jnew("ORDERDATE"))
        JR.rput(this, :TAXEXEMPT, PaymentTransactionKeys.jnew("TAXEXEMPT"))
        JR.rput(this, :COUNTRYCODE, PaymentTransactionKeys.jnew("COUNTRYCODE"))
        JR.rput(this, :CUSTCODE, PaymentTransactionKeys.jnew("CUSTCODE"))
        JR.rput(this, :CVV2, PaymentTransactionKeys.jnew("CVV2"))
        JR.rput(this, :ABA, PaymentTransactionKeys.jnew("ABA"))
        JR.rput(this, :ACCTTYPE, PaymentTransactionKeys.jnew("ACCTTYPE"))
        JR.rput(this, :DISCOUNT, PaymentTransactionKeys.jnew("DISCOUNT"))
        JR.rput(this, :FIRSTNAME, PaymentTransactionKeys.jnew("FIRSTNAME"))
        JR.rput(this, :LASTNAME, PaymentTransactionKeys.jnew("LASNAME"))
        JR.rput(this, :SHIPFROMZIP, PaymentTransactionKeys.jnew("SHIPFROMZIP"))
        JR.rput(this, :PRENOTE, PaymentTransactionKeys.jnew("PRENOTE"))
        JR.rput(this, :CHKTYPE, PaymentTransactionKeys.jnew("CHKTYPE"))
        JR.rput(this, :DOB, PaymentTransactionKeys.jnew("DOB"))
        JR.rput(this, :PHONENUM, PaymentTransactionKeys.jnew("PHONENUM"))
        JR.rput(this, :SS, PaymentTransactionKeys.jnew("SS"))
        JR.rput(this, :COMPANYNAME, PaymentTransactionKeys.jnew("COMPANYNAME"))
        JR.rput(this, :COUNTRY, PaymentTransactionKeys.jnew("COUNTRY"))
        JR.rput(this, :FREIGHTAMT, PaymentTransactionKeys.jnew("FREIGHTAMT"))
        JR.rput(this, :SHIPTOCITY, PaymentTransactionKeys.jnew("SHIPTOCITY"))
        JR.rput(this, :SHIPTOFIRSTNAME, PaymentTransactionKeys.jnew("SHIPTOFIRSTNAME"))
        JR.rput(this, :SHIPTOLASTNAME, PaymentTransactionKeys.jnew("SHIPTOLASTNAME"))
        JR.rput(this, :SHIPTOSTATE, PaymentTransactionKeys.jnew("SHIPTOSTATE"))
        JR.rput(this, :SHIPTOSTREET, PaymentTransactionKeys.jnew("SHIPTOSTREET"))
        JR.rput(this, :SPECIAL1, PaymentTransactionKeys.jnew("SPECIAL1"))
        JR.rput(this, :SPECIAL2, PaymentTransactionKeys.jnew("SPECIAL2"))
        JR.rput(this, :SPECIAL3, PaymentTransactionKeys.jnew("SPECIAL3"))
        JR.rput(this, :PARTNER, PaymentTransactionKeys.jnew("PARTNER"))
        JR.rput(this, :VENDOR, PaymentTransactionKeys.jnew("VENDOR"))
        JR.rput(this, :USER, PaymentTransactionKeys.jnew("USER"))
        JR.rput(this, :PWD, PaymentTransactionKeys.jnew("PWD"))
        JR.rput(this, :CHKNUM, PaymentTransactionKeys.jnew("CHKNUM"))
        JR.rput(this, :AVSADDR, PaymentTransactionKeys.jnew("AVSADDR"))
        JR.rput(this, :AVSZIP, PaymentTransactionKeys.jnew("AVSZIP"))
        JR.rput(this, :PNREF, PaymentTransactionKeys.jnew("PNREF"))
        JR.rput(this, :RESPMSG, PaymentTransactionKeys.jnew("RESPMSG"))
        JR.rput(this, :RESULT, PaymentTransactionKeys.jnew("RESULT"))
        JR.rput(this, :ORIGRESULT, PaymentTransactionKeys.jnew("ORIGRESULT"))
        JR.rput(this, :STATUS, PaymentTransactionKeys.jnew("STATUS"))
        JR.rput(this, :FRAUDCODE, PaymentTransactionKeys.jnew("FRAUDCODE"))
        JR.rput(this, :FRAUDMSG, PaymentTransactionKeys.jnew("FRAUDMSG"))
        JR.rput(this, :ERRCODE, PaymentTransactionKeys.jnew("ERRCODE"))
        JR.rput(this, :SCORE, PaymentTransactionKeys.jnew("SCORE"))
        JR.rput(this, :REASON1, PaymentTransactionKeys.jnew("REASON1"))
        JR.rput(this, :REASON2, PaymentTransactionKeys.jnew("REASON2"))
        JR.rput(this, :REASON3, PaymentTransactionKeys.jnew("REASON3"))
        JR.rput(this, :EXCEPTION1, PaymentTransactionKeys.jnew("EXCEPTION1"))
        JR.rput(this, :EXCEPTION2, PaymentTransactionKeys.jnew("EXCEPTION2"))
        JR.rput(this, :EXCEPTION3, PaymentTransactionKeys.jnew("EXCEPTION3"))
        JR.rput(this, :EXCEPTION4, PaymentTransactionKeys.jnew("EXCEPTION4"))
        JR.rput(this, :EXCEPTION5, PaymentTransactionKeys.jnew("EXCEPTION5"))
        JR.rput(this, :EXCEPTION6, PaymentTransactionKeys.jnew("EXCEPTION6"))
        JR.rput(this, :EXCEPTION7, PaymentTransactionKeys.jnew("EXCEPTION7"))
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
    PaymentTransactionKeysFactory.jstatic_instance()
  end
end


