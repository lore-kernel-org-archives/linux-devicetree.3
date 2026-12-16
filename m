Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408226;
	b=trIKjbGw934aHJgKvOyscvzBA7PeusvlosVzQx88oA3mnNn9Fd6Mz2mBMFDbWFRBi1jE
	 e/1CBO9PmS5eUs9QraLuBrG9XNwPgCzH9bgtSrUXW6VV30JhMjZoqX0H/zWRnYvEJfhi/
	 CPpLsEf3cXJn1P7IaCb5HJFcyCaxXBilq2Hsa8c+YoKnPD8Yta9ZAB9nERBmGc+lmAkn7
	 zvNvKIuyM7Wb5RI+IIWkuwIDFodzxm/nHU0QBnWebHEg7EHnKNCpm2sXCera+DOMkIxpk
	 CoTZ8SXtQXDDAlKRalr9SSeSXvn0KfyY57oGB9yNXP5pVWNuWK23PhQDtG6C9p0SDtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf+HE64PsE=;
	b=d5JwZE0Tn2xocBBvuAMiFlodsuXa8UxnirLL3tdMflSRhpcsbt5D3wsAVh6FpmXp0x8f
	 Ut9+a3UpneRMBHLDK8TFhkMWhSJaJWM+4jjhgGFAds9RPG+X+ReNbdeCLVX5kkI1BL+mL
	 TUp87RLBEapKDg3iXgV6vPTld9Bhi6iPV33ybRGDm9blP0pvPz5UXDKECZ6e7v6H+TnQ7
	 QRLP1xBtXzjgPZyvjsE9QyTp6zcy+n2FAS3W7gCFYVneAZ6L/+674usmri4V2UFYAXeLK
	 OkTT9jhVULCoRT6XLrNH72+KIc2igzNz+ipT6Ot+D2SmyIPZHlk40wskzKm/4YLHnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrEf9FBd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e+TfW0mF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B23606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrEf9FBd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e+TfW0mF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U0VP1861654
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf
	+HE64PsE=; b=DrEf9FBdyUVAVjNpy2XqeLrIuAzovyuyYFi/N8jPHu26pq2bahc
	7zWkXsQpAsHKtT759fr+gzTsTkTdaLKmmwPM3RajDrR3N80Iykmf7xAJwdEicK9+
	lFHmIs8M5aPkHBhqNVXqtjgW+M7WboOXlA73tH4pw+DhCp8gjP5mW/4AIL/jrgDo
	js0nkrPVZE+BzCGP9Ab82F3UPbSYz0qA2vzIzynHnnUOpUtIQZBP9TBtkGAF20z+
	JwLFJv83ECRq6tuHwSS241d2yZl2WZytJJgETdDlNqjE9yiLK1S1SFAEwz9yZTt5
	4bpSjZMjhIQjRH09IBCfhO2sBDCCwfJkYTw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftna0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:44 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so1184480241.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408224; x=1798013024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf+HE64PsE=;
        b=e+TfW0mFdaQ8hRDUPwqcujjid/bDi6nWfLW7hiI3L4uoFc05C/VNukvkWhZQs1lNZt
         S0qQ9HrKud2ibo4qbhv/S6Iwp/LCrJfFlnxXNuUnDN/fazOASnnly+bfKHyOphV6FyOT
         j8SQ6BQKFvx7l24I3ddeq5PH2YUxikRUcbGbMOTRnAi1vVpjlzogttFCpxhsQljD/auN
         ejsx4WEgLqKlZ4vgKFeUTRsHP21lyPEaYdsSrlr/uPKO53/ncLAG7FvhxeAQaVnV9ML3
         7dkb4F93Gr9sOKVfnrxU1v3dXxSTBBtOXhYxIDVxLYm4As0RTsxiEOaBjrlwq8AbuFoQ
         ZVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408224; x=1798013024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf+HE64PsE=;
        b=zpgLYmH2YkFOKU3UiSPgss3zZVhbhvWBbnBXEk9cxE+9SBUGeH/g+6vvb6Y5Iio//8
         S1cV/1pZV/MQ4yh5tNXxTKriBfCQtGurLReMwop1G2YvR3ga77zrGL5SpH4THFPwPPds
         aDGn0WOQ3mtWMpMU3l/VMSjX9pCZBzgZ+Oxl3r6F9JDJZT1yu4uxshzwC5TQMQa0rSCO
         CLQCfPHuAA5lSqdjQifo49PCxmzq2s7nUJ+HLR5XiZw75yzbZCaQs7YaGH0uWkBuK4aO
         3TPAFb+JGORJQe5iq4lbnqTD0vWJ34N5g8C20333gH8lrQRoFHswi4+RbbAg1RfEbX88
         kOSA==
