//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Reg

// Unit tests for what Fnd_Reg exposes without a host: the settings and the
//   feature table on Storage.Fnd.Reg, the secret key, and the process state on
//   Fnd.Reg. The record methods need the host's [Fnd_Reg] table and are
//   tested by hand in a host.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-09
// ----------------------------------------------------

var $result_t; $default_t : Text

Fnd_Reg_Init

//MARK:- Storage.Fnd.Reg
Fnd_Test_Assert(Storage.Fnd.Reg#Null; "Storage.Fnd.Reg should exist after Fnd_Reg_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.Reg.Initialized); "Storage.Fnd.Reg.Initialized should be True")
Fnd_Test_Assert(String(Storage.Fnd.Reg.defaultFeatureCode)="APPL"; "the default feature code should be APPL but is "+String(Storage.Fnd.Reg.defaultFeatureCode))
Fnd_Test_Assert(String(Storage.Fnd.Reg.unlockCodeFormat)="####-####-####"; "the unlock code format should be ####-####-#### but is "+String(Storage.Fnd.Reg.unlockCodeFormat))
Fnd_Test_Assert(Num(Storage.Fnd.Reg.defaultDemoDays)=30; "the default demo period should be 30 days but is "+String(Num(Storage.Fnd.Reg.defaultDemoDays)))
Fnd_Test_Assert(Value type(Fnd_Reg_IsActive)=Is boolean; "Fnd_Reg_IsActive should return a Boolean")

//MARK:- the default feature is named after the database
$default_t:=Fnd_Reg_FeatureName
Fnd_Test_Assert($default_t=Fnd_Gen_GetDatabaseInfo("DatabaseName"); "the default feature should be named after the database but is \""+$default_t+"\"")
Fnd_Test_Assert(Fnd_Reg_FeatureName("")=$default_t; "an empty code should mean the default feature")

//MARK:- a feature's name, message and URL are kept, and the code is matched without regard to case
// Storage outlives a test run, so the entry from the last run is removed first.
Use (Storage.Fnd.Reg.features)
	OB REMOVE(Storage.Fnd.Reg.features; "TST1")
	OB REMOVE(Storage.Fnd.Reg.features; "TST2")
End use 
$result_t:=Fnd_Reg_FeatureName("TST1")
Fnd_Test_Assert($result_t="Feature: TST1"; "an unknown feature should be named after its code but is \""+$result_t+"\"")
Fnd_Reg_FeatureName("TST1"; "Test feature one")
Fnd_Test_Assert(Fnd_Reg_FeatureName("tst1")="Test feature one"; "the name should be found by the code in any case")
Fnd_Reg_DemoMessage("TST1"; "Try it for a month")
Fnd_Test_Assert(Fnd_Reg_DemoMessage("TST1")="Try it for a month"; "the demo message should read back")
Fnd_Reg_BuyNowURL("TST1"; "https://example.com/buy")
Fnd_Test_Assert(Fnd_Reg_BuyNowURL("TST1")="https://example.com/buy"; "the buy-now URL should read back")
Fnd_Test_Assert(Fnd_Reg_BuyNowURL("TST2")=""; "a feature with no URL should read back empty")
Fnd_Test_Assert(Storage.Fnd.Reg.features["TST1"]#Null; "the entry should be keyed by the upper-case code")

//MARK:- the secret key
Fnd_Reg_SetSecretKey("test-key")
Fnd_Test_Assert(String(Storage.Fnd.Reg.secretKey)="test-key"; "the secret key should be on Storage.Fnd.Reg")

//MARK:- Fnd.Reg
Fnd_Test_Assert(String(Fnd.Reg.dialogFeatureCode)="APPL"; "the dialog's feature code should start as the default")
Fnd_Test_Assert(Not(Bool(Fnd.Reg.doneWithDemoDialog)); "doneWithDemoDialog should start False")

//MARK:- done
Fnd_Test_End
