Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073794;
	b=kgr+RbmJCv6bBRWaDJgEONnKJV0xGyYuG1dGb97ntT95BO6cxKTkD4UBkgHpYirF2BG+
	 7+Ko9ThyQNQaEvATa+4HLStywZVtoUcLgwMDMVsXrk3cI3Nlt8WUncbPCJS6rGVQq0WxK
	 ZkL/HWhveC+Xjb2mT4PUgyx2Xc81gz3Y3sJFnnCq9lIGJfJcpXQCzaVZpaP00Gvug88PV
	 1dNdkmDRedHYXuZVW0e4AhW0nDlMsBvx8Ya+F7TP4MuL9qIZnXiiXLzt7SNuDilkAStVE
	 jaX+DTKCXAD1X521Ig6OXEUjqieCZvmuGf0M9enkHVej8xZjDUvIWkgBGuWumRwBZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
	b=xhU9FqY3s3mX/CqC6gdpiFV6NgcC7y7a4OTeLK2Lzf7mltkkgXD2smWWhLHjvNXPpdzz
	 ybnPQ5+XzyQz/CuIaqEEFzRIZkW9zZR9M/K86n92PlSv7Ndu3DIQmjfyLJDBvt/JXTAkX
	 CuC+9ftoQnr8ABZ4pVAu2NBIplxq3nkjXNjWMwoPy/gfnuIO9sCGEUGnvQZ+eoqUx1PaT
	 DWtScdYxA4Db1MtJ8ve187J2U9IeDADtJRko3hZC/P75KnjZ+wUIky7z5BlDmY153k5g6
	 SzUXLh13qVfCYHvy0Fvo0bVI2KbKGVpPeUO1CEPGDiPEhyG/dZtcKbEm63uKcQjPqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO7XCHpk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE81C606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE81C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO7XCHpk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwV5W3812116
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO
	4nQe/9dA=; b=ezkQE6c9CBIENlnpYfxVOFq25Z+AORBG7j17PMO6hPWO+x0KwU0
	e2Y3ueh6ycTtJedfvuwn6xCk25yERs2CqFSyfUmqfaM/c2ybK811drYwv7tTQ+0O
	lbcDBS1iDFHPwmyx7BNQputqJInwJ6uvUGo1eEgHr392KiJtc0WMWsWEfa2SPNOo
	yqIUc35UU8WqkW72EUI0N08rm5HFLrFPa9zO4WZC7Qat0K41dWvA2pv3cY4Ukesg
	AUiM1Ni9mhbMLXtblsdeSjRDISTdViEGw7ppDvFjTvAQJY1Qq3zjLiJEN0mHWaLc
	LaGzaRHHrEK2adaN9cSrLCUG1WUo5tO0NQQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:11 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92134f1eb00so146415786d6.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073791; x=1796678591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=OO7XCHpkSG+/BYeUQByi0FLOJn9UraasnkFKxyhm46VoZSoMyjDcQ5BhOPTmtrxq1n
         8SVmR/Ei0/596AAcQuGE4hUtuZB4KHiQBfFVeRdy3+uCWsrqMbrknnT9ruiMma3FJs3y
         pb54b+wfuUTS8jciA2B6dIRlj63YMXbAjiOO3f+byergHGBcsY/Dt4dlreK3cJmltcKX
         kZiv6oZN4pZ/SJFcZ8NJoxuibInN4nDSGgWYzrEE3NF1M5+x4AqDW5IjK3AV7F+yDR+f
         cCZpQf9UUYmU8FyQS6xRfG2OHFhC1Z7RWNBWqDqc4GwrY2+IJmqS+KKUCpM80qVKZ3JT
         oQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073791; x=1796678591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=dPHB3JpSBOqmL8hyThpJ0OfhsG8RVH9CNbTQGZsJ+0vXG3DOcn8FvW2ZkYd1fIkidD
         xSODRiyVWrssTrZaCzJ/3qn41ziJJvslk6o7Y/2sEJE185f7R1Z8lZQfhttof/3xB7kg
         /XmVXZwkMp2CKfXdc9K9ZmPolkhCYhdKEOWP3VpNbZi+FnqeLqyirkEZrmzBGPILmaEj
         NJ7Dz0O456Px//B/Az8x3dDl7q3YhKbh1ty6jH1jpaLQgWheJ3VKPsiO8B8qy5xQ08Of
         L0f+k35Inqx7TH/WHSVOfqthMFJ7Pz59z90CP7jh+OFGR8OrHODyrYNuA0AZVZrr8XSF
         PYAQ==
X-Forwarded-Encrypted: i=1; AL+hErGlq6E8tG1p/IHiw/I4UNrdPdyi6kcqNBZPlxTW5eWSpQA6kPeibf1jEmyIfuu12KPnjNjbkXTLtGtf@vger.kernel.org
X-Gm-Message-State: APuU4Z9aPPS+GYooMCeBbAJB9qjwZv1KjnJ/R/YalydKu+63O1Mb4vVz
	bcQ8fgOHsxExkenxMOzY6Yx+gc/FNGDvm1WO1ieIkXAojEZiV4acWPt06qGesDkIAPsT33hMWcx
	Ur0c5rCkzkVx/BaahT0WlkU/teS4Ku5Lm7WSbeTwx+FkDes5NIMPiuWReNvLxlj40
