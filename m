Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074278;
	b=RtUTf86qDeCt1+a6a+tta3yuDgTLR61DYG4Z7zTcjX3hJCqAqTgfhZbCqokuOnG+zco7
	 4CzUvckqkPdTdcW8svraoi48f8k95baeZK5OpT4sku70HdAuR4t3UpbG19Ps7PRfb2iFS
	 VL7MXvBDzuWIz87xV8jgAHCDmRF/QWfrxQYQG3ERw2ErPOBlXUMtnZbvUkjFl/7VeqZed
	 mO2YG39EBNU8fmsj+o8KpBFevxE4AHEUZm/DVGcoP4TUNda3HLdL18GHifLDts2dHnlAJ
	 ue+LmYJhPv9clUquDlR0KGBPD0Fgc0kVA4P7ODQsGA5DH3lXExyYnMsEdXCA942DkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
	b=Z+bqsQKdbw4XKdsMCM2Y1z9GAr83DlVMzDjBSHoQSIfh9dddgnl7nz1ClxHfaSgYbbiX
	 Wy5c7M1RmwZUbP5g2qmvYH+TDqnH3ipsnhXZOoVZZdIcDMD71DwbBWb2ZLVRih9MSYOtA
	 lEts51Vy+0DZ/KDszFDeIvQE7rsMIvdbNzS9Blzqoc2VaM/1/T7FInkuODEFJsRYUgzy+
	 71aOZQV16h2n5ZoE9ehmv977JGeXAugAq2/GFyIepQeMytRpECImUe++VIZdDjy/pEXD9
	 RSoSpN2xUqR88dxAo+OeI4ynlwVPfE8zVJ0F+tdveZrPJ2izEinFG5etXtll+CXWveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="g3n/EBlH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+nSs53I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA824606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA824606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3n/EBlH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+nSs53I
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwPsT3812004
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=; b=g3n/EBlHlaUDgmq5
	bVMy7BmlTrPDatbhgCb/f/vLH5fnzi51DPLnG6/jKQJh6YesFEAxAKD0ygioQ4Ct
	6V2ejWlk0cxDFoEsi+YtJuaue8/HvFe7UdfkAy3Kqcu8PVY5M7JEdI3rNdHtthD7
	vR7Mh5Ll6a+VJQN6lNe0MVeyuiuJ17AosPT1+nr0oeluhZvObNGBRT0FZeYxIvj7
	IZDqpEDh497PYWjpF+3zu7C0UEXWS9ULbE+fN5VYxfjFU3+KDrxXmb09ac41+O91
	I8+yWSkKn4AIlbIvpJSWGeCnJRwG/bru69mD7j3Egt0+RAC7Sa2lJG9Y/9XR6hH8
	YCmvWg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3e6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so5174794eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074277; x=1796679077; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
        b=M+nSs53Id3N2Jq0fr5IHxHwa/z4crhpPKrgTBOcslTMm2B3FzJb2xJ9nOiLF9l4IBF
         j+Z88Z2UCeKMUic0S5Fw2uV/pAnuOHG5t2vwcAIPFW+Xo0VZwhqzrumVYCFkLxRfK5XV
         brQdY2RYaOClDc55g//m5zIsf9stJOmikoS7ItL+OLyDpI9YXFClvKgSFAqC+x8v+Fiv
         TLzVP9cTIsTSSh8yxRx2DQQJvp4EYlBOGyJdNsTuY/JpWgxcppkvodIOKXkjEA7Xjqpv
         ajfxbH7onCec/kz+qxuyNsFcVzB7hun1VTG4P+E16YD82tbsKDNV+UHUzN08O98Ot+ki
         ncjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074277; x=1796679077;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
        b=J3j9M/Cj4kRYhrAIegdRbEZpdWRw16OTo3pQdRi8tBGRlvsrNI397q9976Ch0uGSdr
         be7og9KHPrtlItFd5Se2nZn4djYUIu6bIhnORh2vOtn6pifvU1V3T+YAJwuFS0U95Xzz
         lzTK5N7Q+IyUQ32HfQzeR5ueOJNtqbrrZz44fiBobT6W5WK9xerdxPznFteHaTPT8OD4
         fmlI8fo6rsq5bWo5TuQRs0X0t5cGmStuZMyGBL9M7eATmWXgrbwasPuDHfBIsU46deVe
         4k0trcW+upXOZRZ89wN3di86yEV40UqQm6pNodljvbwzyT6mY16lJVrXDu1wMIbJsZA3
         bLZg==
