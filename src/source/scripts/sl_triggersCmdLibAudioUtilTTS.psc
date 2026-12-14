scriptname sl_triggersCmdLibAudioUtilTTS

import sl_triggersStatics

; sltname autts_get_api_version
; sltgrup AudioUtilTTS
; sltdesc Returns: int: the AudioUtilTTS API version
function autts_get_api_version(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentIntResult = sl_triggersAdapterAudioUtilTTS.GetAPIVersion()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_ready
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: is AudioUtilTTS ready
function autts_is_ready(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsReady()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_speak_from
; sltgrup AudioUtilTTS
; sltdesc Queue a narration line
; sltdesc Returns: bool: did the AudioUtilTTS function complete successfully
; sltargs string: asSender: mod responsible for the call, typically a mod name, used for logging
; sltargs string: asText: the text to speak
; sltargs string: asPreset: (optional: default: "") a preset voice to use
function autts_speak_from(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthGT(CmdPrimary, param.Length, 2)
        string asSender = CmdPrimary.ResolveString(param[1])
        string asText = CmdPrimary.ResolveString(param[2])
        string asPreset = ""
        if param.Length > 3
            asPreset = CmdPrimary.ResolveString(param[3])
        endif
        CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.SpeakFrom(asSender, asText, asPreset)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_speak_actor_from
; sltgrup AudioUtilTTS
; sltdesc Make an actor say a line, positioned on them, on the character channel
; sltdesc Returns: bool: did the AudioUtilTTS function complete successfully
; sltargs string: asSender: mod responsible for the call, typically a mod name, used for logging
; sltargs Form: akSpeaker: the Actor who will be speaking
; sltargs string: asText: the text to speak
; sltargs string: asPreset: (optional: default: "") a preset voice to use
; sltargs bool: abLipSync: (optional: default: true) whether to perform lip syncing
function autts_speak_actor_from(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthGT(CmdPrimary, param.Length, 3)
        string asSender = CmdPrimary.ResolveString(param[1])
        Actor akSpeaker = CmdPrimary.ResolveActor(param[2])
        string asText = CmdPrimary.ResolveString(param[3])
        string asPreset = ""
        bool abLipSync = true
        if param.Length > 4
            asPreset = CmdPrimary.ResolveString(param[4])
            if param.Length > 5
                abLipSync = CmdPrimary.ResolveBool(param[5])
            endif
        endif
        CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.SpeakActorFrom(asSender, akSpeaker, asText, asPreset, abLipSync)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_actor_voice
; sltgrup AudioUtilTTS
; sltdesc Returns: string: which voice the Actor speaks with when no preset is named, and why
; sltargs Form: akSpeaker: the Actor who will be speaking
function autts_get_actor_voice(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthEQ(CmdPrimary, param.Length, 2)
        Actor akSpeaker = CmdPrimary.ResolveActor(param[1])
        CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetActorVoice(akSpeaker)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_has_preset
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true when the preset is defined, false otherwise
; sltargs string: asPreset: a preset voice to use
function autts_has_preset(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthEQ(CmdPrimary, param.Length, 2)
        string asPreset = CmdPrimary.ResolveString(param[1])
        CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.HasPreset(asPreset)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_cancel_pending
; sltgrup AudioUtilTTS
; sltdesc Drop all narration and character lines waiting or being generated
; sltdesc Returns: bool: did the AudioUtilTTS function complete successfully
function autts_cancel_pending(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.CancelPending()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_busy
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true while narration or character line is waiting or being generated
function autts_is_busy(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsBusy()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_narration_free
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true if a narration line sent right now would be taken i.e. autts_speak_from
function autts_is_narration_free(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsNarrationFree()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_speech_free
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true if a speech line sent right now would be taken i.e. autts_speak_actor_from
function autts_is_speech_free(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsSpeechFree()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_voice_count
; sltgrup AudioUtilTTS
; sltdesc Returns: int: the number of voices in the default model (0 while it is not loaded)
function autts_get_voice_count(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentIntResult = sl_triggersAdapterAudioUtilTTS.GetVoiceCount()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_set_enabled
; sltgrup AudioUtilTTS
; sltdesc Session switch on top of [general] enable, switching off drops waiting lines
; sltargs bool: abEnabled: enabled state to switch to
function autts_set_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthEQ(CmdPrimary, param.Length, 2)
        bool abEnabled = CmdPrimary.ResolveString(param[1])
        sl_triggersAdapterAudioUtilTTS.SetEnabled(abEnabled)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_enabled
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true if enabled, false otherwise
function autts_is_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsEnabled()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_reload_config
; sltgrup AudioUtilTTS
; sltdesc Re-read AudioUtilTTS.toml, the preset files, the model.toml files and the voice type patches, and reload the models
; sltdesc Returns: bool: false if AudioUtilTTS.toml did not parse the previous settings were kept
function autts_reload_config(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.ReloadConfig()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_status
; sltgrup AudioUtilTTS
; sltdesc Returns: string: one line status text
function autts_get_status(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetStatus()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_channel
; sltgrup AudioUtilTTS
; sltdesc Returns: string: AudioUtil channel narration plays on ([playback] channel)
function autts_get_channel(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetChannel()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_speech_channel
; sltgrup AudioUtilTTS
; sltdesc Returns: string: AudioUtil channel character speech plays on ([speech] channel)
function autts_get_speech_channel(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetSpeechChannel()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_stop_speaking
; sltgrup AudioUtilTTS
; sltdesc Drop waiting lines and cut whatever is being spoken
function autts_stop_speaking(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    sl_triggersAdapterAudioUtilTTS.StopSpeaking()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_set_dialogue_enabled
; sltgrup AudioUtilTTS
; sltdesc Session switch on top of [dialogue] enable, cannot switch feature on when config had it off at game start
; sltargs bool: abEnabled: enabled state to switch to
function autts_set_dialogue_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthEQ(CmdPrimary, param.Length, 2)
        bool abEnabled = CmdPrimary.ResolveString(param[1])
        sl_triggersAdapterAudioUtilTTS.SetDialogueEnabled(abEnabled)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_dialogue_enabled
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true if unvoiced dialogue enabled, false otherwise
function autts_is_dialogue_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsDialogueEnabled()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_dialogue_status
; sltgrup AudioUtilTTS
; sltdesc Returns: string: one line status text for unvoice dialogue, on or off and why
function autts_get_dialogue_status(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetDialogueStatus()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_clear_dialogue_cache
; sltgrup AudioUtilTTS
; sltdesc Delete every cached dialogue line, so each is generated afresh next time it is said
; sltdesc Returns: int: the number of files removed
function autts_clear_dialogue_cache(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentIntResult = sl_triggersAdapterAudioUtilTTS.ClearDialogueCache()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_set_player_enabled
; sltgrup AudioUtilTTS
; sltdesc Session switch on top of [player] enable
; sltargs bool: abEnabled: enabled state to switch to
function autts_set_player_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    if ParamLengthEQ(CmdPrimary, param.Length, 2)
        bool abEnabled = CmdPrimary.ResolveString(param[1])
        sl_triggersAdapterAudioUtilTTS.SetPlayerEnabled(abEnabled)
    endif

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_is_player_enabled
; sltgrup AudioUtilTTS
; sltdesc Returns: bool: true if player lines enabled, false otherwise
function autts_is_player_enabled(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentBoolResult = sl_triggersAdapterAudioUtilTTS.IsPlayerEnabled()

	CmdPrimary.CompleteOperationOnActor()
endFunction

; sltname autts_get_player_status
; sltgrup AudioUtilTTS
; sltdesc Returns: string: one line status text for player lines, on or off and why
function autts_get_player_status(Actor CmdTargetActor, ActiveMagicEffect _CmdPrimary, string[] param) global
	sl_triggersCmd CmdPrimary = _CmdPrimary as sl_triggersCmd

    CmdPrimary.MostRecentStringResult = sl_triggersAdapterAudioUtilTTS.GetPlayerStatus()

	CmdPrimary.CompleteOperationOnActor()
endFunction