X-Gm-Gg: AZFdTZeN2X0y9AKSLa1945r0+Z2e4q7mLsZDXO75t8N7nkojOJOVIlRDjulthjVCX5z
	+rIUGtygHzp8uELjff4xq7+b/IrZhtMp9zLR/P6kcoFeMHRze8RoWL3zwCtHGqgFyzQU3v7kGJG
	Lswplk8RgIFS8daTj0fmkAhj/uq4MD3QPg1C32BaBgwgfsLxR16GcshyQVdtlcFQlxq4btmuxOa
	2pAwlwJ+3LifspBiaCr02DHstA8wf8WajZ+R6cP29Dr2U/F4+nv46Xg/Hys74NqQWUXri+hnTJo
	N9xaoQUnYbECKL2GgGcguBwRdO06COjsGYsHRPRDW4YSAUYoIGQCkxZZQK8AzYRgv92JfeAtB86
	j6oCcNYxZCpfyrgMMigBsM1NtiS/5AELQNrEe9Xh8VCWT5GHpdIjsPxCAxjzvFNEv
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id af79cd13be357-94a0168ade2mr2736199285a.19.1796073790433;
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id af79cd13be357-94a0168ade2mr2736195385a.19.1796073789929;
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Mon, 30 Nov 2026 21:22:34 +0000
Message-ID: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de93f cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=NEAV23lmAAAA:8
 a=olLT7kOCJqeWAwkjLx4A:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXw4FZudM1MsHz
 fESEZ/bXnYU9SI8ijpgJlLMKQjI5LeIPrAFmzAh27y0Q1bO2B3N8KE1LY6gGmguGDA3ppsZeMBG
 oDbm6SKPbNU37i4lSyLxHWqlvECBPKA=
X-Proofpoint-GUID: 25JkVRD44Ryf_bV-SWvakilPopY3UO_r
X-Proofpoint-ORIG-GUID: 25JkVRD44Ryf_bV-SWvakilPopY3UO_r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX87jV/sWRIc4E
 rJOmSieuKtmyxCfCmuUOwzoq1bLbSIUR+QDOdD1GqUUyj4/iRofB4TEMnje73y0/Yp3O2RZiUmd
 KT9qv0/W4uL5g2yI3y8v3oursypov+eaGvgRQ1J9n61lo7s8y8RRIfRP/kXaqd9vOvG+4Gj5rOP
 5OTb5C1uK9VdMKV8fee0djYyd06H7p127cCUfkksybXN951nZEIWisxWKCGYPZ/u6Mc0IDSqYMG
 SFwFidiA1bld41ZhgyousXjFR+fZGWHUCc2dpN45hxdhyeDqcqmstvawAI7kuEFd89tpU5UIg+X
 5By2DOUjD/CBR9y415ewbJ7FEDe4/eBLErD0du/eDjUB/SvEq1EZQMh473Ioc7wKxIpQFaXSq+V
 T9uzxg7n/V7qVyoeSGAEOQRjVteyTbtKeqKK6CoUboWS8tMhVTUbWvTB8xiTRc6lUxMXztwn5Z1
 2TeL2rG68b3YXpKBEIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the core
run .hw_params/.hw_free and stream events for codec DAIs of the other
direction. The V/I data never reaches userspace: the capture codec DAIs
power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

How it works:
1. The topology puts the speaker protection (SP) module in the playback
   graph and the SP_VI module in a VI feedback graph fed by the WSA VI
   sense ports, joined by a control link.
2. Starting playback on the WSA Playback link also starts the VI sense
   capture (8 kHz, 32-bit, one V/I pair per speaker), so the DSP always
   gets feedback while the speakers play.
3. Calibration, once per device with the speakers cold: userspace writes
   "Speaker Protection Calibrate" and plays silence; the DSP makes its
   own stimulus. The VI module measures each speaker's resistance (R0),
   the driver records the amplifier die temperature (T0) with it, and
   "Speaker Protection Calibration State" reports the result. The mode
   auto-returns to Normal on terminal state or graph abort.
4. Userspace reads R0/T0 from "Speaker Protection R0T0" and saves them,
   e.g. with alsactl store.
5. At boot the saved values are written back (alsactl restore). In
   Normal mode the driver sends R0/T0 to the VI module, and the SP
   module uses the live V/I feedback to keep each speaker within its
   temperature and excursion limits.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps" rework
   with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to 18, per
   Morimoto-san's suggestion that the cap is just a placeholder and
   should be grown when needed. 18 is the exact width needed by the
   glymur-crd WSA Playback link.
 - patch 02: expand commit message to explain that V/I feedback never
   reaches userspace; the capture codec DAIs power up their SoundWire
   ports and feed the DSP via a codec-to-codec control link, and the
   per-direction SoundWire stream runtime is added by the next qcom sdw
   patch (addressing Pierre-Louis' review).
 - patch 08: drop const from wsa884x_tz_ops to match the
   thermal_tripless_zone_device_register() signature on configs where
   it is not const (kernel test robot).
 - patch 18: use div_s64() for the Q6 temperature conversion so the
   module builds on 32-bit arches without __divdi3 (kernel test robot).
 - DT patches 22-24: pick up Abel Vesa's Reviewed-by.
 - Rebased onto next-20261130; no other code changes.
 - there was a discussion with Pierre about introducing new
   multi-directional soundwire stream apis, I will send that framwork
   change as RFC for more discussions, I dont think we should block this
   series for that api to evolve.

Tool use: an LLM coding assistant (Claude Code with Claude Opus) was
used for some of the patches in this series, to debug the bring-up and
to draft the code and commit messages.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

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

Srinivas Kandagatla (13):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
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

 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  18 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   7 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 105 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 232 +++--
 sound/soc/qcom/x1e80100.c                     | 100 +++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 136 ++-
 23 files changed, 2150 insertions(+), 142 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