X-Forwarded-Encrypted: i=1; AL+hErFI9XMhm7bumMo0qW9uqXwOoUiec26XVg27v6FtH/Ybs4KLn0oCOHRsGoh1k28atFVVCjjz/we4EMtP@vger.kernel.org
X-Gm-Message-State: AB4q+uE3RwsSLXkDLm7i3xVe56Cp8xzi4PLgkjb8iXCDxpWK/aY+k620
	aBS4eqMAyDJI2GLEQmwdLFna7Q01Vz0flBwf++UvIoi6i321P9/nakzi4S8EHD0jKkLsi+OSM7N
	Ozu2xNMStIXmFxAdtu3JAeJ9SikRGVDwi86DAogmCN9pLddkzfwU8j1vrkySr/x6A
X-Gm-Gg: AZFdTZco8Zf+ROhA+9Yn/A6oAAPt1MVgYVC/ZPB3kQcRUanshX6nnlAMRBCcLGiJOca
	LGuvIKHvamgk9tZT/1X4+ThEebYSk3/dD8lcbyPpFiCS1BC4HWGJhg3dtM+zTviwjWYSKX9kK5R
	LbP6SM9xDObPy8pGu9HfAFuaOYYMpppT8fhWi4Qtulbq0Zq6uM/V8VyYqM61mM/xooI0xfgUWKz
	2nr+WVyIukxe1KVanVLleQOlT1+1LGZuHbyps42VUl05iYYo7KsAudbuuDeAv/0Nlqiah7R3z19
	QtE9+J4IiL464iIhoyr6yLXcU/h4kGSumfhrRRPJF9MBzzWEXTvPr4Ia/Jrs+NK5qWUClKvzeOY
	LlEtroUlYuEy1yjgTzMAYA7NambLsTDfbWfYIVX6+l93xQul71OM5Vw7bKS7Q58sB0/Nxcs65nO
	Q=
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dbd035c3dcmr943467137.22.1797408223862;
        Wed, 16 Dec 2026 00:03:43 -0800 (PST)
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dbd035c3dcmr943452137.22.1797408223295;
        Wed, 16 Dec 2026 00:03:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:42 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 00/25] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Wed, 16 Dec 2026 08:02:58 +0000
Message-ID: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245e0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=Q_n7VBErV7IiwWCwvmIA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: mYU8bP0frzqWXCqdQdTNcZAcBhnLCCsL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6wTF3hU4o8XS
 HRZoSF9CgKCubH/Bn1+hAZN8m6XG7lzDHJnxnKce7iBp9o65+ynjmjJKfYIvtquktsyNyz7x6yA
 HhXIWtmizjPqc0GTzqscjHmJHrFe0+LYxNhv3va8Gx9Kl7inh2/d8ls4bjwVGLMFoF57m8A05yb
 XBQNBbzhQ8VsTDJns/kr0nkOy0ZRKt45YHPvPLlnoyS7QK+L6xI+HeLKDRQX7JhjISxOvRKhX3S
 O+mpdPu7vaiNfDl0+idrAfa90d2D9RrIDYFt/w3OCBnlEX9juuilcK6O0ieJuHWkwVeE5dkj/vm
 F4o3JXPLYnaOKncoGx71x5A4ykuwitbdET6vrYwFoQWEOREleWdDJ3Pt3u4AZ5OUthPn3MlsRun
 J/ZcHARRY0GQ+f3gB1FoUfHd1XwE+Gn8XCAKOC1DhHp0zJnLVE9+YE6YFtmlHk+VV4rbVE4rFF0
 HjsPB48vcJkiTqUvEzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/gjVUxo47r1J
 yC4ppHZ4cImwl95SR+2dtulNfXgcSK9cRpUWGnsaKAxD+AiJHW51v1NkOpV/usKcoNeMx3FGu4z
 vA4mSc/l77tHFRpENmqzsifbX0HwKMA=
X-Proofpoint-ORIG-GUID: mYU8bP0frzqWXCqdQdTNcZAcBhnLCCsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the
core run .hw_params/.hw_free and stream events for codec DAIs of the
other direction. The V/I data never reaches userspace: the capture codec
DAIs power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone, #sound-dai-cells = 1.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal
   zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