X-Forwarded-Encrypted: i=1; AL+hErFtc0q82gb42adsgVcKz2+Fq8cvV1wsOqCGXbbdR7iHYIVBsa2uca1bwNR3YX04gcurFF6wUv1ank6T@vger.kernel.org
X-Gm-Message-State: APuU4Z9SoRWA5filQggZkUb+cbwXbJyPVZMlsgN+bk7ODnAudNEQr3fR
	cCHiDQnkRFslyKiJ/099FuXkA+KUkJizzOIsU/JBO2XlzFHgIKw3fJ0v9RYpCKw0nv43Bglt6j8
	fLNQ5pdpRUoDKHrzG6Zyf+XJ3gWiOoebEywv+SonFvlTdgbHzW0zhpTsRm9vXC4dnukU2xvu6
X-Gm-Gg: AZFdTZc+A+e/xDyz8RkXkLA+If9xWCK3im5djaHHl6w4c4wtqOMHi/WAvZKYVB5I4SG
	2nh5AUxIt+VFRCn9+r463D2xJgLgV14lOBskqaak7tYn02lA/k8ENctvu174HeXLXqzXDvLYipE
	QXFlgyAEg3KLDeICH5BammKZZ8dbyzaMUltDZv3sTznuNdBL3a8KJKPprGwioGk3lkRqwf19xVn
	AuQhz2dGfdMSjibzzFgWc4b4cS+OTe/Ll9OG1YZuBIOkuRXCDINmLZtR8008FNq268KspPotRI+
	rB3HaWIVfreVhD02iiibvNPtsgtPMjpDgQxeOA6naSHlOKr5peKckUE1zsd0pPoUnARgf9bPbXa
	hKNoDH7Swn7jV5t/ojQEOwoO92kh6KK1t352i2J6KxE4/mOiT+ZxsQ8ZEuDGHZb5rbou8eYNvyo
	g3VaaSB1Da
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr24657930eec.1.1796074276437;
        Mon, 30 Nov 2026 13:31:16 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr24657902eec.1.1796074275913;
        Mon, 30 Nov 2026 13:31:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:35 +0530
Subject: [PATCH v4 2/5] ASoC: qcom: sc8280xp: add backend handling for
 Shikra sound cards
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-shikra-machine-v4-2-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=6269;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=vF3NZisupceIplt0YoMqOMWscED+pSkry4UVd9DutxE=;
 b=PX+rLsil7tpwBBq9u+gbTYpBjyRG4s0GXpc6l/HIxvZmeuQVZ/zBkPvBIr5zIgdoHAoxWAN0K
 CP8dw5YvqI1C6crEFBSUyuAO2BFJtuJ1Vi92wRp/a6xxrFhlZFFh0wB
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0deb25 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=t_tmAbmC07WJz_vCYN0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyVhieeApxPi/
 puatU4NfB0j/3xX4E68cpkAcDSzYJcX/97LiRY6YwDEQKtbP157PsLCj9HYOCE+q6mionBPePPO
 Q90YUlTVqpa5TEx0cmza/ie7DJ6di6w=
