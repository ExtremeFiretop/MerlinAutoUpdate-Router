<!--
  MerlinAU / MerlinAutoUpdate
  Modified development copy for issue #649. Unofficial and unsigned.

  Project Created: 2023-Oct-01 by @ExtremeFiretop
  Official Co-Author: @Martinski W. since 2023-Nov-01

  Official project:
  https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router

  Licensed under the GNU General Public License v3.0.
  Additional terms under GPLv3 Section 7 apply to covered material.
  See ADDITIONAL_TERMS.md.

  MerlinAU™ and MerlinAutoUpdate™ are project trademarks.
  The GPLv3 license does not grant trademark rights.
  See TRADEMARKS.md.
-->

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<!-- Use router-provided CSS -->
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="Pragma" content="no-cache" />
<meta http-equiv="Expires" content="-1" />
<link rel="shortcut icon" href="images/favicon.png" />
<link rel="icon" href="images/favicon.png" />
<link rel="stylesheet" type="text/css" href="index_style.css" />
<link rel="stylesheet" type="text/css" href="form_style.css" />
<title>MerlinAU add-on for ASUSWRT-Merlin Firmware</title>
<style>
/* Existing validation states */
.SettingsTable .Invalid {
   background-color: red !important;
   color: #fff !important;
}

.SettingsTable .Disabled {
   background-color:#ccc !important;
   color: #888 !important;
}

/* MerlinAU modern UI overrides */
.FormTitle {
   border-radius: 0 18px 18px 18px !important;
   overflow: hidden;
   border: 1px solid rgba(255,255,255,0.12);
   box-shadow: 0 18px 45px rgba(0,0,0,0.35);
   background: linear-gradient(145deg, #3f4a4f 0%, #2f383d 100%) !important;
}

/* Main panel background */
.FormTitle > tbody > tr > td {
   background:
      radial-gradient(circle at top left, rgba(70,145,180,0.18), transparent 35%),
      linear-gradient(145deg, #465156 0%, #313b40 100%) !important;
   padding: 18px !important;
}

.merlinDivider {
   height: 2px;
   margin: 10px 0;
   background: rgba(255,255,255,0.12);
   border-top: 1px solid rgba(0,0,0,0.35);
   box-sizing: border-box;
}

/* Description area */
.formfontdesc {
   background: rgba(255,255,255,0.06);
   border: 1px solid rgba(255,255,255,0.10);
   border-radius: 12px;
   padding: 12px 14px;
   line-height: 1.5;
}

/* Section cards */
.FormTable,
.SettingsTable {
   border-collapse: separate !important;
   border-spacing: 0 !important;
   border-radius: 14px;
   overflow: hidden;
   background: rgba(20,25,28,0.35) !important;
   border: 1px solid rgba(255,255,255,0.10) !important;
   box-shadow: 0 8px 22px rgba(0,0,0,0.22);
   margin-bottom: 14px;
}

/* Section headers */
.FormTable thead td,
.SettingsTable thead td,
.collapsible-jquery td {
   background: linear-gradient(135deg, #24333a 0%, #1a252b 100%) !important;
   color: #f4f8fb !important;
   font-weight: bold;
   letter-spacing: 0.2px;
   padding: 10px 12px !important;
   border-bottom: 1px solid rgba(255,255,255,0.10) !important;
}

/* Clickable/collapsible headers */
.collapsible-jquery {
   cursor: pointer;
}

.collapsible-jquery td:hover {
   background: linear-gradient(135deg, #2d4651 0%, #20333c 100%) !important;
}

/* Table rows - reduced padding to avoid fixed-width ASUSWRT wrapping */
.FormTable td,
.SettingsTable td {
   border-color: rgba(255,255,255,0.08) !important;
   padding: 6px 8px !important;
   box-sizing: border-box;
}

/* Row hover */
.FormTable tbody tr:hover,
.SettingsTable tbody tr:hover {
   background: rgba(255,255,255,0.045) !important;
}

/* Keep left-side labels from wrapping */
.FormTable td:first-child,
.SettingsTable td:first-child {
   white-space: nowrap;
}

/* Keep important status/value fields on one line */
#fwVersionInstalled,
#fwUpdateAvailable,
#fwNotificationsDate,
#firmwareProductModelID,
#firmwareProductModel,
#firmwareVariant,
#changelogApprovalStatus,
#fwUpdateCheckStatus,
#changelogCheckStatus,
#betaToReleaseStatus,
#tailscaleVPNStatus,
#automaticBackupsStatus,
#scriptAutoUpdateStatus,
#emailNotificationsStatus {
   white-space: nowrap !important;
}

/* Inputs/selects */
input[type="text"],
input[type="password"],
input[type="email"],
select,
textarea {
   border-radius: 9px !important;
   border: 1px solid rgba(255,255,255,0.18) !important;
   background: #20292e !important;
   color: #f1f5f7 !important;
   padding: 6px 8px !important;
   box-shadow: inset 0 1px 4px rgba(0,0,0,0.35);
   box-sizing: border-box;
}

input[type="text"]:focus,
input[type="password"]:focus,
input[type="email"]:focus,
select:focus,
textarea:focus {
   outline: none;
   border-color: #5fb3d1 !important;
   box-shadow:
      0 0 0 2px rgba(95,179,209,0.20),
      inset 0 1px 4px rgba(0,0,0,0.35);
}

/* Fix narrow schedule number boxes */
#fwScheduleHOUR,
#fwScheduleMINS,
#fwScheduleXDAYS,
#fwUpdatePostponement {
   width: 48px !important;
   min-width: 48px !important;
   height: 28px !important;
   line-height: 20px !important;
   padding: 3px 8px !important;
   text-align: center;
   box-sizing: border-box;
   overflow: visible;
}

/* Slightly smaller box for "Every X days" */
#fwScheduleXDAYS {
   width: 42px !important;
   min-width: 42px !important;
   margin-left: 6px;
   margin-right: 6px;
}

/* Better spacing for schedule checkbox labels */
#fwSchedBoxDAYS1,
#fwSchedBoxDAYSX,
#fwSched_SUN,
#fwSched_MON,
#fwSched_TUE,
#fwSched_WED,
#fwSched_THU,
#fwSched_FRI,
#fwSched_SAT {
   margin-left: 6px;
   margin-right: 4px;
   vertical-align: middle;
}

/* Keep schedule controls aligned */
#fwScheduleHOUR,
#fwScheduleMINS,
#fwScheduleXDAYS {
   margin-right: 6px;
   vertical-align: middle;
}

/* Checkboxes */
input[type="checkbox"] {
   transform: scale(1.08);
   cursor: pointer;
}

/* Buttons - modern look without breaking fixed ASUSWRT button widths */
.button_gen,
button,
input[type="button"],
input[type="submit"] {
   border-radius: 999px !important;
   border: 1px solid rgba(255,255,255,0.14) !important;
   background: linear-gradient(135deg, #307f9d 0%, #1f5f78 100%) !important;
   color: #fff !important;
   font-weight: bold;
   padding: 5px 10px !important;
   cursor: pointer;
   box-shadow: 0 5px 14px rgba(0,0,0,0.28);
   transition: all 0.15s ease-in-out;
   box-sizing: border-box;
   white-space: nowrap;
   overflow: hidden;
   text-overflow: clip;
}

.button_gen:hover,
button:hover,
input[type="button"]:hover,
input[type="submit"]:hover {
   background: linear-gradient(135deg, #3b98ba 0%, #28728e 100%) !important;
   box-shadow: 0 8px 18px rgba(0,0,0,0.35);
}

.button_gen:active,
button:active,
input[type="button"]:active,
input[type="submit"]:active {
   box-shadow: 0 3px 8px rgba(0,0,0,0.30);
}

/* Action button spacing/fix for text getting clipped */
#FW_Update_Check,
#Latest_Changelog,
#Script_Update_Check,
#Uninstall_Script,
input[value="F/W Update Check"],
input[value="Latest Changelog"],
input[value="Script Update Check"],
input[value="Uninstall"] {
   min-width: 160px !important;
   max-width: none !important;
}

/* Status labels/badges */
[id$="Status"],
[id$="StatusText"],
[id$="Available"] {
   border-radius: 8px;
}

/* Changelog modal polish */
#changelogModal {
   backdrop-filter: blur(3px);
}

#changelogContent {
   border-radius: 16px !important;
   border: 1px solid rgba(255,255,255,0.20);
   box-shadow: 0 22px 60px rgba(0,0,0,0.55);
}
</style>
<!-- Native built-in JS files -->
<script language="JavaScript" type="text/javascript" src="/js/jquery.js"></script>
<script language="JavaScript" type="text/javascript" src="/js/httpApi.js"></script>
<script language="JavaScript" type="text/javascript" src="/state.js"></script>
<script language="JavaScript" type="text/javascript" src="/general.js"></script>
<script language="JavaScript" type="text/javascript" src="/popup.js"></script>
<script language="JavaScript" type="text/javascript" src="/help.js"></script>
<script language="JavaScript" type="text/javascript" src="/client_function.js"></script>
<script language="JavaScript" type="text/javascript" src="/validator.js"></script>
<script language="JavaScript" type="text/javascript">

/**----------------------------**/
/** Last Modified: 2027-Jan-01 **/
/**----------------------------**/

// Separate variables for shared and AJAX settings //
var advanced_settings = {};
var custom_settings = {};
var shared_custom_settings = {};
var ajax_custom_settings = {};
let isFormSubmitting = false;
let FW_NewUpdateVersAvailable = '';

// Order of NVRAM keys to search for 'Model ID' and 'Product ID' //
const modelKeys = ["nvram_odmpid", "nvram_wps_modelnum", "nvram_model", "nvram_build_name"];
const productKeys = ["nvram_productid", "nvram_build_name", "nvram_odmpid"];

// Define color formatting //
const CYANct = "<span style='color:cyan;'>";
const REDct = "<span style='color:red;'>";
const GRNct = "<span style='color:green;'>";
const NOct = "</span>";

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-05] **/
/**-------------------------------------**/
const InvGRNct = '<span style="margin-left:4px; background-color:#229652; color:#f2f2f2;">&nbsp;'
const InvREDct = '<span style="margin-left:4px; background-color:#C81927; color:#f2f2f2;">&nbsp;'
const InvYLWct = '<span style="margin-left:4px; background-color:yellow; color:black;">&nbsp;'
const InvCYNct = '<span style="margin-left:4px; background-color:cyan; color:black;">&nbsp;'
const InvCLEAR = '&nbsp;</span>'

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-25] **/
/**----------------------------------------**/
var externalCheckID = 0x00;
var externalCheckOK = true;
var externalCheckMsg = '';
var defaultFWUpdateZIPdirPath = '/home/root';
var emailConfigSource = '';
var isEMailConfigReady = null;
var scriptAutoUpdateCronSchedHR = 'TBD';
var fwAutoUpdateCheckCronSchedHR = 'TBD';
var isScriptUpdateAvailable = 'TBD';
var fwUpdateEstimatedRunDate = 'TBD';
var minimumScriptFWRequired = 'TBD';

let pendingScriptUpdateGateCheck = false;
let scriptUpdateGateTries = 0;
const scriptUpdateGateMaxTries = 12;

const validationErrorMsg = 'Validation failed. Please correct invalid value and try again.';

function FocusInvalidFieldAfterAlert(formField)
{
    if (formField === null || typeof formField === 'undefined')
    { return; }

    try
    {
        formField.focus();
        if (typeof formField.select === 'function')
        { formField.select(); }
    }
    catch (error)
    {
        ConsoleLogDEBUG('Unable to focus invalid field:', error);
    }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Feb-21] **/
/**-------------------------------------**/
/** Set to false for Production Release **/
var doConsoleLogDEBUG = false;
function ConsoleLogDEBUG (debugMsg, debugVar)
{
   if (!doConsoleLogDEBUG) { return ; }
   if (debugVar === null || typeof debugVar === 'undefined')
   { console.log(debugMsg); }
   else
   { console.log(debugMsg, debugVar); }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Apr-02] **/
