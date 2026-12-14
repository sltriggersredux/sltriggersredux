scriptname sl_triggersAdapterAudioUtilTTS

import sl_triggersStatics

int Function GetAPIVersion() global
    return AudioUtilTTS.GetAPIVersion()
EndFunction

bool Function IsReady() global
    return AudioUtilTTS.IsReady()
EndFunction

bool Function SpeakFrom(string asSender, string asText, string asPreset = "") global
    return AudioUtilTTS.SpeakFrom(asSender, asText, asPreset)
EndFunction

bool Function SpeakActorFrom(string asSender, Actor akSpeaker, string asText, string asPreset = "", bool abLipSync = true) global
    return AudioUtilTTS.SpeakActorFrom(asSender, akSpeaker, asText, asPreset, abLipSync)
EndFunction

string Function GetActorVoice(Actor akSpeaker) global 
    return AudioUtilTTS.GetActorVoice(akSpeaker)
EndFunction

bool Function HasPreset(string asPreset) global 
    return AudioUtilTTS.HasPreset(asPreset)
EndFunction

Function CancelPending() global 
    AudioUtilTTS.CancelPending()
EndFunction

bool Function IsBusy() global 
    return AudioUtilTTS.IsBusy()
EndFunction

bool Function IsNarrationFree() global 
    return AudioUtilTTS.IsNarrationFree()
EndFunction
bool Function IsSpeechFree() global 
    return AudioUtilTTS.IsSpeechFree()
EndFunction

int Function GetVoiceCount() global 
    return AudioUtilTTS.GetVoiceCount()
EndFunction

Function SetEnabled(bool abEnabled) global 
    AudioUtilTTS.SetEnabled(abEnabled)
EndFunction
bool Function IsEnabled() global 
    return AudioUtilTTS.IsEnabled()
EndFunction

bool Function ReloadConfig() global 
    return AudioUtilTTS.ReloadConfig()
EndFunction

string Function GetStatus() global 
    return AudioUtilTTS.GetStatus()
EndFunction

string Function GetChannel() global 
    return AudioUtilTTS.GetChannel()
EndFunction

string Function GetSpeechChannel() global 
    return AudioUtilTTS.GetSpeechChannel()
EndFunction

Function StopSpeaking() global
    AudioUtilTTS.StopSpeaking()
EndFunction

Function SetDialogueEnabled(bool abEnabled) global 
    AudioUtilTTS.SetDialogueEnabled(abEnabled)
EndFunction

bool Function IsDialogueEnabled() global 
    return AudioUtilTTS.IsDialogueEnabled()
EndFunction

string Function GetDialogueStatus() global 
    return AudioUtilTTS.GetDialogueStatus()
EndFunction

int Function ClearDialogueCache() global 
    return AudioUtilTTS.ClearDialogueCache()
EndFunction

Function SetPlayerEnabled(bool abEnabled) global 
    AudioUtilTTS.SetPlayerEnabled(abEnabled)
EndFunction

bool Function IsPlayerEnabled() global 
    return AudioUtilTTS.IsPlayerEnabled()
EndFunction

string Function GetPlayerStatus() global 
    return AudioUtilTTS.GetPlayerStatus()
EndFunction