X-Proofpoint-GUID: BY7ilJKvuqtLwFNJ0ySpTCZSvzPUBfFZ
X-Proofpoint-ORIG-GUID: BY7ilJKvuqtLwFNJ0ySpTCZSvzPUBfFZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXwQWFkA6bC54H
 SO+lBo/wFjJJrAkgsQy0g4L2cDrI1Mky8lSEdCCZBALuXm77vb2zNI8nYBhPGk4VcTMrBNnPIxd
 sekkCIuns/xX5rxI/gm8LyXAJKMxv6E0UUJ3e9+cJ87NwwW62Ms49gaPtLU7yUrWQf3rMiw799d
 Xfu02B9AGKY4vayLnbJ08HcGZzGo1pgWnfJ1FbpuSQGdkrJvdg0wp2qTPwZ2SSWwdlEHK92gQPr
 o+TzoWUR9fCrXKqz/OvX/xkxPH/yCmXaB5vvOr6HgGOAFrapK43eGsP4M9PiMPmVxmEq5X+rT5E
 +eeQVWsjQ9tNbmuFt+01Ze417plD2MhHT0sC3nakOZuUzUwUL24wMHyQjbcGMgHpItuha2OdiGW
 SlLmNziN/DASXNv2tO8cBBn0uvDAMLwHGqUFIFBp5e5H9WZIzmbzizmfyr50wBTV6cwBWvUxAkt
 C7fk6nVxeHlaBph1rGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

The Shikra sound cards reuse the sc8280xp machine driver, but their
audio links still need three pieces of backend handling that the
driver does not provide. Add them now that the generic QAIF DAI ID
support is upstream.

Shikra routes its VA macro capture path through VA_CODEC_DMA_TX_1, so
handle that DAI like the other codec DMA DAIs: treat it as a
SoundWire-style DAI, lower the backend channel minimum to one channel,
and allow a WCD jack to be registered on it.

Shikra CQM drives its QAIF TDM speaker backend with DSP_A framing,
while the other links on this driver use the default I2S framing. Add
a cpu_dai_fmt field to the per-DAI board data and, when it is set,
program it instead of the hardcoded SND_SOC_DAIFMT_BP_FP. This lets a
board override the CPU DAI format for a single DAI without changing
the default for every other DAI or board.

Boards that do not route audio through the DSP describe plain
CPU <-> codec links with no platform node. Such links are neither
dynamic nor no_pcm, so they were skipped by sc8280xp_add_be_ops() and
were left without the ops that configure the codec DAI. Attach the ops
to non-dynamic links as well. link->dynamic has to be the test here
because qcom_snd_parse_of() attaches snd_soc_dummy_dlc to DPCM
frontends, which leaves num_codecs non-zero for them too, so the codec
count cannot distinguish a frontend from a plain codec link.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/common.c   |  1 +
 sound/soc/qcom/sc8280xp.c | 24 +++++++++++++++++++++---
 sound/soc/qcom/sdw.c      |  1 +
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index af5cacddf67d..77845d43c219 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -426,6 +426,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	case TX_CODEC_DMA_TX_1:
 	case TX_CODEC_DMA_TX_2:
 	case TX_CODEC_DMA_TX_3:
+	case VA_CODEC_DMA_TX_1:
 		for_each_rtd_codec_dais(rtd, i, codec_dai) {
 			rval = snd_soc_component_set_jack(codec_dai->component,
 							  jack, NULL);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index ac4dfb2c2182..889543daadf3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -71,6 +71,7 @@ enum sc8280xp_jack_setup {
 struct sc8280xp_dai_data {
 	unsigned int id;
 	unsigned int mclk_rate;
+	unsigned int cpu_dai_fmt;
 	bool codec_sysclk_set;
 	bool mi2s_mclk_enable;
 	bool mi2s_bclk_enable;
@@ -159,6 +160,7 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	struct qcom_snd_tdm_slot_cfg codec_cfg;
 	bool codec_sysclk_set = data->priv->codec_sysclk_set;
 	bool mi2s_bclk_enable = data->priv->mi2s_bclk_enable;
+	unsigned int cpu_dai_fmt = SND_SOC_DAIFMT_BP_FP;
 	int bclk_freq;
 	int ret;
 	int i;
@@ -167,6 +169,8 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	if (dai_data) {
 		codec_sysclk_set = dai_data->codec_sysclk_set;
 		mi2s_bclk_enable = dai_data->mi2s_bclk_enable;
+		if (dai_data->cpu_dai_fmt)
+			cpu_dai_fmt = dai_data->cpu_dai_fmt;
 	}
 
 	ret = qcom_snd_get_dai_tdm_slots(rtd, &cpu_cfg, &codec_cfg);
@@ -176,7 +180,7 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	if (!cpu_cfg.slots)
 		return 0;
 
-	ret = snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
+	ret = snd_soc_dai_set_fmt(cpu_dai, cpu_dai_fmt);
 	if (ret && ret != -ENOTSUPP)
 		return ret;
 
@@ -329,6 +333,7 @@ static int sc8280xp_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	case TX_CODEC_DMA_TX_1:
 	case TX_CODEC_DMA_TX_2:
 	case TX_CODEC_DMA_TX_3:
+	case VA_CODEC_DMA_TX_1:
 		channels->min = 1;
 		break;
 	case PRIMARY_MI2S_RX ... QUATERNARY_MI2S_TX:
@@ -388,6 +393,7 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 	bool codec_sysclk_set = data->priv->codec_sysclk_set;
 	bool mi2s_mclk_enable = data->priv->mi2s_mclk_enable;
 	bool mi2s_bclk_enable = data->priv->mi2s_bclk_enable;
+	unsigned int cpu_dai_fmt = SND_SOC_DAIFMT_BP_FP;
 	int mclk_freq;
 	int bclk_freq = sc8280xp_get_bclk_freq(params);
 	int ret;
@@ -398,6 +404,8 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 		codec_sysclk_set = dai_data->codec_sysclk_set;
 		mi2s_mclk_enable = dai_data->mi2s_mclk_enable;
 		mi2s_bclk_enable = dai_data->mi2s_bclk_enable;
+		if (dai_data->cpu_dai_fmt)
+			cpu_dai_fmt = dai_data->cpu_dai_fmt;
 		if (dai_data->mclk_rate)
 			mclk_freq = dai_data->mclk_rate;
 	}
@@ -408,7 +416,7 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 	case SENARY_MI2S_RX ... SENARY_MI2S_TX:
 	case LPI_MI2S_RX_0 ... LPI_MI2S_TX_4:
 	case AIF_MI2S_RX_0 ... AIF_MI2S_TX_12:
-		ret = snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
+		ret = snd_soc_dai_set_fmt(cpu_dai, cpu_dai_fmt);
 		if (ret && ret != -ENOTSUPP)
 			return ret;
 
@@ -544,7 +552,17 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	int i;
 
 	for_each_card_prelinks(card, i, link) {
-		if (link->no_pcm == 1) {
+		/*
+		 * Attach the ops to DPCM backends and to plain CPU <-> codec
+		 * links, which boards that do not route audio through the DSP
+		 * describe without a platform node. Both have a real codec DAI
+		 * to configure.
+		 *
+		 * DPCM frontends must be skipped: qcom_snd_parse_of() marks
+		 * them dynamic and attaches snd_soc_dummy_dlc to them, so
+		 * num_codecs is never zero and cannot tell them apart.
+		 */
+		if (link->no_pcm == 1 || !link->dynamic) {
 			link->init = sc8280xp_snd_init;
 			link->exit = sc8280xp_snd_exit;
 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 6576b47a4c8c..e19adb7c750b 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -30,6 +30,7 @@ static bool qcom_snd_is_sdw_dai(int id)
 	case TX_CODEC_DMA_TX_5:
 	case RX_CODEC_DMA_RX_6:
 	case RX_CODEC_DMA_RX_7:
+	case VA_CODEC_DMA_TX_1:
 	case SLIMBUS_0_RX...SLIMBUS_6_TX:
 		return true;
 	default:

-- 
2.34.1