/**----------------------------------------**/
// Set the disabled state and inline opacity for checkbox.  //
// This is a fix for the iPadOS/Safari visual presentation. //
/**--------------------------------------------------------**/
function SetCheckboxDisabledById(elementId, isDisabled)
{
   var theCheckbox = document.getElementById(elementId);
   if (theCheckbox !== null && typeof theCheckbox !== 'undefined')
   {
       theCheckbox.disabled = isDisabled;
       theCheckbox.style.opacity = isDisabled ? '0.5' : '1';
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-13] **/
/**-------------------------------------**/
// To support 'fwUpdatePostponement' element //
const fwPostponedDays =
{
   minVal: 0, maxVal: 199, maxLen: 3,
   ErrorMsg: function()
   {
      return (`The number of postponement days for F/W updates is INVALID.\nThe value must be between ${this.minVal} and ${this.maxVal} days.`);
   },
   LabelText: function()
   {
      return (`F/W Update Postponement (${this.minVal} to ${this.maxVal} days)`);
   },
   ValidateNumber: function(formField)
   {
      const inputVal = (formField.value * 1);
      const inputLen = formField.value.length;
      if (inputLen === 0 || inputLen > this.maxLen ||
          inputVal < this.minVal || inputVal > this.maxVal)
      { return false; }
      else
      { return true; }
   }
};

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-13] **/
/**-------------------------------------**/
function ValidatePostponedDays (formField)
{
   if (formField === null || typeof formField === 'undefined')
   { return false; }

   if (fwPostponedDays.ValidateNumber(formField))
   {
       $(formField).removeClass('Invalid');
       $(formField).off('mouseover');
       return true;
   }
   else
   {
       $(formField).addClass('Invalid');
       $(formField).off('mouseover');
       $(formField).on('mouseover',function(){return overlib(fwPostponedDays.ErrorMsg(),0,0);});
       $(formField)[0].onmouseout = nd;
       return false;
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-05] **/
/**-------------------------------------**/
function FormatNumericSetting (formInput)
{
   let inputValue = (formInput.value * 1);
   if (formInput.value.length === 0 || isNaN(inputValue))
   { return false; }
   else
   {
       formInput.value = parseInt(formInput.value, 10);
       return true;
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
const numberRegExp = '^[0-9]+$';
const daysOfWeekNumbr = ['0', '1', '2', '3', '4', '5', '6'];
const daysOfWeekNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
const daysOfWeekRexpN = '([Ss]un|[Mm]on|[Tt]ue|[Ww]ed|[Tt]hu|[Ff]ri|[Ss]at)';
const daysOfWeekRexp1 = `${daysOfWeekRexpN}|[0-6]`;
const daysOfWeekRexp2 = `${daysOfWeekRexpN}[-]${daysOfWeekRexpN}|[0-6][-][0-6]`;
const daysOfWeekRexp3 = `${daysOfWeekRexpN}([,]${daysOfWeekRexpN})+|[0-6]([,][0-6])+`;
const daysOfWeekRegEx = `(${daysOfWeekRexp1}|${daysOfWeekRexp2}|${daysOfWeekRexp3})`;

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
const fwScheduleTime =
{
   ValidateHOUR: function (theHOURstr)
   {
       if (theHOURstr === null ||
           theHOURstr.length == 0 ||
           theHOURstr.length >= 3 ||
           theHOURstr.match (`${numberRegExp}`) === null)
       { return false; }
       let theHOURnum = parseInt(theHOURstr, 10);
       if (theHOURnum < 0 || theHOURnum > 23)
       { return false; }
       else
       { return true; }
   },
   ValidateMINS: function (theMINSstr)
   {
       if (theMINSstr === null ||
           theMINSstr.length == 0 ||
           theMINSstr.length >= 3 ||
           theMINSstr.match (`${numberRegExp}`) === null)
       { return false; }
       let theMINSNum = parseInt(theMINSstr, 10);
       if (theMINSNum < 0 || theMINSNum > 59)
       { return false; }
       else
       { return true; }
   },
   ValidateDAYS: function (theXDAYSstr)
   {
       if (theXDAYSstr === null ||
           theXDAYSstr.length == 0 ||
           theXDAYSstr.length >= 3 ||
           theXDAYSstr.match (`${numberRegExp}`) === null)
       { return false; }
       let theXDAYSnum = parseInt(theXDAYSstr, 10);
       if (theXDAYSnum < 2 || theXDAYSnum > 15)
       { return false; }
       else
       { return true; }
   },
   ValidateTime: function (formField, timeInput)
   {
       if (timeInput === 'HOUR') { return (this.ValidateHOUR (formField.value)); }
       if (timeInput === 'MINS') { return (this.ValidateMINS (formField.value)); }
       if (timeInput === 'DAYS') { return (this.ValidateDAYS (formField.value)); }
       return (false);
   },
   ErrorMsgHOUR: function()
   {
       return ('The schedule Hour is INVALID.\nThe Hour value must be between 0 and 23.');
   },
   ErrorMsgMINS: function()
   {
       return ('The schedule Minutes are INVALID.\nThe Minutes value must be between 0 and 59.');
   },
   ErrorMsgDAYS: function()
   {
       return ('The schedule Days interval is INVALID.\nThe Days interval value must be between 2 and 15.');
   },
   ErrorMsg: function (timeInput)
   {
       if (timeInput === 'HOUR') { return (this.ErrorMsgHOUR()); }
       if (timeInput === 'MINS') { return (this.ErrorMsgMINS()); }
       if (timeInput === 'DAYS') { return (this.ErrorMsgDAYS()); }
       return 'INVALID input';
   }
};

function ExtractFWVersion(verStr)
{
   if (!verStr) { return ''; }
   let match = String(verStr).trim().match(/\d+(?:\.\d+)+/);
   return match ? match[0] : String(verStr).trim();
}

// Prefer hidden #firmver (same nvram source, no formatting risk), else fallback to #fwVersionInstalled //
function GetInstalledFWVersionFromUI()
{
   let firmverInput = document.getElementById('firmver');
   if (firmverInput && firmverInput.value)
   { return ExtractFWVersion(firmverInput.value); }

   let fwCell = document.getElementById('fwVersionInstalled');
   if (fwCell)
   { return ExtractFWVersion(fwCell.textContent); }

   return '';
}

function RunScriptUpdateFirmwareGateCheck()
{
   if (!pendingScriptUpdateGateCheck) { return; }

   scriptUpdateGateTries++;

   $.ajax({
      url: '/ext/MerlinAU/checkHelper.js?_=' + new Date().getTime(),
      dataType: 'script',
      timeout: 5000,

      success: function()
      {
         let requiredStr = ExtractFWVersion(minimumScriptFWRequired);
         let installedStr = GetInstalledFWVersionFromUI();

         // If required version isn't ready yet, retry a few times //
         if (!requiredStr || requiredStr === 'TBD')
         {
            if (scriptUpdateGateTries < scriptUpdateGateMaxTries)
            { setTimeout(RunScriptUpdateFirmwareGateCheck, 1000); }
            else
            { pendingScriptUpdateGateCheck = false; isFormSubmitting = false; }
            return;
         }

         let installedNum = FWVersionStrToNum(installedStr, false);
         let requiredNum  = FWVersionStrToNum(requiredStr, false);

         pendingScriptUpdateGateCheck = false;
         isFormSubmitting = false;

         if (installedNum === 0 || requiredNum === 0) { return; }

         if (installedNum < requiredNum)
         {
            alert(
               "**SCRIPT UPDATE BLOCKED**\n\n" +
               "MerlinAU script cannot be updated because your router firmware is " +
               "below the minimum firmware version supported by the new script update.\n\n" +
               "Installed firmware version:  " + installedStr + "\n" +
               "Minimum version supported:  " + requiredStr + "\n\n" +
               "Please update the router firmware first, then try again to update the script."
            );
         }
      },

      error: function()
      {
         if (scriptUpdateGateTries < scriptUpdateGateMaxTries)
         { setTimeout(RunScriptUpdateFirmwareGateCheck, 1000); }
         else
         { pendingScriptUpdateGateCheck = false; isFormSubmitting = false; }
      }
   });
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
function ValidateFWUpdateTime (formField, timeInput)
{
   if (formField === null || typeof formField === 'undefined')
   { return false; }

   if (fwScheduleTime.ValidateTime (formField, timeInput))
   {
       $(formField).removeClass('Invalid');
       $(formField).off('mouseover');
       return true;
   }
   else
   {
       $(formField).addClass('Invalid');
       $(formField).off('mouseover');
       $(formField).on('mouseover',function(){return overlib(fwScheduleTime.ErrorMsg(timeInput),0,0);});
       $(formField)[0].onmouseout = nd;
       return false;
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
function ValidateFWUpdateXDays (formField, timeInput)
{
   if (formField === null || typeof formField === 'undefined')
   { return false; }

   if (fwScheduleTime.ValidateTime (formField, timeInput))
   {
       $(formField).removeClass('Invalid');
       $(formField).off('mouseover');
       return true;
   }
   else
   {
       $(formField).addClass('Invalid');
       $(formField).off('mouseover');
       $(formField).on('mouseover',function(){return overlib(fwScheduleTime.ErrorMsg(timeInput),0,0);});
       $(formField)[0].onmouseout = nd;
       return false;
   }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Apr-02] **/
/**----------------------------------------**/
function ToggleDaysOfWeek (isEveryXDayChecked, numberOfDays)
{
   let checkboxId, numOfDays = ['1', 'X'];
   if (isEveryXDayChecked)
   {
       for (var indx = 0; indx < daysOfWeekNames.length; indx++)
       {
           checkboxId = 'fwSched_' + daysOfWeekNames[indx].toUpperCase();
           SetCheckboxDisabledById(checkboxId, true);
       }
       if (numberOfDays === 'X')
       { 
           SetCheckboxDisabledById('fwScheduleXDAYS', false);
       }
       else
       { 
           SetCheckboxDisabledById('fwScheduleXDAYS', true);
       }
   }
   else
   {
       for (var indx = 0; indx < daysOfWeekNames.length; indx++)
       {
           checkboxId = 'fwSched_' + daysOfWeekNames[indx].toUpperCase();
           SetCheckboxDisabledById(checkboxId, false);
       }
       if (numberOfDays === 'X')
       { 
           SetCheckboxDisabledById('fwScheduleXDAYS', true);
       }
   }
   for (var indx = 0; indx < numOfDays.length; indx++)
   {
       if (numOfDays[indx] !== numberOfDays)
       {
           checkboxId = 'fwSchedBoxDAYS' + numOfDays[indx];
           $('#'+ checkboxId).prop('checked', false);
           SetCheckboxDisabledById(checkboxId, false);
       }
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
function ValidateScheduleHOUR (theHOURstr)
{
   if (theHOURstr === null ||
       theHOURstr.length == 0 ||
       theHOURstr.length >= 3 ||
       theHOURstr.match (`${numberRegExp}`) === null)
   { return false; }
   let theHOURnum = parseInt(theHOURstr, 10);
   if (theHOURnum < 0 || theHOURnum > 23)
   { return false; }
   else
   { return true; }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
function ValidateScheduleMINS (theMINSstr)
{
   if (theMINSstr === null ||
       theMINSstr.length == 0 ||
       theMINSstr.length >= 3 ||
       theMINSstr.match (`${numberRegExp}`) === null)
   { return false; }
   let theMINSNum = parseInt(theMINSstr, 10);
   if (theMINSNum < 0 || theMINSNum > 59)
   { return false; }
   else
   { return true; }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
function ValidateScheduleDAYofWEEK (cronDAYofWEEK)
{
   if (cronDAYofWEEK === null || cronDAYofWEEK.length == 0)
   { return false; }
   if (cronDAYofWEEK === '*' ||
       cronDAYofWEEK === '*/2' ||
       cronDAYofWEEK === '*/3' ||
       cronDAYofWEEK.match (`${daysOfWeekRegEx}`) !== null)
   { return true; }
   else
   { return false; }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-30] **/
/**----------------------------------------**/
function GetListFromRangeDAYofWEEK (cronRangeDAYofWEEK)
{
   let indexMin = 0, indexMax = 0, theDaysArray = [];
   let theDaysRange = cronRangeDAYofWEEK.split ('-');
   
   if (theDaysRange[0].match ('[0-6]'))
   { indexMin = daysOfWeekNumbr.indexOf (theDaysRange[0]); }
   else
   { indexMin = daysOfWeekNames.indexOf (theDaysRange[0]); }

   if (theDaysRange[1].match ('[0-6]'))
   { indexMax = daysOfWeekNumbr.indexOf (theDaysRange[1]); }
   else
   { indexMax = daysOfWeekNames.indexOf (theDaysRange[1]); }

   for (var indx = indexMin; indx <= indexMax; indx++)
   { theDaysArray.push (daysOfWeekNames[indx]) ; }
   return (theDaysArray.toString());
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-25] **/
/**-------------------------------------**/
function GetCronDAYofWEEK (daysOfWeekIndex, daysOfWeekArray)
{
   let theDaysOfWeek = '';
   let isNumericSeqOK = false;
   let arrayLength = daysOfWeekIndex.length;

   if (arrayLength <= 2)
   { return (daysOfWeekArray.toString()); }

   for (var indx = 1; indx < arrayLength; indx++)
   {
       if ((daysOfWeekIndex[indx-1] + 1) === daysOfWeekIndex[indx])
       { isNumericSeqOK = true; }
       else
       { isNumericSeqOK = false; break; }
   }
   if (!isNumericSeqOK)
   { theDaysOfWeek = daysOfWeekArray.toString(); }
   else
   { theDaysOfWeek = daysOfWeekArray[0] + '-' + daysOfWeekArray[arrayLength-1]; }
   return (theDaysOfWeek);
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-30] **/
/**----------------------------------------**/
function SetScheduleDAYofWEEK (cronDAYofWEEK)
{
   let fwScheduleDAYS1, fwSchedBoxDAYSX, fwScheduleXDAYS;
   let fwScheduleMON, fwScheduleTUE, fwScheduleWED;
   let fwScheduleTHU, fwScheduleFRI, fwScheduleSAT, fwScheduleSUN;

   if (cronDAYofWEEK.match ('[*]/[2-3]') !== null)
   {
       ToggleDaysOfWeek (true, 'X');
       fwSchedBoxDAYSX = document.getElementById('fwSchedBoxDAYSX');
       fwSchedBoxDAYSX.checked = true;
       fwSchedBoxDAYSX.disabled = false;
       fwScheduleXDAYS = document.getElementById('fwScheduleXDAYS');
       let tempArray = cronDAYofWEEK.split('/');
       if (tempArray.length > 1)
       { fwScheduleXDAYS.value = tempArray[1]; }
       return;
   }
   if (cronDAYofWEEK === '*')
   {
       ToggleDaysOfWeek (true, '1');
       fwScheduleDAYS1 = document.getElementById('fwSchedBoxDAYS1');
       fwScheduleDAYS1.checked = true;
       fwScheduleDAYS1.disabled = false;
       return;
   }
   //Toggle OFF 'Every X Days'//
   ToggleDaysOfWeek (false, 'X');
   let theDAYofWEEK = cronDAYofWEEK;

   if (cronDAYofWEEK.match (`${daysOfWeekRexp2}`) !== null)
   {
       theDAYofWEEK = GetListFromRangeDAYofWEEK (cronDAYofWEEK);
   }
   if (theDAYofWEEK.match ('[,]?(1|[M|m]on)[,]?') !== null)
   {
       fwScheduleMON = document.getElementById('fwSched_MON');
       fwScheduleMON.checked = true;
       fwScheduleMON.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(2|[T|t]ue)[,]?') !== null)
   {
       fwScheduleTUE = document.getElementById('fwSched_TUE');
       fwScheduleTUE.checked = true;
       fwScheduleTUE.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(3|[W|w]ed)[,]?') !== null)
   {
       fwScheduleWED = document.getElementById('fwSched_WED');
       fwScheduleWED.checked = true;
       fwScheduleWED.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(4|[T|t]hu)[,]?') !== null)
   {
       fwScheduleTHU = document.getElementById('fwSched_THU');
       fwScheduleTHU.checked = true;
       fwScheduleTHU.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(5|[F|f]ri)[,]?') !== null)
   {
       fwScheduleFRI = document.getElementById('fwSched_FRI');
       fwScheduleFRI.checked = true;
       fwScheduleFRI.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(6|[S|s]at)[,]?') !== null)
   {
       fwScheduleSAT = document.getElementById('fwSched_SAT');
       fwScheduleSAT.checked = true;
       fwScheduleSAT.disabled = false;
   }
   if (theDAYofWEEK.match ('[,]?(0|[S|s]un)[,]?') !== null)
   {
       fwScheduleSUN = document.getElementById('fwSched_SUN');
       fwScheduleSUN.checked = true;
       fwScheduleSUN.disabled = false;
   }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-24] **/
/**-------------------------------------**/
// FW_New_Update_Cron_Job_Schedule //
function ParseFWCronSchedule (rawCronSchedule)
{
   if (typeof rawCronSchedule !== 'string' || /["'|]/.test(rawCronSchedule))
   { return null; }

   const fields = rawCronSchedule.trim().split(/\s+/);
   // Keep the hour intervals supported by the SSH menu read-only in the WebUI.
   if (fields.length !== 5 || !ValidateScheduleMINS (fields[0]) ||
       (!ValidateScheduleHOUR (fields[1]) && !/^\*\/(4|6|8|12)$/.test(fields[1])))
   { return null; }

   return fields;
}

function FWConvertCronScheduleToWebUISettings (rawCronSchedule)
{
   const fwRawCronSched = ParseFWCronSchedule (rawCronSchedule);
   let fwScheduleHOUR = document.getElementById('fwScheduleHOUR');
   let fwScheduleMINS = document.getElementById('fwScheduleMINS');
   let fwScheduleDAYS1, fwSchedBoxDAYSX, fwScheduleXDAYS;

   if (!fwRawCronSched)
   {
       ToggleDaysOfWeek (true, '0');
       fwScheduleHOUR.value = '';
       fwScheduleMINS.value = '';
       fwScheduleHOUR.disabled = true;
       fwScheduleMINS.disabled = true;
       return;
   }
   let rawSchedMINS = fwRawCronSched[0];
   let rawSchedHOUR = fwRawCronSched[1];
   let rawSchedDAYM = fwRawCronSched[2];
   let rawSchedMNTH = fwRawCronSched[3];
   let rawSchedDAYW = fwRawCronSched[4];

   fwScheduleMINS.value = rawSchedMINS;
   fwScheduleMINS.disabled = false;
   fwScheduleHOUR.value = rawSchedHOUR;
   fwScheduleHOUR.disabled = !ValidateScheduleHOUR (rawSchedHOUR);

   if (rawSchedDAYM.match ('[*]/([2-9]|1[0-5])') !== null)
   {
       ToggleDaysOfWeek (true, 'X');
       fwSchedBoxDAYSX = document.getElementById('fwSchedBoxDAYSX');
       fwSchedBoxDAYSX.checked = true;
       fwSchedBoxDAYSX.disabled = false;
       fwScheduleXDAYS = document.getElementById('fwScheduleXDAYS');
       let tempArray = rawSchedDAYM.split('/');
       if (tempArray.length > 1)
       { fwScheduleXDAYS.value = tempArray[1]; }
       return;
   }
   else if (rawSchedDAYW.match ('[*]/[2-3]') !== null)
   {
       ToggleDaysOfWeek (true, 'X');
       fwSchedBoxDAYSX = document.getElementById('fwSchedBoxDAYSX');
       fwSchedBoxDAYSX.checked = true;
       fwSchedBoxDAYSX.disabled = false;
       fwScheduleXDAYS = document.getElementById('fwScheduleXDAYS');
       let tempArray = rawSchedDAYW.split('/');
       if (tempArray.length > 1)
       { fwScheduleXDAYS.value = tempArray[1]; }
       return;
   }
   else if (rawSchedDAYM === '*' && rawSchedDAYW === '*')
   {
       ToggleDaysOfWeek (true, '1');
       fwScheduleDAYS1 = document.getElementById('fwSchedBoxDAYS1');
       fwScheduleDAYS1.checked = true;
       fwScheduleDAYS1.disabled = false;
       return;
   }
   else if (rawSchedDAYM != '*' || rawSchedMNTH != '*')
   {   /**------------------------------------------------------**/
       /** We do NOT yet handle schedules with different Months **/
       /** or intervals, lists or ranges of "Days of the Month" **/
       /**------------------------------------------------------**/
       // Toggle OFF checkboxes for now //
       ToggleDaysOfWeek (true, '0');
       return;
   }
   if (ValidateScheduleDAYofWEEK (rawSchedDAYW))
   { SetScheduleDAYofWEEK (rawSchedDAYW); }
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-25] **/
/**-------------------------------------**/
function FWConvertWebUISettingsToCronSchedule (oldRawCronSchedule)
{
   let newRawCronSchedule = '';
   const theFWRawCronSched = ParseFWCronSchedule (oldRawCronSchedule);
   if (!theFWRawCronSched)
   { return null; }

   //Temporary delimiter is replaced later by shell script//
   const delimChar = '|';

   let fwRawSchedMINS = theFWRawCronSched[0];
   let fwRawSchedHOUR = theFWRawCronSched[1];
   let fwRawSchedDAYM = theFWRawCronSched[2];
   let fwRawSchedMNTH = theFWRawCronSched[3];
   let fwRawSchedDAYW = theFWRawCronSched[4];
   let fwScheduleHOUR = document.getElementById('fwScheduleHOUR');
   let fwScheduleMINS = document.getElementById('fwScheduleMINS');
   let fwScheduleDAYS1 = document.getElementById('fwSchedBoxDAYS1');
   let fwSchedBoxDAYSX = document.getElementById('fwSchedBoxDAYSX');
   let fwScheduleXDAYS = document.getElementById('fwScheduleXDAYS');
   let fwScheduleMON = document.getElementById('fwSched_MON');
   let fwScheduleTUE = document.getElementById('fwSched_TUE');
   let fwScheduleWED = document.getElementById('fwSched_WED');
   let fwScheduleTHU = document.getElementById('fwSched_THU');
   let fwScheduleFRI = document.getElementById('fwSched_FRI');
   let fwScheduleSAT = document.getElementById('fwSched_SAT');
   let fwScheduleSUN = document.getElementById('fwSched_SUN');

   if (fwScheduleMINS.disabled === false)
   { fwRawSchedMINS = fwScheduleMINS.value; }

   if (fwScheduleHOUR.disabled === false)
   { fwRawSchedHOUR = fwScheduleHOUR.value; }

   if (fwScheduleDAYS1.checked &&
       fwScheduleDAYS1.disabled === false)
   {
       fwRawSchedDAYM = '*';
       fwRawSchedDAYW = '*';
   }
   else if (fwSchedBoxDAYSX.checked &&
            fwSchedBoxDAYSX.disabled === false)
   {
       if (fwRawSchedDAYW.match ('[*]/[2-3]') !== null &&
           (fwScheduleXDAYS.value == 2 || fwScheduleXDAYS.value == 3))
       {
           fwRawSchedDAYM = '*';
           fwRawSchedDAYW = '*/' + fwScheduleXDAYS.value;
       }
       else
       {
           fwRawSchedDAYW = '*';
           fwRawSchedDAYM = '*/' + fwScheduleXDAYS.value;
       }
   }
   else
   {
       let daysOfWeekArray = [], daysOfWeekIndex = [];
       if (fwScheduleSUN.checked && fwScheduleSUN.disabled === false)
       {
           daysOfWeekIndex.push(0);
           daysOfWeekArray.push('Sun');
       }
       if (fwScheduleMON.checked && fwScheduleMON.disabled === false)
       {
           daysOfWeekIndex.push(1);
           daysOfWeekArray.push('Mon');
       }
       if (fwScheduleTUE.checked && fwScheduleTUE.disabled === false)
       {
           daysOfWeekIndex.push(2);
           daysOfWeekArray.push('Tue');
       }
       if (fwScheduleWED.checked && fwScheduleWED.disabled === false)
       {
           daysOfWeekIndex.push(3);
           daysOfWeekArray.push('Wed');
       }
       if (fwScheduleTHU.checked && fwScheduleTHU.disabled === false)
       {
           daysOfWeekIndex.push(4);
           daysOfWeekArray.push('Thu');
       }
       if (fwScheduleFRI.checked && fwScheduleFRI.disabled === false)
       {
           daysOfWeekIndex.push(5);
           daysOfWeekArray.push('Fri');
       }
       if (fwScheduleSAT.checked && fwScheduleSAT.disabled === false)
       {
           daysOfWeekIndex.push(6);
           daysOfWeekArray.push('Sat');
       }
       if (daysOfWeekArray.length > 0)
       {
           fwRawSchedDAYM = '*';
           fwRawSchedMNTH = '*';
           if (daysOfWeekArray.length == 7)
           { fwRawSchedDAYW = '*'; }
           else
           { fwRawSchedDAYW = GetCronDAYofWEEK (daysOfWeekIndex, daysOfWeekArray); }
       }
   }
   newRawCronSchedule = fwRawSchedMINS + delimChar +
                        fwRawSchedHOUR + delimChar +
                        fwRawSchedDAYM + delimChar +
                        fwRawSchedMNTH + delimChar +
                        fwRawSchedDAYW;

   return (newRawCronSchedule);
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-23] **/
/**----------------------------------------**/
// To support 'Directory Path' elements //
const fwUpdateDirPath =
{
   minLen: 5, maxLen: 220,
   ZIPpathLen: 0, ZIPpathStr: '', ZIPdirHasValidChars: true,
   LOGpathLen: 0, LOGpathStr: '', LOGdirHasValidChars: true,
   extCheckZIPdirID: 0x01, extCheckZIPdirOK: true, extCheckZIPdirMSG: '',
   extCheckLOGdirID: 0x02, extCheckLOGdirOK: true, extCheckLOGdirMSG: '',
   pathRegExp: '^(/[a-zA-Z0-9 ._#-]+)(/[a-zA-Z0-9 ._#-]+)+$',

   ErrorMsg: function(dirType)
   {
      let thePathLength = 0, hasValidChars = true;
      const errStr = 'The directory path is INVALID.';

      if (dirType === 'ZIP')
      {
          thePathLength = this.ZIPpathLen;
          hasValidChars = this.ZIPdirHasValidChars;
      }
      else if (dirType === 'LOG')
      {
          thePathLength = this.LOGpathLen;
          hasValidChars = this.LOGdirHasValidChars;
      }
      if (thePathLength < this.minLen)
      {
         const excMinLen = (this.minLen - 1);
         return (`${errStr}\nThe path string must be greater than ${excMinLen} characters.`);
      }
      if (thePathLength > this.maxLen)
      {
         const excMaxLen = (this.maxLen + 1);
         return (`${errStr}\nThe path string must be less than ${excMaxLen} characters.`);
      }
      if (!hasValidChars)
      {
         return (`${errStr}\nThe path string does not meet syntax requirements.`);
      }
      if (dirType === 'ZIP' &&
          !this.extCheckZIPdirOK &&
          this.extCheckZIPdirMSG !== 'OK' &&
          this.extCheckZIPdirMSG.length > 0)
      {
         return (`${errStr}\n\n${this.extCheckZIPdirMSG}\n`);
      }
      if (dirType === 'LOG' &&
          !this.extCheckLOGdirOK &&
          this.extCheckLOGdirMSG !== 'OK' &&
          this.extCheckLOGdirMSG.length > 0)
      {
         return (`${errStr}\n\n${this.extCheckLOGdirMSG}\n`);
      }
      return (`${errStr}`);
   },
   ValidatePath: function(formField, dirType)
   {
      const inputVal = formField.value;
      const inputLen = formField.value.length;

      let dirHasValidChars = true;
      let foundMatch = inputVal.match (`${this.pathRegExp}`);
      if (foundMatch === null) { dirHasValidChars = false; }

      if (dirType === 'ZIP')
      {
          this.ZIPpathLen = inputLen;
          this.ZIPpathStr = inputVal;
          this.ZIPdirHasValidChars = dirHasValidChars;
      }
      else if (dirType === 'LOG')
      {
          this.LOGpathLen = inputLen;
          this.LOGpathStr = inputVal;
          this.LOGdirHasValidChars = dirHasValidChars;
      }

      if (inputLen < this.minLen || inputLen > this.maxLen) { return false; }
      if (!dirHasValidChars) { return false; }

      if (dirType === 'ZIP' &&
          !this.extCheckZIPdirOK &&
          this.extCheckZIPdirMSG !== 'OK' &&
          this.extCheckZIPdirMSG.length > 0)
      { return false; }

      if (dirType === 'LOG' &&
          !this.extCheckLOGdirOK &&
          this.extCheckLOGdirMSG !== 'OK' &&
          this.extCheckLOGdirMSG.length > 0)
      { return false; }

      return true;
   },
   ResetExtCheckVars: function()
   {   //Reset for Next Check//
       this.extCheckZIPdirOK = true;
       this.extCheckLOGdirOK = true;
       this.extCheckZIPdirMSG = 'OK';
       this.extCheckLOGdirMSG = 'OK';
   }
};

function FetchChangelog(startTime)
{
    $.ajax({
        url: '/ext/MerlinAU/changelog.htm',
        dataType: 'text',
        timeout: 1500, // each attempt times out after 9 seconds //
        success: function(data)
        {
            $('#changelogData').empty().append($('<pre>').text(data));
        },
        error: function()
        {
            var currentTime = new Date().getTime();
            // if less than 10 sec. have elapsed since we started, retry after 500ms //
            if (currentTime - startTime < 10000)
            { setTimeout(function() { FetchChangelog(startTime); }, 500); }
            else
            { $('#changelogData').html('<p>Failed to load the changelog.</p>'); }
        }
    });
}

/**------------------------------------------**/
/** Modified by ExtremeFiretop [2025-May-18] **/
/**------------------------------------------**/
function ShowLatestChangelog(e)
{
    if (e) e.preventDefault();

    const loadingMessage =
        '<p>Please wait and allow up to 10 seconds for the changelog to load.<br>' +
        'Click on "Cancel" button to stop and exit this dialog.</p>';

    /* ----- build the modal once ----- */
    if (!$('#changelogModal').length)
    {
        $('body').append(
            '<div id="changelogModal" style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;' +
                'background:rgba(0,0,0,0.8);z-index:10000;">' +
                '<div id="changelogContent" style="position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);' +
                    'background:#fff;color:#000;padding:20px;max-height:90%;overflow:auto;width:80%;max-width:800px;">' +
                    '<h2 style="margin-top:0;color:#000;">Latest Changelog</h2>' +
                    '<button id="closeChangelogModal" style="float:right;font-size:14px;cursor:pointer;">Cancel</button>' +
                    '<div id="changelogData" style="font-family:monospace;white-space:pre-wrap;margin-top:10px;color:#000;">' +
                        loadingMessage +
                    '</div>' +
                '</div>' +
            '</div>'
        );

        /* close button */
        $('#closeChangelogModal').on('click', function () {
            $('#changelogModal').hide();
        });

        /* ---------- NEW: arrow‑key scroll handler (bind once) ---------- */
        $(document).on('keydown', function (ev) {
            if (!$('#changelogModal').is(':visible')) { return; }
            const box = $('#changelogContent')[0];  // the scrollable box //
            switch (ev.key)
            {
                case 'ArrowDown':
                    box.scrollTop += 40;
                    ev.preventDefault();
                    break;
                case 'ArrowUp':
                    box.scrollTop -= 40;
                    ev.preventDefault();
                    break;
                case 'ArrowRight':
                    box.scrollTop += 40;
                    ev.preventDefault();
                    break;
                case 'ArrowLeft':
                    box.scrollTop -= 40;
                    ev.preventDefault();
                    break;
                case 'Escape':
                    $('#changelogModal').hide();
                    ev.preventDefault();
                    break;
                default:
                    break;
            }
        });
        /* -------------------------------------------------------------- */
    }
    else
    {
        $('#changelogData').html(loadingMessage);
        $('#closeChangelogModal').text("Cancel");
    }

    $('#changelogModal').show();

    /* ---------- NEW: focusable + give it focus ---------- */
    $('#changelogContent').attr('tabindex', 0).focus();
    /* ---------------------------------------------------- */

    /* kick the backend */
    const formData = $('form[name="form"]').serializeArray();
    formData.push({ name: "action_script", value: "start_MerlinAUdownloadchangelog" });
    formData.push({ name: "action_wait",   value: "10" });

    $.post('start_apply.htm', formData);

    /* wait 8s, then fetch the changelog */
    const startTime = Date.now();
    setTimeout(function () {
        FetchChangelog(startTime);
        $('#closeChangelogModal').text("Close");
    }, 8000);

    return false;
}

// **Control "Approve/Block Changelog" Checkbox State** //
function ToggleChangelogApproval (checkboxElem)
{
    if (checkboxElem.checked)
    {   // Approving //
        if (!confirm(approveChangelogMsge))
        {
            checkboxElem.checked = false;
            return;
        }
        ApproveChangelog();
    }
    else
    {   // Blocking //
        if (!confirm(blockChangelogMsge))
        {
            checkboxElem.checked = true;
            return;
        }
        BlockChangelog();
    }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-23] **/
/**----------------------------------------**/
function ValidateDirectoryPath (formField, dirType)
{
   if (formField === null || typeof formField === 'undefined')
   { return false; }

   if (fwUpdateDirPath.ValidatePath(formField, dirType))
   {
      $(formField).removeClass('Invalid');
      $(formField).off('mouseover');
      return true;
   }
   else
   {
      $(formField).addClass('Invalid');
      $(formField).off('mouseover');
      $(formField).on('mouseover',function(){return overlib(fwUpdateDirPath.ErrorMsg(dirType),0,0);});
      $(formField)[0].onmouseout = nd;
      return false;
   }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-25] **/
/**----------------------------------------**/
function GetExternalCheckResults()
{
    $.ajax({
        url: '/ext/MerlinAU/checkHelper.js?_=' + new Date().getTime(),
        dataType: 'script',
        timeout: 5000,
        error: function(xhr){
            setTimeout(GetExternalCheckResults,1000);
        },
        success: function()
        {
            document.getElementById('Script_AutoUpdate_SchedText').textContent = 'Schedule: '+scriptAutoUpdateCronSchedHR;
            document.getElementById('FW_AutoUpdate_CheckSchedText').textContent = 'Schedule: '+fwAutoUpdateCheckCronSchedHR;
            SetUpEmailNotificationFields();
            FWUpdateDirZIPHint = FWUpdateDirZIPHint.replace(/DefaultPATH/, defaultFWUpdateZIPdirPath);

            // Skip during form submission //
            if (isFormSubmitting) { return true ; }
            let validationFailed = false;
            let validationStatus = '';

            if (externalCheckOK)
            {
               fwUpdateDirPath.ResetExtCheckVars();
               ShowScriptUpdateBanner();
               return true;
            }
            let fwUpdateZIPdirectory = document.getElementById('fwUpdateZIPDirectory');
            let fwUpdateLOGdirectory = document.getElementById('fwUpdateLOGDirectory');

            if ((externalCheckID & fwUpdateDirPath.extCheckZIPdirID) > 0)
            {
                fwUpdateDirPath.extCheckZIPdirOK = false;
                fwUpdateDirPath.extCheckZIPdirMSG = externalCheckMsg;

                if (!ValidateDirectoryPath (fwUpdateZIPdirectory, 'ZIP'))
                {
                    validationFailed = true;
                    validationStatus = fwUpdateDirPath.ErrorMsg('ZIP');
                }
            }
            if ((externalCheckID & fwUpdateDirPath.extCheckLOGdirID) > 0)
            {
                fwUpdateDirPath.extCheckLOGdirOK = false;
                fwUpdateDirPath.extCheckLOGdirMSG = externalCheckMsg;

                if (!ValidateDirectoryPath (fwUpdateLOGdirectory, 'LOG'))
                {
                    validationFailed = true;
                    validationStatus = fwUpdateDirPath.ErrorMsg('LOG');
                }
            }
            if (validationFailed)
            {
                externalCheckOK = true; //Reset for Next Check//
                fwUpdateDirPath.ResetExtCheckVars();
                alert('Validation failed.\n' + validationStatus);
                setTimeout(ValidateDirectoryPath, 3000, fwUpdateZIPdirectory, 'ZIP');
                setTimeout(ValidateDirectoryPath, 3000, fwUpdateLOGdirectory, 'LOG');
                return false;
            }
        }
    });
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jun-01] **/
/**----------------------------------------**/
// To support 'routerPassword' element //
const loginPassword =
{
   minLen: 8, maxLen: 64, pswdLen: 0, pswdStr: '',
   pswdInvalid: false, pswdVerified: false, pswdUnverified: false,
   pswdFocus: false, allBlankCharsRegExp: '^[ ]+$',

   ErrorMsg: function()
   {
      const errStr = 'The password string is INVALID.';
      if (this.pswdLen < this.minLen)
      {
         const excMinLen = (this.minLen - 1);
         return (`${errStr} The string length must be greater than ${excMinLen} characters.`);
      }
      if (this.pswdLen > this.maxLen)
      {
         const excMaxLen = (this.maxLen + 1);
         return (`${errStr} The string length must be less than ${excMaxLen} characters.`);
      }
      if (this.pswdStr.match (this.allBlankCharsRegExp) !== null)
      { return (`${errStr} The string cannot be all blank spaces.`); }
      if (this.pswdInvalid) { return loginPswdInvalidMsge; }
   },
   ErrorHint: function()
   {
      const errStr = 'Password is <b>INVALID</b>.';
      if (this.pswdLen < this.minLen)
      {
         const excMinLen = (this.minLen - 1);
         return (`${errStr}<br>The string length must be greater than <b>${excMinLen}</b> characters.</br>`);
      }
      if (this.pswdLen > this.maxLen)
      {
         const excMaxLen = (this.maxLen + 1);
         return (`${errStr}<br>The string length must be less than <b>${excMaxLen}</b> characters.</br>`);
      }
      if (this.pswdStr.match (this.allBlankCharsRegExp) !== null)
      { return (`${errStr}<br>The string cannot be all blank spaces.<br>`); }
      if (this.pswdInvalid) { return loginPswdInvalidHint; }
      if (this.pswdVerified) { return loginPswdVerifiedMsg; }
      if (this.pswdUnverified) { return loginPswdUnverifiedH; }
   },
   ValidateString: function (formField, eventID)
   {
      const pswdStr = formField.value;
      if (this.pswdStr !== pswdStr && eventID === 'onKEYUP')
      {
          this.pswdFocus = false;
          this.pswdInvalid = false;
          this.pswdVerified = false;
          this.pswdUnverified = false;
      }
      this.pswdStr = pswdStr;
      this.pswdLen = pswdStr.length;

      if (this.pswdLen < this.minLen || this.pswdLen > this.maxLen ||
          this.pswdStr.match (this.allBlankCharsRegExp) !== null)
      { this.pswdFocus = true; return false; }
      else if (this.pswdInvalid || this.pswdVerified || this.pswdUnverified)
      { return false; }
      else
      { return true; }
   }
};

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jun-01] **/
/**----------------------------------------**/
function ValidatePasswordString (formField, eventID)
{
   if (loginPassword.ValidateString(formField, eventID))
   {
      $(formField).removeClass('Invalid');
      $(formField).off('mouseover');
      return true;
   }

   let retStatus;

   if (eventID === 'onSAVE')
   { loginPassword.pswdFocus = true; }
   else if (eventID === 'onKEYUP')
   { loginPassword.pswdFocus = false; }

   if (loginPassword.pswdVerified || loginPassword.pswdUnverified)
   { retStatus = true; }
   else
   {  /** Set focus and red box ONLY when INVALID **/
      retStatus = false;
      if (loginPassword.pswdFocus)
      { formField.focus(); }
      else
      { formField.blur(); }
      $(formField).addClass('Invalid');
   }

   /** Show tooltip message for ALL 3 statuses **/
   $(formField).on('mouseover',function(){return overlib(loginPassword.ErrorHint(),0,0);});
   $(formField)[0].onmouseout = nd;
   return retStatus;
}

function togglePassword()
{
    const passInput = document.getElementById('routerPassword');
    const eyeDiv = document.getElementById('eyeToggle');

    if (passInput.type === 'password')
    {
        passInput.type = 'text';
        eyeDiv.style.background = "url('/images/icon-invisible@2x.png') no-repeat center";
    } 
    else
    {
        passInput.type = 'password';
        eyeDiv.style.background = "url('/images/icon-visible@2x.png') no-repeat center";
    }
    eyeDiv.style.backgroundSize = 'contain';
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Mar-07] **/
/**-------------------------------------**/
function ConfirmLoginTest(formInput)
{
   let confirmMsg = 'After saving the desired password, a router login test will be run to verify that MerlinAU can log in successfully.\n\nDuring this test, you will be automatically logged out of the WebUI. After the test is completed, you can log back in to check the status.\n\nPlease confirm you want to run the router login test when saving the password.';

   if (formInput.checked && !confirm (confirmMsg))
   { formInput.checked = false; }
}

/**----------------------------------------**/
/** Modified by ExtremeFiretop [2026-Apr-05] **/
/**----------------------------------------**/
// Converts F/W version string with the format: "3006.102.5.2" //
// to a number of the format: '30061020502'  //
//
// If usePrereleaseRank is true:
//   release > rc > beta > alpha for the SAME numeric version.
//
// If usePrereleaseRank is false:
//   only the numeric version parts are compared.
//
function FWVersionStrToNum(verStr, usePrereleaseRank)
{
    if (verStr == null)
    { return 0; }

    let versionText = String(verStr).trim();
    if (versionText === '' || versionText === 'TBD')
    { return 0; }

    let numericMatch = versionText.match(/^\d+(?:\.\d+)*/);
    if (numericMatch == null)
    { return 0; }

    let versionCore = numericMatch[0];
    let segments = versionCore.split('.');

    // Merlin firmware versions should compare as 4-part versions.
    // Example: 3006.102.8.alpha2 -> 3006.102.8.0.alpha2
    while (segments.length < 4)
    { segments.push('0'); }

    let versionNumStr = '';

    for (let index = 0; index < segments.length; index++)
    {
        let segmentText = segments[index];

        if (segmentText.length > 2)
        { versionNumStr += segmentText; }
        else
        { versionNumStr += segmentText.padStart(2, '0'); }
    }

    let baseVersionNum = parseInt(versionNumStr, 10);
    if (isNaN(baseVersionNum))
    { return 0; }

    let buildSuffixNum = 0;
    let versionForBuild = versionText;

    // Match shell behavior: do not treat alpha/beta/rc tag numbers
    // as build suffix numbers.
    versionForBuild = versionForBuild.replace(/[.][Aa]lpha.*/, '.0');
    versionForBuild = versionForBuild.replace(/[.][Bb]eta.*/, '.0');
    versionForBuild = versionForBuild.replace(/[.][Rr][Cc].*/, '.0');

    versionForBuild = versionForBuild.replace(/[_-]?[Aa]lpha.*/, '');
    versionForBuild = versionForBuild.replace(/[_-]?[Bb]eta.*/, '');
    versionForBuild = versionForBuild.replace(/[_-]?[Rr][Cc].*/, '');

    let buildSuffixMatch = versionForBuild.match(
        /^\d+(?:\.\d+)*[^0-9.]+(\d+)(?:[_-][A-Za-z]+)?$/
    );

    if (buildSuffixMatch != null)
    {
        buildSuffixNum = parseInt(buildSuffixMatch[1], 10);
        if (isNaN(buildSuffixNum))
        { buildSuffixNum = 0; }

        // Keep suffix as a 2-digit tie-breaker field.
        buildSuffixNum = Math.min(buildSuffixNum, 99);
    }

    let prereleaseRank = 0;

    if (usePrereleaseRank === true)
    {
        let lowerVersionText = versionText.toLowerCase();
        prereleaseRank = 99;   // release //

        let rcMatch = lowerVersionText.match(/rc(\d*)/);
        let betaMatch = lowerVersionText.match(/beta(\d*)/);
        let alphaMatch = lowerVersionText.match(/alpha(\d*)/);

        if (alphaMatch != null)
        {
            let alphaNum = parseInt(alphaMatch[1] || '0', 10);
            prereleaseRank = 20 + Math.min(alphaNum, 19);
        }
        else if (betaMatch != null)
        {
            let betaNum = parseInt(betaMatch[1] || '0', 10);
            prereleaseRank = 50 + Math.min(betaNum, 19);
        }
        else if (rcMatch != null)
        {
            let rcNum = parseInt(rcMatch[1] || '0', 10);
            prereleaseRank = 80 + Math.min(rcNum, 19);
        }
    }

    return (
        (baseVersionNum * 10000) +
        (buildSuffixNum * 100) +
        prereleaseRank
    );
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-21] **/
/**----------------------------------------**/
function LoadCustomSettings()
{
    shared_custom_settings = <% get_custom_settings(); %>;
    for (var prop in shared_custom_settings)
    {
        if (Object.prototype.hasOwnProperty.call(shared_custom_settings, prop))
        {
            // Remove any old entries that may have been left behind //
            if (prop.indexOf('MerlinAU') != -1 && prop.indexOf('MerlinAU_version_') == -1)
            { eval('delete shared_custom_settings.' + prop); }
        }
    }
    ConsoleLogDEBUG("Shared Custom Settings Loaded:", shared_custom_settings);
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-18] **/
/**-------------------------------------**/
function GetScriptVersion (versionType)
{
    var versionProp;
    if (versionType == 'local')
    { versionProp = shared_custom_settings.MerlinAU_version_local; }
    else if (versionType == 'server')
    { versionProp = shared_custom_settings.MerlinAU_version_server; }

    if (versionProp === null || typeof versionProp === 'undefined')
    { return 'N/A'; }
    else
    { return versionProp; }
}

function PrefixCustomSettings (settings, prefix)
{
    let prefixedSettings = {};
    for (let key in settings)
    {
        if (settings.hasOwnProperty(key))
        { prefixedSettings[prefix + key] = settings[key]; }
    }
    return prefixedSettings;
}

// Function to handle the visibility of the ROG and TUF F/W Build Type rows
function handleROGFWBuildTypeVisibility()
{
    // Get the router model from the hidden input //
    var firmwareProductModelElement = document.getElementById('firmwareProductModelID');
    var routerModel = firmwareProductModelElement ? firmwareProductModelElement.textContent.trim() : '';

    // ROG Model Check //
    var isROGModel = routerModel.includes('GT-');
    var hasROGFWBuildType = custom_settings.hasOwnProperty('ROGBuild');
    var rogFWBuildRow = document.getElementById('rogFWBuildRow');

    if (!isROGModel || !hasROGFWBuildType)
    {  // Hide //
        if (rogFWBuildRow) { rogFWBuildRow.style.display = 'none'; }
    }
    else
    {  // Show //
        if (rogFWBuildRow) { rogFWBuildRow.style.display = ''; }
    }

    // TUF Model Check //
    var isTUFModel = routerModel.includes('TUF-');
    var hasTUFWBuildType = custom_settings.hasOwnProperty('TUFBuild');
    var tufFWBuildRow = document.getElementById('tuffFWBuildRow');

    if (!isTUFModel || !hasTUFWBuildType)
    {  // Hide //
        if (tufFWBuildRow) { tufFWBuildRow.style.display = 'none'; }
    }
    else
    {  // Show //
        if (tufFWBuildRow) { tufFWBuildRow.style.display = ''; }
    }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Apr-02] **/
/**----------------------------------------**/
function ToggleEmailDependents (isEmailNotifyChecked)
{
   let emailFormat = document.getElementById('emailFormat');
   let secondaryEmail = document.getElementById('secondaryEmail');

   if (isEmailNotifyChecked)
   {
       emailFormat.disabled = false;
       emailFormat.style.opacity = '1';
       secondaryEmail.disabled = false;
       SetStatusForGUI ('emailNotificationsStatus', 'ENABLED');
   }
   else
   {
       emailFormat.disabled = true;
       emailFormat.style.opacity = '0.5';
       secondaryEmail.disabled = true;
       SetStatusForGUI ('emailNotificationsStatus', 'DISABLED');
   }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-30] **/
/**----------------------------------------**/
function SetUpEmailNotificationFields()
{
    let emailFormat = document.getElementById('emailFormat');
    let secondaryEmail = document.getElementById('secondaryEmail');
    let emailNotificationsEnabled = document.getElementById('emailNotificationsEnabled');
    let emailSourceText = document.getElementById('emailSourceText');
    let profileReady = isEMailConfigReady;

    // An older helper reports readiness without identifying the source. //
    if (profileReady === null && typeof isEMailConfigEnabledInAMTM === 'boolean')
    {
        profileReady = isEMailConfigEnabledInAMTM;
    }

    // The profile can be ready even when notifications are disabled. //
    if (emailSourceText && profileReady !== null)
    {
        emailSourceText.textContent = 'Source: ' + (emailConfigSource || 'unknown');

        if (profileReady)
        {
            SetStatusForGUI('emailProfileStatus', 'READY');
        }
        else
        {
            SetStatusForGUI('emailProfileStatus', 'NOT_READY');
        }
    }

    // A helper refresh after Save must not restore the old form values. //
    if (isFormSubmitting)
    {
        return;
    }

    if (emailFormat)
    { emailFormat.value = custom_settings.FW_New_Update_EMail_FormatType || 'HTML'; }

    // If not yet set show a blank field instead of 'TBD' //
    if (secondaryEmail)
    {
        if (custom_settings.FW_New_Update_EMail_CC_Address === null ||
            custom_settings.FW_New_Update_EMail_CC_Address === 'TBD' ||
            typeof custom_settings.FW_New_Update_EMail_CC_Address === 'undefined')
        { secondaryEmail.value = ''; }
        else
        { secondaryEmail.value = custom_settings.FW_New_Update_EMail_CC_Address; }
    }

    if (emailNotificationsEnabled && emailFormat && secondaryEmail)
    {
        if (profileReady &&
            custom_settings.hasOwnProperty('FW_New_Update_EMail_Notification'))
        {
            emailNotificationsEnabled.disabled = false;
            emailNotificationsEnabled.checked = (custom_settings.FW_New_Update_EMail_Notification === 'ENABLED');
            ToggleEmailDependents (emailNotificationsEnabled.checked);
        }
        else
        {
            emailNotificationsEnabled.disabled = true;
            emailNotificationsEnabled.checked = false;
            ToggleEmailDependents (false);
        }
    }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-07] **/
/**----------------------------------------**/
var loginPswdCheckStatus = 6;
var loginPswdCheckMsgStr = 'UNKNOWN';
let loginPswdHint = '';
const loginPswdStatHintMsg = 'Login password for user:<br><b>LoginUSER</b></br>PswdSTATUS';
const loginPswdVerifiedMsg = 'Status:<br>Login was succcessful.</br>Password is <b>verified</b>.';
const loginPswdUnverifiedH = 'Status:<br>Password is <b>not</b> verified.</br>';
const loginPswdInvalidHint = 'Status:<br>Login attempt FAILED.</br>Password is <b>INVALID</b>.';
const loginPswdInvalidMsge = 'Login attempt FAILED. The password string is INVALID.\nPlease correct value and try again.';

const emailNotifyHint =
    'Use <b>ad</b> then <b>es</b> in the MerlinAU SSH menu to configure ' +
    'or test email. A native profile takes priority over existing amtm settings. ' +
    'Ready means the settings loaded. Send a test email to confirm delivery.';

const autoBackupsHint = 'The Automatic Backups option requires the BACKUPMON script to be installed on the router.';

const addonAutoUpdatesHint = 'The daily schedule for automatic updates of MerlinAU is always configured to be 15 minutes *before* the scheduled time for automatic F/W Update checks.';

let FWUpdateDirZIPHint = "This is the base directory path where the subdirectory <br><b>MerlinAU.d/[RouterID]_firmware</b></br> will be located to download and store the new firmware update files.<br>Default base path:</br><b>DefaultPATH</b>";

const FWUpdateDirLOGHint = 'This is the base directory path where the subdirectory <br><b>MerlinAU.d/logs</b></br> will be located to store the log files of the firmware update process.';

const FWUpdateScheduleHint = 'Option to configure the days and time when automatic F/W update checks will be run.'

const betaToReleaseHint = 'Enabling this option allows the F/W update process to detect an installed Beta version and proceed to update to the latest production release version.';

const allowVPNAccessHint = 'Enabling this option allows Tailscale and ZeroTier VPN services (if installed) to remain active during the firmware update process. This may be needed when doing a firmware update to a router while connected remotely via a VPN.';

const ROG_BuildTypeMsg = 'The ROG build type preference will apply only if a compatible ROG firmware image is available. Otherwise, the Pure Non-ROG build will be used instead.';

const TUF_BuildTypeMsg = 'The TUF build type preference will apply only if a compatible TUF firmware image is available. Otherwise, the Pure Non-TUF build will be used instead.';

const changelogCheckHint = 'Enable verification check to look out for high-risk phrases in the F/W update changelog.';

const approveChangelogHint ='Approve F/W update with changelog containing high-risk phrases.';
const approveChangelogMsge = 'High-risk phrases were found in the latest F/W changelog. Are you sure you want to approve this changelog and allow the F/W update to proceed?';

const blockChangelogHint = 'Block F/W update with changelog containing high-risk phrases.';
const blockChangelogMsge = 'High-risk phrases were found in the latest F/W changelog. Are you sure you want to block this changelog and *not* allow the F/W update to proceed?';

function ShowHintMsg (formField)
{
   let theHintMsg;
   switch (formField.name)
   {
       case 'FW_UPDATE_ZIPDIR':
           theHintMsg = FWUpdateDirZIPHint;
           break;
       case 'FW_UPDATE_LOGDIR':
           theHintMsg = FWUpdateDirLOGHint;
           break;
       case 'FW_UPDATE_SCHED':
           theHintMsg = FWUpdateScheduleHint;
           break;
       case 'ROG_BUILDTYPE':
           theHintMsg = ROG_BuildTypeMsg;
           break;
       case 'TUF_BUILDTYPE':
           theHintMsg = TUF_BuildTypeMsg;
           break;
       case 'LOGIN_PASSWD':
           theHintMsg = loginPswdHint;
           break;
       case 'CHANGELOG_CHECK':
           theHintMsg = changelogCheckHint;
           break;
       case 'BETA_TO_RELEASE':
           theHintMsg = betaToReleaseHint;
           break;
       case 'ALLOW_VPN_ACCESS':
           theHintMsg = allowVPNAccessHint;
           break;
       case 'AUTOMATIC_BACKUPS':
           theHintMsg = autoBackupsHint;
           break;
       case 'ADDON_AUTO_UPDATES':
           theHintMsg = addonAutoUpdatesHint;
           break;
       case 'EMAIL_NOTIFICATION':
           theHintMsg = emailNotifyHint;
           break;
       default:
           theHintMsg = '';
           break;
   }
   if (theHintMsg.length > 0)
   {
       $(formField)[0].onmouseout = nd;
       return overlib(theHintMsg,0,0);
   }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jun-01] **/
/**----------------------------------------**/
function GetLoginPswdCheckStatus()
{
    $.ajax({
        url: '/ext/MerlinAU/pswdCheckStatus.js',
        dataType: 'script',
        timeout: 5000,
        error: function(xhr){
            setTimeout(GetLoginPswdCheckStatus,1000);
        },
        success: function()
        {
            // Skip during form submission //
            if (isFormSubmitting) { return ; }
            let pswdStatusHint0, pswdStatusHint1;
            let passwordFailed = false, pswdStatusText;
            let pswdUnverified = false, pswdVerified = false;

            switch (loginPswdCheckStatus)
            {
                case 0: //Empty String//
                case 1: //No Access//
                case 2: //Unchanged//
                    pswdStatusText = 'Status:\n' + loginPswdCheckMsgStr;
                    pswdStatusHint1 = 'Status:<br>' + loginPswdCheckMsgStr + '</br>';
                    break;
                case 4: //Verified//
                    pswdVerified = true;
                    pswdStatusText = 'Status:\n' + loginPswdCheckMsgStr;
                    pswdStatusHint0 = loginPswdVerifiedMsg;
                    pswdStatusHint1 = loginPswdVerifiedMsg;
                    loginPassword.pswdVerified = true;
                    loginPassword.pswdUnverified = false;
                    break;
                case 3: //Unverified//
                    pswdUnverified = true;
                    pswdStatusText = 'Status:\n' + loginPswdCheckMsgStr;
                    pswdStatusHint0 = loginPswdUnverifiedH;
                    pswdStatusHint1 = loginPswdUnverifiedH;
                    loginPassword.pswdVerified = false;
                    loginPassword.pswdUnverified = true;
                    break;
                case 5: //Failure//
                    passwordFailed = true;
                    pswdStatusText = 'Status:\n' + loginPswdCheckMsgStr;
                    pswdStatusHint0 = loginPswdInvalidHint;
                    pswdStatusHint1 = loginPswdInvalidHint;
                    loginPassword.pswdInvalid = true;
                    loginPassword.pswdFocus = true;
                    break;
                case 6: //Unknown//
                    pswdStatusText = 'Status:\n' + loginPswdCheckMsgStr;
                    pswdStatusHint1 = 'Status:<br>UNKNOWN<br>';
                    break;
                default: //IGNORE//
                    pswdStatusHint1 = '';
                    break;
            }

            document.getElementById('LoginPswdStatusText').textContent = pswdStatusText;
            showhide('LoginPswdStatusText',true);
            // Rebuild the base hint fresh EACH time (so PswdSTATUS always exists) //
            let loginUserStr = document.getElementById('http_username')?.value.trim() || 'admin';
            let baseHint = loginPswdStatHintMsg.replace(/LoginUSER/, loginUserStr);
            loginPswdHint = baseHint.replace(/PswdSTATUS/, pswdStatusHint1);

            pswdField = document.getElementById('routerPassword');
            if (passwordFailed || pswdVerified || pswdUnverified)
            {
                if (passwordFailed)
                {   /** Set focus and red box ONLY when INVALID **/
                    alert(`**ERROR**\n${loginPswdInvalidMsge}`);
                    pswdField.focus();
                    $(pswdField).addClass('Invalid');
                }
                /** Show tooltip message for ALL 3 statuses **/
                $(pswdField).on('mouseover',function(){return overlib(pswdStatusHint0,0,0);});
                $(pswdField)[0].onmouseout = nd;
            }
            else
            {
                $(pswdField).removeClass('Invalid');
                $(pswdField).off('mouseover');
            }
            return;
        }
    });
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-21] **/
/**----------------------------------------**/
function ApproveChangelog()
{
   console.log("Approving Changelog...");

   document.form.action_script.value = 'start_MerlinAUapprovechangelog';
   document.form.action_wait.value = 10;
   showLoading();
   document.form.submit();
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-21] **/
/**----------------------------------------**/
function BlockChangelog()
{
    console.log("Blocking Changelog...");

    document.form.action_script.value = 'start_MerlinAUblockchangelog';
    document.form.action_wait.value = 10;
    showLoading();
    document.form.submit();
}

/**------------------------------------------**/
/** Modified by ExtremeFiretop [2025-May-18] **/
/**------------------------------------------**/
function InitializeFields()
{
    console.log("Initializing fields...");
    let changelogCheckEnabled = document.getElementById('changelogCheckEnabled');
    let fwNotificationsDate = document.getElementById('fwNotificationsDate');
    let routerPassword = document.getElementById('routerPassword');
    let usernameElem = document.getElementById('http_username');
    let loginUsername = 'admin';
    let fwUpdatePostponement = document.getElementById('fwUpdatePostponement');
    let autobackupEnabled = document.getElementById('autobackupEnabled');
    let rogFWBuildType = document.getElementById('rogFWBuildType');
    let tuffFWBuildType = document.getElementById('tuffFWBuildType');
    let tailscaleVPNEnabled = document.getElementById('tailscaleVPNEnabled');
    let script_AutoUpdate_Check = document.getElementById('Script_AutoUpdate_Check');
    let betaToReleaseUpdatesEnabled = document.getElementById('betaToReleaseUpdatesEnabled');
    let fwUpdateZIPdirectory = document.getElementById('fwUpdateZIPDirectory');
    let fwUpdateLOGdirectory = document.getElementById('fwUpdateLOGDirectory');

    // Instead of reading from firmware_check_enable, read from the custom_settings //
    let storedFwUpdateEnabled = custom_settings.FW_Update_Check || 'DISABLED'; 
    // fallback to 'DISABLED' if custom_settings.FW_Update_Check is missing //

    $('#KeepConfigFile').prop('checked',false);
    $('#ForceScriptUpdateCheck').prop('checked',false);
    $('#BypassPostponedDays').prop('checked',false);
    $('#RunLoginTestOnSave').prop('checked',false);

    let FW_AutoUpdate_Check = document.getElementById('FW_AutoUpdate_Check');
    let fwUpdateCheckStatus = document.getElementById('fwUpdateCheckStatus');

    // Set the checkbox state based on "ENABLED" vs. "DISABLED" vs. "TBD"
    if (FW_AutoUpdate_Check)
    { FW_AutoUpdate_Check.checked = (storedFwUpdateEnabled === 'ENABLED'); }

    // Update the Firmware Status display //
    if (fwUpdateCheckStatus)
    {  // Pass the raw string ('ENABLED', 'DISABLED', or 'TBD') //
       SetStatusForGUI('fwUpdateCheckStatus', storedFwUpdateEnabled);
    }

    // Safe value assignments //
    if (custom_settings)
    {
        if (routerPassword)
        {
           if (custom_settings.routerPassword === 'TBD')
           { routerPassword.value = ''; }
           else
           { routerPassword.value = custom_settings.routerPassword; }
        }
        loginUsername = usernameElem ? usernameElem.value.trim() : 'admin';
        loginPswdHint = loginPswdStatHintMsg.replace (/LoginUSER/, loginUsername);

        if (fwUpdatePostponement)
        {
            fwPosptonedDaysLabel = document.getElementById('fwUpdatePostponementLabel');
            fwPosptonedDaysLabel.textContent = fwPostponedDays.LabelText();
            fwUpdatePostponement.value = custom_settings.FW_New_Update_Postponement_Days || '15'; 
        }

        let fwUpdateRawCronSchedule = custom_settings.FW_New_Update_Cron_Job_Schedule || 'TBD';
        FWConvertCronScheduleToWebUISettings (fwUpdateRawCronSchedule);

        SetUpEmailNotificationFields();

        if (rogFWBuildType)
        { rogFWBuildType.value = custom_settings.ROGBuild || 'ROG'; }

        if (tuffFWBuildType)
        { tuffFWBuildType.value = custom_settings.TUFBuild || 'TUF'; }

        if (changelogCheckEnabled)
        { changelogCheckEnabled.checked = (custom_settings.CheckChangeLog === 'ENABLED'); }

        if (autobackupEnabled)
        {
            if (custom_settings.hasOwnProperty('FW_Auto_Backupmon'))
            {
                // If the setting exists, enable the checkbox and set its state //
                SetCheckboxDisabledById('autobackupEnabled', false);
                autobackupEnabled.checked = (custom_settings.FW_Auto_Backupmon === 'ENABLED');
            }
            else
            {
                // If the setting is missing, disable and gray out the checkbox //
                SetCheckboxDisabledById('autobackupEnabled', true);
                autobackupEnabled.checked = false; // Optionally uncheck //

            }
        }

        if (tailscaleVPNEnabled)
        { tailscaleVPNEnabled.checked = (custom_settings.Allow_Updates_OverVPN === 'ENABLED'); }

        if (script_AutoUpdate_Check)
        {
            script_AutoUpdate_Check.checked = (custom_settings.Allow_Script_Auto_Update === 'ENABLED');
            UpdateForceScriptCheckboxState(script_AutoUpdate_Check && script_AutoUpdate_Check.checked);
        }

        if (betaToReleaseUpdatesEnabled)
        { betaToReleaseUpdatesEnabled.checked = (custom_settings.FW_Allow_Beta_Production_Up === 'ENABLED'); }

        if (fwUpdateZIPdirectory !== null && typeof fwUpdateZIPdirectory !== 'undefined')
        { fwUpdateZIPdirectory.value = custom_settings.FW_New_Update_ZIP_Directory_Path || ''; }

        if (fwUpdateLOGdirectory !== null && typeof fwUpdateLOGdirectory !== 'undefined')
        { fwUpdateLOGdirectory.value = custom_settings.FW_New_Update_LOG_Directory_Path || ''; }

        // Update Settings Status Table //
        SetStatusForGUI('changelogCheckStatus', custom_settings.CheckChangeLog);
        SetStatusForGUI('betaToReleaseUpdatesStatus', custom_settings.FW_Allow_Beta_Production_Up);
        SetStatusForGUI('tailscaleVPNAccessStatus', custom_settings.Allow_Updates_OverVPN);
        SetStatusForGUI('autoUpdatesScriptEnabledStatus', custom_settings.Allow_Script_Auto_Update);
        SetStatusForGUI('autobackupEnabledStatus', custom_settings.FW_Auto_Backupmon);

        // Handle fwNotificationsDate as a date //
        let notifyFullDateStr, notifyDateTimeStr;
        if (fwNotificationsDate && custom_settings.FW_New_Update_Notifications_Date)
        {
            notifyFullDateStr = custom_settings.FW_New_Update_Notifications_Date;
            if (notifyFullDateStr.includes('_'))
            {
                notifyDateTimeStr = notifyFullDateStr.split ('_');
                notifyFullDateStr = notifyDateTimeStr[0] + ' ' + notifyDateTimeStr[1];
            }
            fwNotificationsDate.innerHTML = InvYLWct + notifyFullDateStr + InvCLEAR;
        }
        else if (fwNotificationsDate)
        { fwNotificationsDate.innerHTML = InvYLWct + "TBD" + InvCLEAR; }

        // **Handle fwUpdateEstimatedRunDate Separately**
        var fwUpdateEstimatedRunDateElement = document.getElementById('fwUpdateEstimatedRunDate');

        // **Handle fwUpdateAvailable with Version Comparison**
        var fwUpdateAvailableElement = document.getElementById('fwUpdateAvailable');
        var fwVersionInstalledElement = document.getElementById('fwVersionInstalled');

        var isFwUpdateAvailable = false; // Initialize the flag //
        if (fwUpdateAvailableElement && fwVersionInstalledElement)
        {
            var fwUpdateAvailable = FW_NewUpdateVersAvailable;
            var fwVersionInstalled = fwVersionInstalledElement.textContent.trim();

            // Only apply beta/alpha/release weighting if Beta-to-Release Updates is enabled //
            var usePrereleaseRank =
                (custom_settings.FW_Allow_Beta_Production_Up === 'ENABLED');

            // Convert both to numeric forms //
            var verNumAvailable = FWVersionStrToNum(fwUpdateAvailable, usePrereleaseRank);
            var verNumInstalled = FWVersionStrToNum(fwVersionInstalled, usePrereleaseRank);

            // If verNumAvailable is 0, maybe treat as "NONE FOUND" //
            if (verNumAvailable === 0)
            {
                fwUpdateAvailableElement.innerHTML = InvYLWct + "NONE FOUND" + InvCLEAR;
                isFwUpdateAvailable = false;
            }
            else if (verNumAvailable > verNumInstalled)
            {   // Update available //
                fwUpdateAvailableElement.innerHTML = InvYLWct + fwUpdateAvailable + InvCLEAR;
                isFwUpdateAvailable = true;
            }
            else // No update //
            {
                fwUpdateAvailableElement.innerHTML = InvYLWct + "NONE FOUND" + InvCLEAR;
                isFwUpdateAvailable = false;
            }
        }
        else
        { console.error("Required elements for firmware version comparison not found."); }

        // **Update fwUpdateEstimatedRunDate Based on fwUpdateAvailable** //
        if (fwUpdateEstimatedRunDateElement)
        {
            if (isFwUpdateAvailable && fwUpdateAvailable !== '')
            { fwUpdateEstimatedRunDateElement.innerHTML = InvYLWct + fwUpdateEstimatedRunDate + InvCLEAR; }
            else
            { fwUpdateEstimatedRunDateElement.innerHTML = InvYLWct + "TBD" + InvCLEAR; }
        }

        // Handle Changelog Approval //
        var changelogApprovalElement = document.getElementById('changelogApproval');
        if (changelogApprovalElement)
        {   // Default to "Disabled" if missing //
            var approvalStatus = custom_settings.hasOwnProperty('FW_New_Update_Changelog_Approval') ? custom_settings.FW_New_Update_Changelog_Approval : "Disabled";
            SetStatusForGUI('changelogApproval', approvalStatus);
        }

        var approveChangelogCheck = document.getElementById('approveChangelogCheck');
        if (approveChangelogCheck)
        {   // "APPROVED" or "BLOCKED" //
            var isChangelogCheckEnabled = (custom_settings.CheckChangeLog === 'ENABLED');
            var approvalValue = custom_settings.FW_New_Update_Changelog_Approval;

            // If Changelog Check is disabled, also disable checkbox //
            if (!isChangelogCheckEnabled || !approvalValue || approvalValue === 'TBD')
            {
                SetCheckboxDisabledById('approveChangelogCheck', true);
                approveChangelogCheck.checked = false;
            }
            else
            {
                SetCheckboxDisabledById('approveChangelogCheck', false);
                if (approvalValue === 'APPROVED')
                { approveChangelogCheck.checked = true; }
                else
                { approveChangelogCheck.checked = false; }
            }
        }

        // **New Logic to Update "F/W Variant Detected" Based on "extendno"** //
        var extendnoElement = document.getElementById('extendno');
        var extendno = extendnoElement ? extendnoElement.value.trim() : '';

        var fwVariantDetectedElement = document.getElementById('fwVariantDetected');

        if (fwVariantDetectedElement)
        {   // Case-insensitive check for "gnuton" //
            if (/gnuton/i.test(extendno))
            { fwVariantDetectedElement.innerHTML = InvCYNct + "Gnuton" + InvCLEAR; }
            else
            { fwVariantDetectedElement.innerHTML = InvCYNct + "Merlin" + InvCLEAR; }
        }
        else
        { console.error("Element with id 'fwVariantDetected' not found."); }

        // Call the visibility handler //
        handleROGFWBuildTypeVisibility();
        updateTUFROGAvailText();
        console.log("Initializing was completed successfully.");
    }
    else
    { console.error("Custom settings NOT loaded."); }
}

// Tokenize input line string, respecting quoted substrings //
function Tokenize (inputStr)
{
    var regex = /(?:[^\s"']+|"[^"]*"|'[^']*')+/g;
    return inputStr.match(regex) || [];
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-07] **/
/**----------------------------------------**/
function GetConfigSettings()
{
    $.ajax({
        url: '/ext/MerlinAU/config.htm',
        dataType: 'text',
        error: function(xhr)
        {
            console.error("Failed to fetch config.htm:", xhr.statusText);
            setTimeout(GetConfigSettings, 1000);
        },
        success: function(data)
        {
            let keyName, keyValue;
            let tokenList, tokenStr;
            let configLines = data.split('\n');

            for (var jIndx = 0; jIndx < configLines.length; jIndx++)
            {
                if (configLines[jIndx].length === 0 ||
                    configLines[jIndx].match('^[ ]*#') !== null)
                { continue; }  //Skip comments & empty lines//

                tokenList = Tokenize (configLines[jIndx]);

                for (var kIndx = 0; kIndx < tokenList.length; kIndx++)
                {
                    tokenStr = tokenList[kIndx];

                    if (tokenStr.includes('='))
                    {
                        // Handle "key=value" pair format //
                        var splitIndex = tokenStr.indexOf('=');
                        keyName = tokenStr.substring(0, splitIndex).trim();
                        keyValue = tokenStr.substring(splitIndex + 1).trim();

                        // Remove surrounding single or double quotes if present //
                        if ((keyValue.startsWith('"') && keyValue.endsWith('"')) ||
                            (keyValue.startsWith("'") && keyValue.endsWith("'")))
                        { keyValue = keyValue.substring(1, keyValue.length - 1); }

                        AssignAjaxSetting(keyName, keyValue);
                    }
                    else
                    {
                        // Handle "key value" pair format //
                        keyName = tokenStr.trim();
                        keyValue = '';

                        // Ensure there's a next token for the value //
                        if (kIndx + 1 < tokenList.length)
                        {
                            keyValue = tokenList[kIndx + 1].trim();

                            // Remove surrounding single or double quotes if present //
                            if ((keyValue.startsWith('"') && keyValue.endsWith('"')) ||
                                (keyValue.startsWith("'") && keyValue.endsWith("'")))
                            { keyValue = keyValue.substring(1, keyValue.length - 1); }

                            AssignAjaxSetting(keyName, keyValue);
                            kIndx++; // Skip next token as it's already processed //
                        }
                        else
                        { console.warn(`No value found for keyName: ${keyName}`); }
                    }
                }
            }
            ConsoleLogDEBUG("AJAX Custom Settings Loaded:", ajax_custom_settings);

            // Merge both server and AJAX settings //
            custom_settings = Object.assign({}, shared_custom_settings, ajax_custom_settings);
            ConsoleLogDEBUG("Merged Custom Settings:", custom_settings);

            // Initialize fields with the merged settings //
            InitializeFields();
            GetExternalCheckResults();
            GetLoginPswdCheckStatus();
        }
    });
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-23] **/
/**----------------------------------------**/
// Helper function to assign settings based on key //
function AssignAjaxSetting (keyName, keyValue)
{
   // Normalize key to uppercase for case-insensitive comparison //
   var keyUpper = keyName.toUpperCase();

   switch (true)
   {
       case keyUpper === 'FW_NEW_UPDATE_POSTPONEMENT_DAYS':
           ajax_custom_settings.FW_New_Update_Postponement_Days = keyValue;
           break;

       // NOTE: Use for display purposes ONLY //
       case keyUpper === 'FW_NEW_UPDATE_EXPECTED_RUN_DATE':
           fwUpdateEstimatedRunDate = keyValue;
           break;

       case keyUpper === 'FW_NEW_UPDATE_EMAIL_NOTIFICATION':
           ajax_custom_settings.FW_New_Update_EMail_Notification = convertToStatus(keyValue);
           break;

       case keyUpper === 'FW_NEW_UPDATE_EMAIL_FORMATTYPE':
           ajax_custom_settings.FW_New_Update_EMail_FormatType = keyValue;
           break;

       case keyUpper === 'FW_NEW_UPDATE_ZIP_DIRECTORY_PATH':
           ajax_custom_settings.FW_New_Update_ZIP_Directory_Path = keyValue;
           break;

       case keyUpper === 'FW_NEW_UPDATE_LOG_DIRECTORY_PATH':
           ajax_custom_settings.FW_New_Update_LOG_Directory_Path = keyValue;
           break;

       case keyUpper === 'ALLOW_UPDATES_OVERVPN':
           ajax_custom_settings.Allow_Updates_OverVPN = convertToStatus(keyValue);
           break;

       case keyUpper === 'FW_NEW_UPDATE_NOTIFICATION_VERS':
           FW_NewUpdateVersAvailable = keyValue.trim();
           break;

       case keyUpper === 'FW_NEW_UPDATE_EMAIL_CC_ADDRESS':
           ajax_custom_settings.FW_New_Update_EMail_CC_Address = keyValue;
           break;

       case keyUpper === 'CHECKCHANGELOG':
           ajax_custom_settings.CheckChangeLog = convertToStatus(keyValue);
           break;

       case keyUpper === 'FW_UPDATE_CHECK':
           ajax_custom_settings.FW_Update_Check = convertToStatus(keyValue);
           break;

       case keyUpper === 'ALLOW_SCRIPT_AUTO_UPDATE':
           ajax_custom_settings.Allow_Script_Auto_Update = convertToStatus(keyValue);
           break;

       case keyUpper === 'FW_NEW_UPDATE_CHANGELOG_APPROVAL':
           ajax_custom_settings.FW_New_Update_Changelog_Approval = keyValue; // Store as-is for display
           break;

       case keyUpper === 'FW_ALLOW_BETA_PRODUCTION_UP':
           ajax_custom_settings.FW_Allow_Beta_Production_Up = convertToStatus(keyValue);
           break;

       case keyUpper === 'FW_AUTO_BACKUPMON':
           ajax_custom_settings.FW_Auto_Backupmon = convertToStatus(keyValue);
           break;

       case keyUpper === 'CREDENTIALS_BASE64':
           try
           {
               var decoded = atob(keyValue);
               var splitIndex = decoded.indexOf(':');
               var password = (splitIndex > 0) ? decoded.slice(splitIndex + 1) : '';
               ajax_custom_settings.routerPassword = password;
           }
           catch (e)
           {
               console.error("Error decoding credentials_base64:", e);
           }
           break;

       case keyUpper === 'ROGBUILD':
           ajax_custom_settings.ROGBuild = (keyValue === 'ENABLED') ? 'ROG' : 'Pure';
           break;

       case keyUpper === 'TUFBUILD':
           ajax_custom_settings.TUFBuild = (keyValue === 'ENABLED') ? 'TUF' : 'Pure';
           break;

       case keyUpper === 'FW_NEW_UPDATE_NOTIFICATION_DATE':
           ajax_custom_settings.FW_New_Update_Notifications_Date = keyValue;
           break;

       case keyUpper === 'FW_NEW_UPDATE_CRON_JOB_SCHEDULE':
           ajax_custom_settings.FW_New_Update_Cron_Job_Schedule = keyValue;
           break;

       // Additional AJAX settings can be handled here //

       default:
           // Optionally handle or log unknown settings //
           break;
   }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-21] **/
/**----------------------------------------**/
// Helper function to set status with color //
function SetStatusForGUI (elementId, statusValue)
{
    let element = document.getElementById(elementId);
    if (element)
    {
        switch (statusValue)
        {
            case 'ENABLED':
                element.innerHTML = InvGRNct + "Enabled" + InvCLEAR;
                break;
            case 'READY':
                element.innerHTML = InvGRNct + "Ready" + InvCLEAR;
                break;
            case 'NOT_READY':
                element.innerHTML = InvREDct + "Not ready" + InvCLEAR;
                break;
            case 'APPROVED':
                element.innerHTML = InvGRNct + "Approved" + InvCLEAR;
                break;
            case 'DISABLED':
                element.innerHTML = InvREDct + "Disabled" + InvCLEAR;
                break;
            case 'BLOCKED':
                element.innerHTML = InvREDct + "Blocked" + InvCLEAR;
                break;
            case 'TBD':
                element.innerHTML = InvYLWct + "TBD" + InvCLEAR;
                break;
            default:
                // Fallback if some unexpected string appears //
                element.innerHTML = InvREDct + "Disabled" + InvCLEAR;
                break;
        }
    }
}

function SetCurrentPage()
{
    /* Set the proper return pages */
    document.form.next_page.value = window.location.pathname.substring(1);
    document.form.current_page.value = window.location.pathname.substring(1);
}

function convertToStatus(value)
{
    if (typeof value === 'boolean') return value ? 'ENABLED' : 'DISABLED';
    if (typeof value === 'string')
    { return (value.toLowerCase() === 'true' || value.toLowerCase() === 'enabled') ? 'ENABLED' : 'DISABLED'; }
    return 'DISABLED';
}

/**-------------------------------------**/
/** Added by Martinski W. [2025-Jan-18] **/
/**-------------------------------------**/
function UpdateScriptVersion()
{
    var localVers = GetScriptVersion('local');
    var serverVers = GetScriptVersion('server');

    $('#headerTitle').text ('MerlinAU Dashboard v' + localVers);
    $('#footerTitle').text ('MerlinAU v' + localVers + ' by ExtremeFiretop & Martinski W.');
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-May-11] **/
/**----------------------------------------**/
function ShowScriptUpdateBanner()
{
   const localVers = GetScriptVersion('local');
   const updateNotice = document.getElementById('ScriptUpdateNotice');

   if (updateNotice === null ||
       typeof updateNotice === 'undefined' ||
       typeof isScriptUpdateAvailable === 'undefined')
   { return; }

   if (isScriptUpdateAvailable !== 'TBD' &&
       isScriptUpdateAvailable !== localVers)
   {
       updateNotice.innerHTML =
          InvREDct +
          'Script Update Available &rarr; v' + isScriptUpdateAvailable +
          InvCLEAR;

       updateNotice.style.cssText =
          'float:right;margin-left:auto;font-weight:bold;white-space:nowrap;';

       showhide('ScriptUpdateNotice',true);
   }
   else
   { showhide('ScriptUpdateNotice',false); }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jan-20] **/
/**----------------------------------------**/
function initial()
{
    isFormSubmitting = false;
    SetCurrentPage();
    LoadCustomSettings();
    GetConfigSettings();
    show_menu();
    UpdateScriptVersion();
    showhide('Script_AutoUpdate_SchedText',true);
    showhide('FW_AutoUpdate_CheckSchedText',true);

    // Debugging iframe behavior //
    var hiddenFrame = document.getElementById('hidden_frame');
    if (hiddenFrame)
    {
        hiddenFrame.onload = function()
        {
            console.log("Hidden frame loaded with server response.");
            if (pendingScriptUpdateGateCheck)
            {
                // Wait a moment to allow the backend logic to finish writing checkHelper.js //
                setTimeout(RunScriptUpdateFirmwareGateCheck, 1000);
            }
        };
        initializeCollapsibleSections();
    }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Mar-07] **/
/**----------------------------------------**/
function SaveCombinedConfig()
{
    // Reset containers per-save so stale values never leak forward //
    advanced_settings = {};

    // Clear the hidden field before saving //
    document.getElementById('amng_custom').value = '';

    /**========================**/
    /** ACTIONS CONFIG SECTION **/
    /**========================**/
    var passwordElem = document.getElementById('routerPassword');
    var usernameElem = document.getElementById('http_username');
    var usernameStr = usernameElem ? usernameElem.value.trim() : 'admin';

    if (usernameStr === null || usernameStr.length === 0)
    {
        console.error("HTTP Username is missing.");
        alert("HTTP Username is not set. Please contact your administrator.");
        return false;
    }
    if (!ValidatePasswordString(passwordElem, 'onSAVE'))
    {
        alert(`${validationErrorMsg}\n\n` + loginPassword.ErrorMsg());
        FocusInvalidFieldAfterAlert(passwordElem);
        return false;
    }

    let fwUpdatePostponement = document.form.fwUpdatePostponement;
    if (!ValidatePostponedDays(fwUpdatePostponement))
    {
        alert(`${validationErrorMsg}\n\n` + fwPostponedDays.ErrorMsg());
        FocusInvalidFieldAfterAlert(fwUpdatePostponement);
        return false;
    }

    let fwScheduleHOUR = document.form.fwScheduleHOUR;
    if (fwScheduleHOUR.disabled === false &&
        !ValidateFWUpdateTime(fwScheduleHOUR, 'HOUR'))
    {
        alert(`${validationErrorMsg}\n\n` + fwScheduleTime.ErrorMsg('HOUR'));
        FocusInvalidFieldAfterAlert(fwScheduleHOUR);
        return false;
    }

    let fwScheduleMINS = document.form.fwScheduleMINS;
    if (fwScheduleMINS.disabled === false &&
        !ValidateFWUpdateTime(fwScheduleMINS, 'MINS'))
    {
        alert(`${validationErrorMsg}\n\n` + fwScheduleTime.ErrorMsg('MINS'));
        FocusInvalidFieldAfterAlert(fwScheduleMINS);
        return false;
    }

    let fwScheduleXDAYS = document.form.fwScheduleXDAYS;
    if (document.getElementById('fwSchedBoxDAYSX').checked &&
        !ValidateFWUpdateXDays(fwScheduleXDAYS, 'DAYS'))
    {
        alert(`${validationErrorMsg}\n\n` + fwScheduleTime.ErrorMsg('DAYS'));
        FocusInvalidFieldAfterAlert(fwScheduleXDAYS);
        return false;
    }

    // F/W Update cron schedule //
    let fwUpdateRawCronSchedule = custom_settings.FW_New_Update_Cron_Job_Schedule;
    fwUpdateRawCronSchedule = FWConvertWebUISettingsToCronSchedule(fwUpdateRawCronSchedule);
    if (fwUpdateRawCronSchedule === null)
    {
        alert("Cannot read the saved firmware schedule. Reload the page. " +
              "If this continues, set the schedule in the MerlinAU SSH menu.");
        return false;
    }

    // Encode credentials in Base64 //
    var credentials = usernameStr + ':' + passwordElem.value;
    var encodedCredentials = btoa(credentials);

    // Build the Actions settings object //
    var action_settings =
    {
        credentials_base64: encodedCredentials,
        FW_New_Update_Cron_Job_Schedule: fwUpdateRawCronSchedule,
        FW_New_Update_Postponement_Days: document.getElementById('fwUpdatePostponement')?.value || '0',
        CheckChangeLog: document.getElementById('changelogCheckEnabled').checked ? 'ENABLED' : 'DISABLED',
        FW_Update_Check: document.getElementById('FW_AutoUpdate_Check').checked ? 'ENABLED' : 'DISABLED'
    };

    // Prefix Actions settings //
    var prefixedActionSettings = PrefixCustomSettings(action_settings, 'MerlinAU_');

    /**=========================**/
    /** ADVANCED CONFIG SECTION **/
    /**=========================**/
    // Email Notifications (only if enabled) //
    let emailFormat = document.getElementById('emailFormat');
    let secondaryEmail = document.getElementById('secondaryEmail');
    let emailNotificationsEnabled = document.getElementById('emailNotificationsEnabled');

    if (emailNotificationsEnabled && !emailNotificationsEnabled.disabled)
    {
        advanced_settings.FW_New_Update_EMail_Notification = emailNotificationsEnabled.checked ? 'ENABLED' : 'DISABLED';
    }
    if (emailFormat && !emailFormat.disabled)
    {
        advanced_settings.FW_New_Update_EMail_FormatType = emailFormat.value || 'HTML';
    }
    if (secondaryEmail && !secondaryEmail.disabled)
    {
        advanced_settings.FW_New_Update_EMail_CC_Address = secondaryEmail.value || 'TBD';
    }

    // F/W Update ZIP Directory //
    let fwUpdateZIPdirectory = document.getElementById('fwUpdateZIPDirectory');
    if (ValidateDirectoryPath(fwUpdateZIPdirectory, 'ZIP'))
    {
        advanced_settings.FW_New_Update_ZIP_Directory_Path = fwUpdateZIPdirectory.value;
    }
    else
    {
        alert(`${validationErrorMsg}\n\n` + fwUpdateDirPath.ErrorMsg('ZIP'));
        FocusInvalidFieldAfterAlert(fwUpdateZIPdirectory);
        return false;
    }

    // F/W Update LOG Directory //
    let fwUpdateLOGdirectory = document.getElementById('fwUpdateLOGDirectory');
    if (ValidateDirectoryPath(fwUpdateLOGdirectory, 'LOG'))
    {
        advanced_settings.FW_New_Update_LOG_Directory_Path = fwUpdateLOGdirectory.value;
    }
    else
    {
        alert(`${validationErrorMsg}\n\n` + fwUpdateDirPath.ErrorMsg('LOG'));
        FocusInvalidFieldAfterAlert(fwUpdateLOGdirectory);
        return false;
    }

    // Tailscale/ZeroTier VPN Access //
    let tailscaleVPNEnabled = document.getElementById('tailscaleVPNEnabled');
    if (tailscaleVPNEnabled && !tailscaleVPNEnabled.disabled)
    {
        advanced_settings.Allow_Updates_OverVPN = tailscaleVPNEnabled.checked ? 'ENABLED' : 'DISABLED';
    }

    // Automatic Script Updates //
    let script_AutoUpdate_Check = document.getElementById('Script_AutoUpdate_Check');
    if (script_AutoUpdate_Check && !script_AutoUpdate_Check.disabled)
    {
        advanced_settings.Allow_Script_Auto_Update = script_AutoUpdate_Check.checked ? 'ENABLED' : 'DISABLED';
    }

    // Beta-to-Release Updates //
    let betaToReleaseUpdatesEnabled = document.getElementById('betaToReleaseUpdatesEnabled');
    if (betaToReleaseUpdatesEnabled && !betaToReleaseUpdatesEnabled.disabled)
    {
        advanced_settings.FW_Allow_Beta_Production_Up = betaToReleaseUpdatesEnabled.checked ? 'ENABLED' : 'DISABLED';
    }

    // Automatic Backups //
    let autobackupEnabled = document.getElementById('autobackupEnabled');
    if (autobackupEnabled && !autobackupEnabled.disabled)
    {
        advanced_settings.FW_Auto_Backupmon = autobackupEnabled.checked ? 'ENABLED' : 'DISABLED';
    }

    // ROG/TUF F/W Build Types (if rows are visible) //
    let rogFWBuildRow = document.getElementById('rogFWBuildRow');
    let rogFWBuildType = document.getElementById('rogFWBuildType');
    if (rogFWBuildRow && rogFWBuildRow.style.display !== 'none' && rogFWBuildType)
    {
        advanced_settings.ROGBuild = (rogFWBuildType.value === 'ROG') ? 'ENABLED' : 'DISABLED';
    }
    let tufFWBuildRow = document.getElementById('tuffFWBuildRow');
    let tuffFWBuildType = document.getElementById('tuffFWBuildType');
    if (tufFWBuildRow && tufFWBuildRow.style.display !== 'none' && tuffFWBuildType)
    {
        advanced_settings.TUFBuild = (tuffFWBuildType.value === 'TUF') ? 'ENABLED' : 'DISABLED';
    }

    // Prefix Advanced settings //
    var prefixedAdvancedSettings = PrefixCustomSettings(advanced_settings, 'MerlinAU_');

    /**==============================**/
    /** MERGE SETTINGS & SUBMIT FORM **/
    /**==============================**/
    // Merge shared settings with prefixed Action and Advanced settings //
    var updatedSettings = Object.assign({}, shared_custom_settings, prefixedActionSettings, prefixedAdvancedSettings);
    ConsoleLogDEBUG("Combined Config Form submitted with settings:", updatedSettings);

    // Save merged settings to the hidden input field //
    document.getElementById('amng_custom').value = JSON.stringify(updatedSettings);

    // Action script is based on 'RunLoginTestOnSave' checkbox //
    let actionScriptValue;
    if (!document.getElementById('RunLoginTestOnSave').checked)
    { actionScriptValue = 'start_MerlinAUconfig'; }
    else
    { actionScriptValue = 'start_MerlinAUconfig_runLoginTest'; }
    document.form.action_script.value = actionScriptValue;
    document.form.action_wait.value = 10;

    showLoading();
    document.form.submit();
    isFormSubmitting = true;
    setTimeout(GetExternalCheckResults, 4000);
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jan-22] **/
/**----------------------------------------**/
function Uninstall()
{
   console.log("Uninstalling MerlinAU...");

   if (!confirm("Are you sure you want to completely uninstall MerlinAU?"))
   { return; }

   let actionScriptValue;
   let keepConfigFile = document.getElementById('KeepConfigFile');
   if (!keepConfigFile.checked)
   { actionScriptValue = 'start_MerlinAUuninstall'; }
   else
   { actionScriptValue = 'start_MerlinAUuninstall_keepConfig'; }

   document.form.action_script.value = actionScriptValue;
   document.form.action_wait.value = 10;
   showLoading();
   document.form.submit();
}

/**---------------------------------------**/
/** Added by ExtremeFiretop [2025-May-18] **/
/**---------------------------------------**/
function UpdateForceScriptCheckboxState (autoUpdatesEnabled)
{
    const forceCB = document.getElementById('ForceScriptUpdateCheck');
    if (!forceCB) { return; }
    forceCB.disabled = autoUpdatesEnabled;
    forceCB.style.opacity = autoUpdatesEnabled ? '0.5' : '1';
    // Clear "Force Script Update" if needed //
    if (autoUpdatesEnabled) { forceCB.checked = false; }
}

/**------------------------------------------**/
/** Modified by ExtremeFiretop [2025-May-18] **/
/**------------------------------------------**/
function UpdateMerlinAUScript()
{
    console.log("Initiating MerlinAU script update…");

    let actionScriptValue;
    const forceScriptUpdateCheck = document.getElementById('ForceScriptUpdateCheck');
    const autoUpdatesEnabled     = document.getElementById('Script_AutoUpdate_Check')?.checked;

    let confirmText;
    if (forceScriptUpdateCheck.checked)
    {   /* user explicitly wants to install right now */
        confirmText = "INSTALL UPDATE:\n" +
                      "Install the latest available MerlinAU script update now, " +
                      "even if the version is already current.\n\nContinue?";
    }
    else
    {   /* normal check – message depends on auto‑update setting */
        confirmText = "CHECK AND PROMPT:\n" +
                      "Check for a newer version of MerlinAU and prompt if found. " +
                      (autoUpdatesEnabled
                          ? "It DOES install update automatically!"
                          : "It does NOT install update automatically!") +
                      "\n\nContinue?";
    }

    if (!confirm(confirmText)) { return; }

    actionScriptValue = forceScriptUpdateCheck.checked
                        ? 'start_MerlinAUscrptupdate_force'
                        : 'start_MerlinAUscrptupdate';

    pendingScriptUpdateGateCheck = true;
    scriptUpdateGateTries = 0;
    isFormSubmitting = true;

    document.form.action_script.value = actionScriptValue;
    document.form.action_wait.value   = 10;
    showLoading();
    document.form.submit();
}

function ParseMerlinAUDate(dateText)
{
   if (dateText === null || typeof dateText === 'undefined')
   { return null; }

   let cleanText = String(dateText).trim();

   if (cleanText.length === 0 || cleanText === 'TBD')
   { return null; }

   cleanText = cleanText.replace('_', ' ');

   let dateMatch = cleanText.match(
      /^(\d{4})-(\d{2})-(\d{2})(?:[ T](\d{2}):(\d{2})(?::(\d{2}))?)?$/
   );

   if (dateMatch === null)
   { return null; }

   let yearNum = parseInt(dateMatch[1], 10);
   let monthNum = parseInt(dateMatch[2], 10) - 1;
   let dayNum = parseInt(dateMatch[3], 10);
   let hourNum = parseInt(dateMatch[4] || '0', 10);
   let minsNum = parseInt(dateMatch[5] || '0', 10);
   let secsNum = parseInt(dateMatch[6] || '0', 10);

   let parsedDate = new Date(
      yearNum,
      monthNum,
      dayNum,
      hourNum,
      minsNum,
      secsNum
   );

   if (isNaN(parsedDate.getTime()))
   { return null; }

   return parsedDate;
}

function IsFWPostponementExpired(postponedDays)
{
   if (postponedDays <= 0)
   { return true; }

   let estimatedRunDate = ParseMerlinAUDate(fwUpdateEstimatedRunDate);

   if (estimatedRunDate !== null)
   { return (estimatedRunDate.getTime() <= Date.now()); }

   let notifyDate = ParseMerlinAUDate(
      custom_settings.FW_New_Update_Notifications_Date
   );

   if (notifyDate === null)
   { return false; }

   notifyDate.setDate(notifyDate.getDate() + postponedDays);

   return (notifyDate.getTime() <= Date.now());
}

/**------------------------------------------**/
/** Modified by ExtremeFiretop [2026-Apr-27] **/
/**------------------------------------------**/
function CheckFirmwareUpdate()
{
   console.log("Initiating F/W Update Check...");

   let actionScriptValue;
   let bypassPostponedDays = document.getElementById('BypassPostponedDays');
   let isBypassPostponedDays =
       bypassPostponedDays ? bypassPostponedDays.checked : false;

   let fwVersionInstalled = GetInstalledFWVersionFromUI();
   let fwUpdateAvailable = FW_NewUpdateVersAvailable || '';

   let usePrereleaseRank =
       (custom_settings.FW_Allow_Beta_Production_Up === 'ENABLED');

   let verNumAvailable =
       FWVersionStrToNum(fwUpdateAvailable, usePrereleaseRank);

   let verNumInstalled =
       FWVersionStrToNum(fwVersionInstalled, usePrereleaseRank);

   let isFwUpdateAvailable =
       (verNumAvailable !== 0 && verNumAvailable > verNumInstalled);

   let fwUpdatePostponement =
       document.getElementById('fwUpdatePostponement');

   let postponedDaysValue = fwUpdatePostponement
       ? fwUpdatePostponement.value
       : custom_settings.FW_New_Update_Postponement_Days;

   let postponedDays = parseInt(postponedDaysValue || '0', 10);

   if (isNaN(postponedDays))
   { postponedDays = 0; }

   let hasPostponementConfigured = (postponedDays > 0);

   let isPostponementExpired =
       isFwUpdateAvailable &&
       hasPostponementConfigured &&
       IsFWPostponementExpired(postponedDays);

   let mayFlashNow =
       isBypassPostponedDays ||
       !hasPostponementConfigured ||
       isPostponementExpired;

   if (!isBypassPostponedDays)
   {
       actionScriptValue = 'start_MerlinAUcheckfwupdate';

       if (mayFlashNow)
       {
           if (!confirm(
               "NOTE:\n" +
               "This update check may start the firmware flash NOW!\n\n" +
               "This means logging you out of the WebUI automatically and rebooting the router.\n\n" +
               "Continue to check for firmware updates now?"
           ))
           { return; }
       }
       else
       {
           if (!confirm(
               "NOTE:\n" +
               "This update check will respect your configured postponement setting. " +
               "If a firmware update is found or already detected, it will not " +
               "be flashed until the postponement period has expired.\n\n" +
               "Continue to check for firmware updates now?"
           ))
           { return; }
       }
   }
   else
   {
       actionScriptValue = 'start_MerlinAUcheckfwupdate_bypassDays';

       if (!confirm(
           "NOTE:\n" +
           "Bypassing postponed days may start the firmware update flash NOW!\n\n" +
           "This means logging you out of the WebUI automatically and rebooting the router.\n\n" +
           "Continue to check for firmware updates now?"
       ))
       { return; }
   }

   document.form.action_script.value = actionScriptValue;
   document.form.action_wait.value = mayFlashNow ? 180 : 30;

   ConsoleLogDEBUG(
       "F/W Update Check action_wait:",
       document.form.action_wait.value
   );

   showLoading();
   document.form.submit();
}

// Get first non-empty value from a list of element IDs //
function GetFirstNonEmptyValue(elemIDs)
{
    for (var indx = 0; indx < elemIDs.length; indx++)
    {
        var elem = document.getElementById(elemIDs[indx]);
        if (elem)
        {
            var value = elem.value.trim();
            if (value.length > 0) { return value; }
        }
    }
    return '';
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jan-05] **/
/**----------------------------------------**/
// Function to format and display the Router IDs //
function FormatRouterIDs()
{
    let MODEL_ID = GetFirstNonEmptyValue(modelKeys);
    let PRODUCT_ID = GetFirstNonEmptyValue(productKeys);

    // Convert to uppercase for comparison //
    var MODEL_ID_UPPER = MODEL_ID.toUpperCase();

    // Determine FW_RouterModelID based on comparison //
    var FW_RouterModelID = "";
    if (PRODUCT_ID === MODEL_ID_UPPER)
    { FW_RouterModelID = InvCYNct + PRODUCT_ID + InvCLEAR; }
    else
    { FW_RouterModelID = InvCYNct + PRODUCT_ID + ' / ' + MODEL_ID + InvCLEAR; }

    var productModelCell = document.getElementById('firmwareProductModelID');
    if (productModelCell)
    { productModelCell.innerHTML = FW_RouterModelID; }

    // Update the consolidated 'firmver' hidden input //
    var firmverInput = document.getElementById('firmver');
    if (firmverInput)
    {  // Optionally strip HTML tags //
       firmverInput.value = stripHTML(FW_RouterModelID);
    }
}

// Optional: Function to strip HTML tags from a string (to store plain text in hidden input)
function stripHTML(html)
{
    var tmp = document.createElement("DIV");
    tmp.innerHTML = html;
    return tmp.textContent || tmp.innerText || "";
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Jan-05] **/
/**----------------------------------------**/
// Function to format the Firmware Version Installed //
function FormatFirmwareVersion()
{
    var fwVersionElement = document.getElementById('fwVersionInstalled');
    if (fwVersionElement)
    {
        var version = fwVersionElement.textContent.trim();
        var parts = version.split('.');
        if (parts.length >= 4)
        {
            // Combine the first four parts without dots
            var firstPart = parts.slice(0, 4).join('');
            // Combine the remaining parts with dots
            var remainingParts = parts.slice(4).join('.');
            // Construct the formatted version
            var formattedVersion = firstPart + '.' + remainingParts;
            // Update the table cell with the formatted version
            fwVersionElement.innerHTML = InvCYNct + formattedVersion + InvCLEAR;
        }
        else
        { console.warn("Unexpected firmware version format:", version); }
    }
    else
    { console.error("Element with id 'fwVersionInstalled' not found."); }
}

// Modify the existing DOMContentLoaded event listener to include the new function
document.addEventListener("DOMContentLoaded", function()
{
    FormatRouterIDs();
    FormatFirmwareVersion();
});

function updateTUFROGAvailText()
{
    // ROG build //
    let rogSelect = document.getElementById('rogFWBuildType');
    let rogMsgSpan = document.getElementById('rogFWBuildTypeAvailMsg');
    if (rogSelect && rogMsgSpan)
    {
        if (rogSelect.value === 'ROG')
        { rogMsgSpan.style.display = 'inline-block'; }
        else
        { rogMsgSpan.style.display = 'none'; }
    }

    // TUF build //
    let tufSelect = document.getElementById('tuffFWBuildType');
    let tufMsgSpan = document.getElementById('tuffFWBuildTypeAvailMsg');
    if (tufSelect && tufMsgSpan)
    {
        if (tufSelect.value === 'TUF')
        { tufMsgSpan.style.display = 'inline-block'; }
        else
        { tufMsgSpan.style.display = 'none'; }
    }
}

/**----------------------------------------**/
/** Modified by Martinski W. [2025-Feb-18] **/
/**----------------------------------------**/
function handleTUFROGChange (selectElem)
{
    if (selectElem.id === 'rogFWBuildType')
    {
        let rogMsgSpan = document.getElementById('rogFWBuildTypeAvailMsg');
        if (selectElem.value === 'ROG')
        {
            alert(ROG_BuildTypeMsg);
            rogMsgSpan.style.display = 'inline-block';
        }
        else
        { rogMsgSpan.style.display = 'none'; }
    }
    else if (selectElem.id === 'tuffFWBuildType')
    {
        let tufMsgSpan = document.getElementById('tuffFWBuildTypeAvailMsg');
        if (selectElem.value === 'TUF')
        {
            alert(TUF_BuildTypeMsg);
            tufMsgSpan.style.display = 'inline-block';
        }
        else
        { tufMsgSpan.style.display = 'none'; }
    }
}

function initializeCollapsibleSections()
{
    if (typeof jQuery !== 'undefined')
    {
        $('.collapsible-jquery').each(function()
        {
            // Ensure sections are expanded by default //
            $(this).addClass('active');  // Add 'active' class to indicate expanded state
            $(this).next('tbody').show();  // Make sure content is visible

            // Add a cursor pointer for better UX
            $(this).css('cursor', 'pointer');

            // Toggle logic on click
            $(this).on('click', function() {
                $(this).toggleClass('active');
                $(this).next('tbody').slideToggle();
            });
        });
    }
    else
    { console.error("jQuery is not loaded. Collapsible sections will not work."); }
}
</script>
</head>
<body onload="initial();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>

<form method="post" name="form" action="start_apply.htm" target="hidden_frame">
<input type="hidden" name="action_script" value="start_MerlinAUconfig" />
<input type="hidden" name="current_page" value="" />
<input type="hidden" name="next_page" value="" />
<input type="hidden" name="modified" value="0" />
<input type="hidden" name="action_mode" value="apply" />
<input type="hidden" name="action_wait" value="90" />
<input type="hidden" name="first_time" value="">
<input type="hidden" id="http_username" value="<% nvram_get("http_username"); %>" />
<input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>" />
<!-- Consolidated firmver input -->
<input type="hidden" name="extendno" id="extendno" value="<% nvram_get("extendno"); %>" />
<input type="hidden" name="firmver" id="firmver" value="<% nvram_get('firmver'); %>.<% nvram_get('buildno'); %>.<% nvram_get('extendno'); %>" />
<input type="hidden" id="nvram_odmpid" value="<% nvram_get("odmpid"); %>" />
<input type="hidden" id="nvram_wps_modelnum" value="<% nvram_get("wps_modelnum"); %>" />
<input type="hidden" id="nvram_model" value="<% nvram_get("model"); %>" />
<input type="hidden" id="nvram_build_name" value="<% nvram_get("build_name"); %>" />
<input type="hidden" id="nvram_productid" value="<% nvram_get("productid"); %>" />
<input type="hidden" name="amng_custom" id="amng_custom" value="" />

<table class="content" cellpadding="0" cellspacing="0" style="margin:0 auto;">
<tr>
<td width="17">&nbsp;</td>
<td width="202" valign="top">
   <div id="mainMenu"></div>
   <div id="subMenu"></div>
</td>
<td valign="top">
<div id="tabMenu" class="submenuBlock"></div>

<table width="98%" border="0" cellpadding="0" cellspacing="0">
<tr>
<td valign="top">
<table width="760px" cellpadding="4" cellspacing="0" class="FormTitle" style="height: 1169px;">
<tbody>
<tr style="background-color:#4D595D;">
<td valign="top">
<div class="formfonttitle" id="headerTitle" style="text-align:center;">MerlinAU</div>
<div class="merlinDivider"></div>
<div class="formfontdesc">This is the MerlinAU add-on integrated into the router WebUI
<span style="margin-left:8px;" id="WikiURL">[
   <a style="font-weight:bolder; text-decoration:underline; cursor:pointer;"
      href="https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/wiki"
      title="Go to MerlinAU Wiki page" target="_blank">Wiki</a> ]
</span>
<span id="ScriptUpdateNotice"></span>
</div>
<div style="line-height:10px;">&nbsp;</div>

<!-- Parent Table to Arrange Firmware and Settings Status Side by Side -->
<table width="100%" cellpadding="0" cellspacing="0" style="border: none; background-color: transparent;">
<tr>
<!-- Firmware Status Column -->
<td valign="top" width="57%" style="padding-right: 5px;">
<!-- Firmware Status Section -->
<table width="100%" cellpadding="4" cellspacing="0" class="FormTable">
<thead class="collapsible-jquery" id="firmwareStatusSection">
   <tr>
      <!-- Adjust colspan to match the number of internal tables -->
      <td colspan="2">Firmware Status (click to expand/collapse)</td>
   </tr>
</thead>
<tbody>
<tr>
<!-- First internal table in the first column -->
<td style="vertical-align: top; width: 50%;">
<table style="margin: 0; text-align: left; width: 100%; border: none;">
<tr>
   <td style="padding: 4px; width: 165px;"><strong>F/W Product/Model ID:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="firmwareProductModelID"></td>
</tr>
<tr>
   <td style="padding: 4px; width: 165px;"><strong>F/W Variant Detected:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwVariantDetected">Unknown</td>
</tr>
<tr>
   <td style="padding: 4px; width: 165px;"><strong>F/W Version Installed:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwVersionInstalled">
      <% nvram_get("firmver"); %>.<% nvram_get("buildno"); %>.<% nvram_get("extendno"); %>
   </td>
</tr>
<tr>
   <td style="padding: 4px; width: 165px;"><strong>F/W Update Available:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwUpdateAvailable">NONE FOUND</td>
</tr>
<tr>
   <td style="padding: 4px; width: 165px;"><strong>Estimated Update Time:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwUpdateEstimatedRunDate">TBD</td>
</tr>
<tr>
   <td style="padding: 4px; width: 165px;"><strong>Last Notification Date:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwNotificationsDate">TBD</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Changelog Approval:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="changelogApproval">Disabled</td>
</tr>
</table></td></tr></tbody></table></td>

<!-- Settings Status Column -->
<td valign="top" width="43%" style="padding-left: 5px;">
<!-- Settings Status Section -->
<table width="100%" cellpadding="4" cellspacing="0" class="FormTable">
<thead class="collapsible-jquery" id="settingsStatusSection">
   <tr>
      <!-- Adjust colspan to match the number of internal tables -->
      <td colspan="2">Settings Status (click to expand/collapse)</td>
   </tr>
</thead>
<tbody>
<tr>
<!-- Second internal table in the second column -->
<td style="vertical-align: top; width: 50%;">
<table style="margin: 0; text-align: left; width: 100%; border: none;">
<tr>
   <td style="padding: 4px; width: 165px;"><strong>F/W Update Check:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="fwUpdateCheckStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Changelog Check:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="changelogCheckStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Beta-to-Release Updates:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="betaToReleaseUpdatesStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Tailscale VPN Access:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="tailscaleVPNAccessStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Automatic Backups:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="autobackupEnabledStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Auto-Updates for MerlinAU:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="autoUpdatesScriptEnabledStatus">Disabled</td>
</tr>
<tr>
   <td style="padding: 4px; width: 180px;"><strong>Email Notifications:</strong></td>
   <td style="padding: 4px; font-weight: bolder;" id="emailNotificationsStatus">Disabled</td>
</tr>
</table></td></tr></tbody></table></td></tr></table>

<div style="line-height:10px;">&nbsp;</div>

<!-- Actions Section -->
<table width="100%" cellpadding="4" cellspacing="0" class="FormTable">
<thead class="collapsible-jquery" id="actionsSection">
   <tr><td colspan="2">Actions (click to expand/collapse)</td></tr>
</thead>
<tbody><tr><td colspan="2">
<div style="text-align: center; margin-top: 3px;">
<table width="100%" border="0" cellpadding="10" cellspacing="0" style="table-layout: fixed; border-collapse: collapse; background-color: transparent;">
<colgroup>
   <col style="width: 25%;" />
   <col style="width: 25%;" />
   <col style="width: 25%;" />
   <col style="width: 25%;" />
</colgroup>
<tr>
<td style="text-align: right; border: none;">
   <input type="submit" id="FWUpdateCheckButton" onclick="CheckFirmwareUpdate();
    return false;" value="F/W Update Check" class="button_gen savebutton" name="button">
   <br>
   <label style="color:#FFCC00; margin-top: 5px; margin-bottom:8px">
   <input type="checkbox" checked="" id="BypassPostponedDays" name="BypassPostponedDays"
    style="padding:0; vertical-align:middle; position:relative; margin-left:-5px; margin-top:5px; margin-bottom:8px"/>Bypass postponed days</label>
   </br>
</td>
<td style="text-align: center; border: none;" id="approveChangelogCell">
   <input type="submit" id="LatestChangelogButton" onclick="ShowLatestChangelog();
    return false;" value="Latest Changelog" class="button_gen savebutton" title="View the latest changelog" name="button">
   <br>
   <label style="color:#FFCC00; margin-top: 5px; margin-bottom:8px">
   <input type="checkbox" id="approveChangelogCheck" name="approveChangelogCheck" onclick="ToggleChangelogApproval(this);"
   style="padding:0; vertical-align:middle; position:relative; margin-left:-5px; margin-top:5px; margin-bottom:8px"/>Approve changelog</label>
   </br>
</td>
<td style="text-align: center; border: none;" id="scriptUpdateCell">
    <input type="submit"
           id="ScriptUpdateButton"
           onclick="UpdateMerlinAUScript(); return false;"
           value="Script Update Check"
           class="button_gen savebutton"
           title="Check for latest MerlinAU script updates"
           name="button">
    <br>
    <label style="color:#FFCC00; margin-top: 5px; margin-bottom:8px">
        <input type="checkbox" id="ForceScriptUpdateCheck" name="ForceScriptUpdateCheck"
               style="padding:0; vertical-align:middle; position:relative;
                      margin-left:-5px; margin-top:5px; margin-bottom:8px"/>Install script update</label>
    </br>
</td>
<td style="text-align: center; border: none;">
   <input type="submit" id="UninstallButton" onclick="Uninstall(); return false;"
    value="Uninstall" class="button_gen savebutton" name="button">
   <br>
   <label style="color:#FFCC00; margin-top: 5px; margin-bottom:8px">
   <input type="checkbox" checked="" id="KeepConfigFile" name="KeepConfigFile"
    style="padding:0; vertical-align:middle; position:relative; margin-left:-3px; margin-top:5px; margin-bottom:8px"/>Keep configuration file</label>
   </br>
</td></tr></table></div></td></tr></tbody></table>

<div style="line-height:10px;">&nbsp;</div>

<!-- Configuration Section -->
<table width="100%" cellpadding="4" cellspacing="0" class="FormTable">
  <thead class="collapsible-jquery" id="advancedOptionsSection">
    <tr>
      <td colspan="2">Configuration (click to expand/collapse)</td>
    </tr>
  </thead>
<tbody>
  <tr>
    <td colspan="2">
      <div id="advancedOptionsForm">
        <table class="FormTable SettingsTable" width="100%" border="0" cellpadding="5" cellspacing="5" style="table-layout: fixed;">
<colgroup>
  <col style="width: 37%;" />
  <col style="width: 63%;" />
 </colgroup>
<tr>
  <td style="text-align: left;">
    <label for="routerPassword">
      <a class="hintstyle" name="LOGIN_PASSWD" href="javascript:void(0);" onclick="ShowHintMsg(this);">
        Router Login Password
      </a>
    </label>
    <br>
    <span class="settingname" id="LoginPswdStatusText" name="LoginPswdStatusText"
          style="margin-top:10px; display:none; font-size:12px; font-weight:bolder;"></span>
    </br>
  </td>
 <td>
    <div style="display: inline-block;">
      <input type="password" id="routerPassword" name="routerPassword" placeholder="Enter password"
             style="width: 275px; display: inline-block; margin-left:2px; margin-top:3px;" maxlength="64"
             onKeyPress="return validator.isString(this, event)"
             onblur="ValidatePasswordString(this,'onBLUR')"
             onkeyup="ValidatePasswordString(this,'onKEYUP')"/>
      <div id="eyeToggle" onclick="togglePassword();"
           style="position: relative; display: inline-block; margin-left: 5px; vertical-align: middle; width:24px; height:24px; background:url('/images/icon-visible@2x.png') no-repeat center; background-size: contain; cursor: pointer;">
      </div>
    </div>
    <br>
    <label style="color:#FFCC00; margin-left:0px; margin-top:0px; margin-bottom:0px;">
      <input class="input" type="checkbox" checked="" name="RunLoginTestOnSave" id="RunLoginTestOnSave"
             style="vertical-align:bottom; margin-left:2px; margin-right:5px; margin-top:13px; margin-bottom:4px;" onclick="ConfirmLoginTest(this);"/>
      Run login test when saving password
    </label>
    </br>
  </td>
</tr>
<tr>
  <td style="text-align: left;"><label for="FW_AutoUpdate_Check">Enable Automatic F/W Update Checks</label></td>
  <td>
    <input type="checkbox" id="FW_AutoUpdate_Check" name="FW_AutoUpdate_Check" style="margin-left:2px;"/>
    <span id="FW_AutoUpdate_CheckSchedText" name="FW_AutoUpdate_CheckSchedText"
          style="vertical-align:bottom; margin-left:15px; display:none; font-size: 12px; font-weight: bolder;">
    </span>
  </td>
</tr>
<tr>
  <td style="text-align: left;">
    <label id="fwUpdatePostponementLabel" for="fwUpdatePostponement">F/W Update Postponement</label>
  </td>
  <td>
    <input autocomplete="off" type="text" id="fwUpdatePostponement" name="fwUpdatePostponement"
           style="width: 7%; margin-left: 2px;" maxlength="3"
           onKeyPress="return validator.isNumber(this,event)"
           onkeyup="ValidatePostponedDays(this)"
           onblur="ValidatePostponedDays(this);FormatNumericSetting(this)"/>
  </td>
</tr>
<tr>
  <td style="text-align: left;">
    <label for="changelogCheckEnabled">
      <a class="hintstyle" name="CHANGELOG_CHECK" href="javascript:void(0);" onclick="ShowHintMsg(this);">
        Enable F/W Changelog Check
      </a>
    </label>
  </td>
  <td>
    <input type="checkbox" id="changelogCheckEnabled" name="changelogCheckEnabled" style="margin-left:2px;"/>
  </td>
</tr>
<!--** F/W Update Check Cron Schedule **-->
<tr>
  <td style="text-align: left;">
    <label for="fwScheduleXDAYS">
      <a class="hintstyle" name="FW_UPDATE_SCHED" href="javascript:void(0);" onclick="ShowHintMsg(this);">
        Schedule for F/W Update Checks
      </a>
    </label>
  </td>
  <td>
   <div id="fwCronScheduleDAYofWEEK">
      <span style="margin-left:1px; margin-top:5px; font-size: 12px; font-weight: bolder;">Days:</span>
      <label style="margin-left:-3px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSchedBoxDAYS1" value="Every day" class="input"
               style="margin-left:22px; margin-top:1px;" onclick="ToggleDaysOfWeek(this.checked,'1');"/>Every day</label>
      <label style="margin-left:-3px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSchedBoxDAYSX" value="Every X Days" class="input"
               style="margin-left:28px; margin-top:1px;" onclick="ToggleDaysOfWeek(this.checked,'X');"/>Every</label>
      <input type="text" autocomplete="off" autocapitalize="off" data-lpignore="true"
             style="width: 5%; margin-left: 2px; margin-top:3px; margin-bottom:7px" maxlength="2"
             id="fwScheduleXDAYS" name="fwScheduleXDAYS" value="2"
             onKeyPress="return validator.isNumber(this,event)"
             onkeyup="ValidateFWUpdateXDays(this,'DAYS')"
             onblur="ValidateFWUpdateXDays(this,'DAYS');FormatNumericSetting(this)"/>
      <label style="margin-left:2px; margin-top:3px; font-size: 12px;">days</label>
      <br>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_SUN" value="Sun" class="input"
               style="margin-left:55px; margin-bottom:7px"/>Sun</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_MON" value="Mon" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Mon</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_TUE" value="Tue" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Tue</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_WED" value="Wed" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Wed</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_THU" value="Thu" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Thu</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_FRI" value="Fri" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Fri</label>
      <label style="margin-left:0px;">
        <input type="checkbox" name="fwSchedDAYWEEK" id="fwSched_SAT" value="Sat" class="input"
               style="margin-left:14px; margin-bottom:7px"/>Sat</label>
      </br>
    </div>
    <div id="fwCronScheduleHOUR">
      <span style="margin-left:1px; margin-top:10px; font-size: 12px; font-weight: bolder;">Hour:</span>
      <input type="text" autocomplete="off" autocapitalize="off" data-lpignore="true"
             style="width: 7%; margin-left: 19px; margin-top:10px; margin-bottom:7px" maxlength="2"
             id="fwScheduleHOUR" name="fwScheduleHOUR" value="0"
             onKeyPress="return validator.isNumber(this,event)"
             onkeyup="ValidateFWUpdateTime(this,'HOUR')"
             onblur="ValidateFWUpdateTime(this,'HOUR');FormatNumericSetting(this)"/>
    </div>
    <div id="fwCronScheduleMINS">
      <span style="margin-left:1px; margin-top:10px; font-size: 12px; font-weight: bolder;">Minutes:</span>
      <input type="text" autocomplete="off" autocapitalize="off" data-lpignore="true"
             style="width: 7%; margin-left: 1px; margin-top:7px; margin-bottom:10px" maxlength="2"
             id="fwScheduleMINS" name="fwScheduleMINS" value="0"
             onKeyPress="return validator.isNumber(this,event)"
             onkeyup="ValidateFWUpdateTime(this,'MINS')"
             onblur="ValidateFWUpdateTime(this,'MINS');FormatNumericSetting(this)"/>
    </div>
  </td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="fwUpdateZIPDirectory">
      <a class="hintstyle" name="FW_UPDATE_ZIPDIR" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Directory for F/W Update File</a>
      </label>
   </td>
   <td>
   <input autocomplete="off" type="text"
     id="fwUpdateZIPDirectory" name="fwUpdateZIPDirectory"
     style="width: 275px;" maxlength="200"
     onKeyPress="return validator.isString(this, event)"
     onblur="ValidateDirectoryPath(this,'ZIP')"
     onkeyup="ValidateDirectoryPath(this,'ZIP')"/>
   </td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="fwUpdateLOGDirectory">
      <a class="hintstyle" name="FW_UPDATE_LOGDIR" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Directory for F/W Update Log File</a>
      </label>
   </td>
   <td>
   <input autocomplete="off" type="text"
     id="fwUpdateLOGDirectory" name="fwUpdateLOGDirectory"
     style="width: 275px;" maxlength="200"
     onKeyPress="return validator.isString(this, event)"
     onblur="ValidateDirectoryPath(this,'LOG')"
     onkeyup="ValidateDirectoryPath(this,'LOG')"/>
   </td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="betaToReleaseUpdatesEnabled">
      <a class="hintstyle" name="BETA_TO_RELEASE" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Beta-to-Release F/W Updates</a>
      </label>
   </td>
   <td><input type="checkbox" id="betaToReleaseUpdatesEnabled" name="betaToReleaseUpdatesEnabled" /></td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="tailscaleVPNEnabled">
      <a class="hintstyle" name="ALLOW_VPN_ACCESS" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Tailscale/ZeroTier VPN Access</a>
      </label>
   </td>
   <td><input type="checkbox" id="tailscaleVPNEnabled" name="tailscaleVPNEnabled" /></td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="autobackupEnabled">
      <a class="hintstyle" name="AUTOMATIC_BACKUPS" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Enable Automatic Backups</a>
      </label>
   </td>
   <td><input type="checkbox" id="autobackupEnabled" name="autobackupEnabled" /></td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="Script_AutoUpdate_Check">
      <a class="hintstyle" name="ADDON_AUTO_UPDATES" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Enable Auto-Updates for MerlinAU</a>
      </label>
   </td>
   <td>
      <input type="checkbox" id="Script_AutoUpdate_Check" name="Script_AutoUpdate_Check" onchange="UpdateForceScriptCheckboxState(this.checked)"/>
      <span id="Script_AutoUpdate_SchedText" name="Script_AutoUpdate_SchedText"
       style="vertical-align:bottom; margin-left:15px; display:none; font-size: 12px; font-weight: bolder;"></span>
   </td>
</tr>
<tr id="rogFWBuildRow">
   <td style="text-align: left;">
      <label for="rogFWBuildType">
      <a class="hintstyle" name="ROG_BUILDTYPE" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">F/W Build Type Preference</a>
      </label>
   </td>
   <td>
      <select id="rogFWBuildType" name="rogFWBuildType" style="width: 21%;" onchange="handleTUFROGChange(this)">
         <option value="ROG">ROG</option>
         <option value="Pure">Pure</option>
      </select>
    <span id="rogFWBuildTypeAvailMsg"
          style="margin-left:10px; display:none; font-size:12px; font-weight:bolder;">
      NOTE: Applies only if available
    </span>
   </td>
</tr>
<tr id="tuffFWBuildRow">
   <td style="text-align: left;">
      <label for="tuffFWBuildType">
      <a class="hintstyle" name="TUF_BUILDTYPE" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">F/W Build Type Preference</a>
      </label>
   </td>
   <td>
      <select id="tuffFWBuildType" name="tuffFWBuildType" style="width: 21%;" onchange="handleTUFROGChange(this)">
         <option value="TUF">TUF</option>
         <option value="Pure">Pure</option>
      </select>
    <span id="tuffFWBuildTypeAvailMsg"
          style="margin-left:10px; display:none; font-size:12px; font-weight:bolder;">
      NOTE: Applies only if available
    </span>
   </td>
</tr>
<tr>
   <td style="text-align: left;">
      <label for="emailNotificationsEnabled">
      <a class="hintstyle" name="EMAIL_NOTIFICATION" href="javascript:void(0);"
         onclick="ShowHintMsg(this);">Enable F/W Update Email Notifications</a>
      </label>
   </td>
   <td>
      <input type="checkbox" id="emailNotificationsEnabled" name="emailNotificationsEnabled"
             disabled="disabled" onclick="ToggleEmailDependents(this.checked);" />
      <span style="vertical-align:bottom; margin-left:15px; font-size:12px; font-weight:bolder;">
         <span id="emailSourceText">Checking email settings...</span>
         <span id="emailProfileStatus"></span>
      </span>
   </td>
</tr>
<tr>
   <td style="text-align: left;"><label for="emailFormat">Email Notification Format</label></td>
   <td>
      <select id="emailFormat" name="emailFormat" style="width: 21%;" disabled="disabled">
         <option value="HTML">HTML</option>
         <option value="PlainText">Plain Text</option>
      </select>
   </td>
</tr>
<tr>
   <td style="text-align: left;"><label for="secondaryEmail">Secondary Email for Notifications</label></td>
   <td><input type="email" id="secondaryEmail" name="secondaryEmail"
              style="width: 275px;" disabled="disabled" /></td>
</tr>
</table>
<div style="text-align: center; margin-top: 10px;">
   <input type="submit" onclick="SaveCombinedConfig(); return false;"
    value="Save Configuration" class="button_gen savebutton" name="button">
</div>
</div></td></tr></tbody></table>
<div id="footerTitle" style="margin-top:10px;text-align:center;">MerlinAU</div>
</td></tr></tbody></table></td></tr></table></td>
<td width="10"></td>
</tr></table></form>
<div id="footer"></div>
</body>
</html>
<!-- Signature: sigmon/1 project=MerlinAU file=MerlinAU.asp sig=ecdsa-p521-sha512 key=sha256:e267fdc7d8fc39c65075d81bc2fcf81acc6ce003f41048ca9dc690ddd1f8ab93 pq=ML-DSA-87 pqkey=sha256:f941a24e3d3d09c5e60fd4a0c62e3a26a04baa9c68c5590bbf928545ac1c9fb8 -->
<!-- Signed: 2027-01-01 18:11:05 UTC -->
<!--
#-----BEGIN ML-DSA-87 SIGNATURE-----
#tGyaC5aDa8wLuX5gsRSRAELm8VXrfsPKsZv2NruEulGdT1BWVaZc2/PJnRrtmFlR
#A1p9102eiz2ku2jxCKYaE3oy/7GXZwtj72FBij+m/FJERnwKkBqzPJ2e7r7zHhyl
#Gxrpsdf+RMpskzV5D8HApe9RQEqfpgJWRZhPNXMdLs4yxPzwpeIQnzNRDOZwuDFV
#enzN3ZifWcjx9bM9Z4ORCyU/d9Gwdrx/MAgws/nRaiZ1rHbN68u8dY/Jqu3zYhKD
#iadAq9GLK4iCzRx00zdA8GC0D69B/YdPaKmyuMJr8Wk2SsIiF+T6BEGqXYZ3xG1x
#tANR08hST7PL8DLSof0ZRnXmqto2cM/Icpn6bOatoIBtyPwxrY1TPvUg578t1pCM
#gNksvq08aHpcyCDiRbMP/ZV2cZjPr0GRnHW90XpQCD9MRYE4tr5T4gebgBo8lLCQ
#oTig6FqmkX33MgU8tr16Y8CPICZthgH/DiSWOFGwsybaJ6wAnqJHB+YBwdx5ZEqc
#dsyXqteLu5dJzODPzoIwpSWTfbVXVK8837XhxA4/hJBdi2ayMnivZfL2w8fH9Dm8
#q7vr6C8mKM5lUDVLaVf/CaEc+Kr/rE5N6Ga4LT1FK0odQYiF9v5uti9wSVlVT3ms
#LW4yoBga7R/IfsNR2EHSGY8L+GgwGBL5icXdxaABOrO08FxLkkTXlaq43YaQ23Vq
#WXCAOwh/wjLBPmNXHFzXnqrMZ00IzDlB4u2QuGOIlLsu2I5n5l3l9K92s7hb+OHw
#seUOSY0hq/b4A8gXXgBrxMfe0wXyf0bdMezdjH8R4+dslY14Fy/U+H6ZsMOyhEq1
#ycOAWvLrqTNLKG3apAulBEgou12hGXw5ZRlLcGHNLbjFVP5jjX1h25F28ggjD1Bz
#e6+l38wrZ0fXQg1fCBamVmM96nsVdfdO38oRdsD2KAnJoluFPfxxvwVZWLiL6qJd
#wIBYcp5uvjT297K2cfS2BykPPV+KQtAfoCTj5gzVO0oiWNlD7zzUB0kVLGLrmS1K
#VuUEJ7AZ5GHLdD3gE/8+3dIEWbrP7mWjVlQkeN3IC/DOayFYtehe/3tTdsR4wE0+
#SWODMAeoQ+IcmcD9ScPuL1EasNWMj4q8RrlJDljm78CW1voneVgsWMYIv9JHP/GH
#2nTbSC4youQWOZGoa0okfks9w2/ebtTcrWTElOlmTJbFgpL0/mUnxI63LlY3GUyd
#Ofvs5r5ccbDaEEORGR6urEU9m3RUoMmT80ow+5LXcku9RWaIals0eylw5I7g5pA5
#Ua2cNuD6OAUEjIsPZX3Z/pspgfNVXevEvWomuH7ysyrfX6yLPcDx8U924l08m9YN
#N2GNOO2claqio8u4KHX6T9DIWm+VCglfr6btUpIIjw5Tfn6vvEJOWjyt975dmIUo
#ohu8+eHMWCB2erqTExDlLRmgSz1AZiohsQrcFu0Pu2K3t/XFo9l9j0YQflG4tXi3
#QLjoaH2KUvZZVKDcYzzQG4TrfIYPwCzSP2WOY0RhC01UcADlQV4lfZ8t9vFXVyYO
#poSg5DBQEwkS/yPqroGGc8xG+qpy7KagS3/Z+Ya4bRACQ7l+v224w4Y2CnMhNGOx
#PEWsm9yW/uHExrF7MvOh5X7q9Bf1kya/KolgMZcdfc4ph4bpLJqOvChcwISaf3NE
#XVnImjxmpgbLsvyYXFQXWADIPb4sP8rQXhpQQCkvjJyiPIkeb46Z7m4SixYn4nVB
#fo5/BRZOqrhBlptOsNCN5OuopbUs7//4i3lu+KgE8RR/SCs49y9TLPJEqtcK+R4r
#4uyc0Ym7K0hq4kVibfllj8YsJuzfl9P0l3Q2SSz8Hn4xI00qoyo5MmDm6DvPkjW2
#iEQntocYXSMvS/5blP/ESr/mpsYSZtkYMCAt16aLw1CiiMuyeUsHWkebxeIFjTsw
#CNsRE4cK+lEOnIxURY2932VYSltOEv6/zuRZ9s7b3kharXuYlYeDQmBrH61fI+Tm
#HzEy5u+63Y3eG+SrOPkEvUGbVnV/qfpaVn2kXunGhdMSqG7thgv/G/32phxAOzyt
#EM4tJrA8AaKdnUjmeZ5nRjniV4MYCxmtztntYg2yirwKLqs5fxg9qLrBTbMkam8P
#beJPWA3rcPY7wiUQL4vKkib09RYsZoqh9csOMQCa5uGlf/KygUMWO6+0ePkQNwNL
#WilsClIBn8TJY7C5SrDFT6lDFQfwmy8cKEMTNyWMVvaXVkyXNMhWCI5Ch2oUaSBe
#OO36I881Hdm2ZoG83CdgxzIe1cH5oOFReR5ErqussvvbBQ5GiSx6gbsPSkWKzX5x
#M948SH68BuOCPi4i6Be6ym8wzqjK5Kk/74Nq7l2XHuywR9Ijox1j0vA0zZad49yZ
#mqPoYfN1jSOtL7UMP3cfdrjvsfjcqik1wKlgDf8RlRk0QqYnxeomn3e6HLDA5HyL
#l+eAm0dmYFd3nrknsPtxT3Es58+tlB7FCoaBv5k1DU9fDZXM8r7sAfroQO/XRjP9
#p47woVgETFHkcjv8Rvqxg44ws7H356PLj1+I0TpD9TSDwGTkPW8wRefxt3X+7fil
#GGT+FGzDLmIQtbR9ISKF3NVpsyQRhLmGrbgM/N6YKiRIq2HTTE7T8Br92szfxxmf
#GV6xFHVPDk5crtu2+CxqsP8AJt83A2/HFVEbKZXbDJqMJyR641R+C0ASXAr2Vv6I
#VgoYPHdqDPL3bk26TTa9W7zPwNsb6zQC9TLwHNoWvcsKwBncvKn76Syb/RqgK+Tl
#z16pUNHylOCL9iJk1VuXbLM6/5MM+q/1SOigKcFDBRi7xa7ZyN6HGqfoP6Dp/7V/
#izsTCZtHV2Ph+H6C7f2zd65iexSGO+bbHCp0vyHDi5TmbXo650AuqpdsJVm5DQUN
#mj2jBata0wKb5NToOryxaNpaEm9l5RSG3MvUXrvIQCpbG9bmMgzyaYX7dUZe2VaH
#lHUWwS/rz0BZs22FrVqhqJH9cas217sfTDY5t0s1oA6Im3uXmS9ZjZAkm/Zye4ym
#O7q4Aac7ii+xHcwPRn7lgre3IeCS1+b1ydGHqPoyLRKEnidUc94YmcqEzFp6V1Ve
#Ds4FnxzXgblsVc5mQThxOMPJ3bJVn9BUm24RE3IrJdOhZgf7b+WshgJpfqNdA9YV
#KKhQ7IHOY0KSTEssc6y1iM9zRbKabk0DiHBZ4HJR/Dw3/O2SQnLDTwc+lB9sn0SX
#rppipmhqbU40o+uWzmJUdzm0vueEX+nTgQCSSWLlw8Oz5G8EwGGHDuA+FmJ0+OOE
#3SdjOTyVa9K3Z1dK4Smds10rKktl4rxwzR9gZD7ZRm1HM0lYoUO9P25F1p55yxw5
#QZ7u5VhmGOKtBjugT6iJibO98O+pQT0aF3T0IoFD0IFGPodcBcMt+KnzusLMyKKb
#Fyxt0/8FOrYnYPvNyPPzV0mIeUyMUqbNGkQNC0WNmHf9v0PMatQ6Ux3Rtqx67dRm
#lfjjG64SmbgLn3ojtaB4++mSFkuJ2+AzP9eeBqlK46H0aq8hiaP3pkDZsooAd6CX
#F84jm2RIgZXWdW1219ghJE3Mq428wQma6TMaJ0iHUelavdwoOLnV+TQZLO4bIlH5
#LstcL/H22OS4FUb/bGlSzo4VnBG+Ox8SN+F+l8/wSkAqUGpxZOEtfJzKGT2gN4na
#ijyeGPIKYLwdXpVOZ+2sLKTNxNdnGS9rFHO6nC3yUCSqLHUZteX4lThqXu63Xr7f
#pfMRz6Z4BYiTzeN3bhsbrezXQvTCrpKQgpm1UcW5pvw3piCWaDNny9O/jlv0Vx8X
#TwsatMxEcoY8GjV4ASwoD4FLw1UN5S2i1iTqJ0qMXHBubmnk+GVUNVl0yY4U557F
#3hp+1t31DZFJjR3aGZbc+OrDPMf1Nq2LzCRR+aVdIW5gN7/R6W15OvtvsMcwSKsW
#hROgHuHYMi5xUXy86G0buZGcHFi375xswL0mPARqbaac/z4NG43Oi8+jLV0udGUS
#2QkPz6pB0E1/dYtsNvAzpofEw8RUXN4tMtr4Vgp56y6xxGMRjjMUPEwJ7lapCEZc
#zGyHlY9cjxTdVBYtEteGreQIEkCevshlmn8M3tc5vinYzgoEAKYtBCRcAVuxUGdG
#4G5d5iQsPiBaXNcdvz3oPib25vM+Ukq1HP1Noim4iMgPt5SiWnbO6YJgD69j4Uqc
#rEt2FpwDK6lsL2WovPKeR6oAs+xif/0FGbHDCqt6/uG1zo/R1whrFPBtaW5+Dokj
#yiWIGUz+8EPHv1YVQlTJ9lNoq9ctZFxQnyX+Z974o7so0dJbdqX3C82KBVZ/ympk
#a1R7tuwdzof4K8ZyruAZufoTP+t2MTcWCoT+mmGNlpnTOh7AWmV7mGLL+x/0mxaq
#OYmYtibM0kgobspkwSgJHNaIUYLz5ojQ/YJ10eSsMaN8f5LPQc4zHM8jibrBHyCE
#RZVBFaLRskpSnu1YQaRN5OwRgAiKNuQaMPhSBABhHhI70M6wmtjf/EHBmTpELxHM
#g7klOv7TPyxWU2F9M7tVVS6Fc+qCnsHjDHmT3pjyHZhY+Rxtup1wugWahH6oCez9
#mnrdwhF5WHPCeMS40WbuC678Zd9XNSOD7kJQNF61SjgLg3/3UVllZdnVVhGhqYas
#Az2+h3xrvgcKn9bIamSSqGq0lvlxFb/XC5clW9PmAhZ8l7pm4WAkF/qigRoqPU6B
#zFkc1I6CwBPP/QSUUIitggU+2R5WOlwUXiP5nR7rGoUgE5amDAKQrh99zAhewI5t
#HF4G9nUngsTPaQn/BZHoV0m6TFAAOv043A5toE3Jud5ZAIXRF1Fn2uI4KUUBOqHs
#VL9cvYx1P+qrhIWU7sp4TmwBmCbY7oRXwcgB8t4k2mOGth63b+QVTlGCMvqGbQ99
#E6+B9HGeqUfcagguO1nRqieICzG9qr07boFOS4KVwp8oZvfxrhp5df+kihyBA3ul
#wLzLNCPtprj2Neps0AlY1zbknoJA2ZndovZWdO3k67uD8ELWh48qrtjnFWREnFGX
#k7r4F+Q4DQl86yDDh9fM8fgD9wtJ9+YyxmvfjmjHJFrDW1P7K2T3Jd5qWzvdUHs2
#GYZTuI1fwYGWVNwKvgabR7TvmLjDzaNFqy11r8slEhLenlg/9yMUO/2Jxm6ImvuU
#RI1lsuidGSN/BioAUdeUcibW/J79zsUf75mEaFnizIUTSjd0WMySiMwo+neeEaDc
#GfNLF9rSVxF9mhU1Ot0LXBttCSGa84LSjZNhHa52+OhwyMnbW2SlAevu90o3p3u1
#Dy2WH0LtuQnd99RbGPvwDmo0wekpNZvYpRiUP9/D+sWM1t2QBNIoYBUvcaBImmIO
#+E1l9Oaq+vE8D+iyzvqFl+zEhnDs5lXhVzFxONp1QfTt/K0WADnaQa3VJvna8NkJ
#KjGhdDdal9Af6GLmpRpwsjR31F0peK/aCbhNz53Qn3OV9mo46FwiQgOXvQGje4Q7
#LLGea2BTLvdu2t1DlLiwyoh99/48rD4qlJG6Q766sKjO2neWlOMZ5om4akukW+ZR
#s1pjgUj2O04Zb87sAAiqBEzE6eBlk/CueNdAgWrN0B3JiPU/sQBks+KMY6yLJtTe
#bNsPCp76TI1bu/2aIrQp5WTZMh87Ui9jzo8itdrI8Zs8/hAqHhYe5BVqZnaIBNW4
#VasPD5idnHGTW9N1+jrHOAlwNjAXnUeDQgXUwsxRB4Da3tvhF63IkWDP22J/Sf8v
#JS7isvzv1JYXMzxsMP8CznX35e7nRr+HNk+IRqwj+pOU1Eqx9SxUj0nzujtQUPCS
#/QANGSzaT2GZYSbxsBpdhwU9uro6+NkvDeAqkHqdNHG5ML+dsx1Rld90LILAnBIi
#Ip1tT7OVB3Py4wO39t675c21XGOJb0PY/H6vU4Z86iXFM9M21Hu1OUn5ZsPI3xko
#EHnYhusVMKqDZXL5lCX/RmwJE/fEwnmiJbvtFi96+qy4XCz7vJE5BFNDZ0Ec+Lnl
#JtRVsIXLJv6fCBxrnxSoKIGHHRlKGDbAvCRcqwBmYmOkjMhTRkOpRVsEsxhK11G7
#beqdkdSeDLb8yNOg1DT+Z/X4xSTc+p+TXKmVXqczYWQog4mOy90kW8TP2NnpKi5C
#dnu11R5Ok5+kiI2mrLO89hJFRlCBhNf9LDqg7vcDGCpWZoSMkKrh+gAAAAAAAAAA
#AAAAAAAAAAAAAAAGDRQZICgtOA==
#-----END ML-DSA-87 SIGNATURE-----
-->
<!--
#-----BEGIN SIGNATURE-----
#MIGIAkIB2G0HiccR4lT7gUMaPQwAiA8pBS4I8kqfHF6iK7Ksh5w6A7C0TpL/k6X1
#l3qC+UyHC/joTAXt52mhSncWekr64UICQgHWmcXBDSsQ+gwDkVq+D9ifnboRThk8
#SoOrjGtH0PBn7YMALO39rlzktz+/Whacw7mkdmd/Rk+Y4mm6Rd6qGraLsA==
#-----END SIGNATURE-----
-->