Changes in v6:
 - new patch: ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell,
   matching the wsa8840 binding change so wsa883x nodes can also
   reference the VI capture DAI.
 - patch 14 (calibration trigger): roll calibration back if a later
   send/enable fails after the VI run was armed, so the op-mode does
   not get stuck in Calibration until the 60 s watchdog fires.
 - patch 15 (R0/T0 in normal mode): drop unused lock/snapshot bits
   left over after v5.
 - patch 16 (static cfg blobs): send the static config before runtime
   params so the DSP sees its base configuration first; cap the raw
   SP cfg fallback at the words actually allocated (KASAN over-read
   when param_size was not a multiple of 4).
 - patch 17 (mixer controls): make the SP op-mode kcontrol strictly
   read-only in the ALSA interface (READ|VOLATILE, no put) instead of
   exposing a writable control that returns -EACCES; reject
   hdr->type mismatches in audioreach_control_load() before casting
   kc->private_value to soc_mixer_control/soc_enum.
 - patch 19 (live T0 readback): only overwrite T0 slots that have a
   registered thermal zone at calibration-complete time, so slots
   without a zone keep whatever userspace last wrote through the
   R0/T0 control.
 - patch 20 (cal state control): give "Speaker Protection Calibration
   State" its own info callback reporting the vi_calibration_state
   enum bounds rather than reusing the Q6 R0/T0 info.

Changes in v5 (addresses sashiko-bot feedback on v4):
 - patch 06: wsa884x_vi_hw_params always calls sdw_stream_add_slave,
   with num_ports=0 when VISENSE is not enabled, so the master always
   gets a VI slave entry for the stream.
 - patch 08: suppress the duplicate hwmon device from
   thermal_tripless_zone_device_register() with a no_hwmon
   thermal_zone_params, and gate wsa884x_get_temp() on hw_init under
   sp_lock (dropping the redundant check in wsa884x_tz_get_temp).
 - patch 13: tighten sp_operation_mode + watchdog ordering: watchdog
   also disarms the VI result, finish cancels the delayed work before
   writing the mode, and an exported audioreach_sp_shutdown() lets
   q6apm's module unload path release the watchdog work.
 - patch 14: snapshot sp_vi_r0t0_cfg into a local before
   q6apm_send_cmd_sync() so the mutex is dropped across the DSP call;
   pass sp_operation_mode through as an argument from the caller.
 - patch 18: audioreach_get_sp_vi_t0() returns -EAGAIN if any
   registered zone is unreadable, and the event handler only caches
   R0/T0 when the whole run succeeded, so a cold-boot zone failure
   cannot land a bogus T0.
 - patch 19: event handler guards against zero-length payloads and
   zeros last_state alongside r0_cali_q24 on first event; abort
   finishes calibration first before taking the mutex, and the
   duplicate finish call is removed.
 - patch 21: x1e80100_snd_init() registers the speaker thermal zones
   only after qcom_snd_wcd_jack_setup() succeeds.
 - Build-tested the three affected modules.

Changes in v4:
 - patch 10: VI calibration event now scans every speaker, caches R0
   per channel and records the terminal states so patches 13/18/19
   can expose status/R0T0 cleanly.
 - patches 13, 18, 19: new controls and triggers for calibration
   state, live T0 readback and arming a run.
 - DT patches 22-24: carry Reviewed-by from Abel Vesa.
 - Rebased onto next-20261201.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps"
   rework with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to
   18, per Morimoto-san's suggestion.
 - patch 02: expand commit message to explain that V/I feedback
   never reaches userspace.

Ravi Hothi (11):
  ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
  ASoC: codecs: wsa884x: add VI sense capture DAI
  ASoC: codecs: wsa883x: add VI sense capture DAI
  ASoC: qcom: audioreach: run VI module in calibration mode with
    per-speaker events
  ASoC: qcom: q6apm-dai: add S32_LE format support
  ASoC: qcom: audioreach: cache VI calibration results per speaker
  ASoC: qcom: audioreach: add speaker protection calibration trigger
    infrastructure
  ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal
    mode
  ASoC: qcom: audioreach: send static cfg blobs to speaker protection
    modules
  ASoC: qcom: audioreach: add speaker protection mixer controls
  arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

Srinivas Kandagatla (14):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
  ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
  ASoC: codecs: wsa884x: register the die temperature as a thermal zone
  ASoC: qcom: audioreach: add control link support to graphs
  ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
  ASoC: qcom: audioreach: add live speaker temperature (T0) readback
  ASoC: qcom: audioreach: add speaker protection calibration state
    control
  ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE
    link
  ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker
    protection
  arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
  arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI
    feedback

 .../bindings/sound/qcom,wsa883x.yaml          |   5 +-
 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 +++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  10 +-
 include/sound/soc.h                           |   8 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  80 +-
 sound/soc/codecs/wsa884x.c                    | 168 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 913 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 108 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  50 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 343 +++++++
 sound/soc/qcom/sdw.c                          | 272 ++++--
 sound/soc/qcom/sdw.h                          |   1 -
 sound/soc/qcom/x1e80100.c                     | 100 ++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  25 +
 sound/soc/soc-internal.h                      |   6 +
 sound/soc/soc-pcm.c                           | 148 ++-
 25 files changed, 2317 insertions(+), 164 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 6acc849bd56d47d079a88f59356c55ee317e8e08
--
2.53.0

