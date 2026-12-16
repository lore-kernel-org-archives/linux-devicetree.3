Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408259;
	b=udsUFqRQFI6LoM36M5DAN8DxpC7PL0q+N0nsOUX8YIQ4NJnS3leOJ+roUJys6lCAfx8W
	 Xbu2tNxhqq/e5IFKHTb2WYpC5GRMddnXA644hPdNgf8uBHWxkhSVwpceInwJJjfibSFmN
	 siTCQ5M8h8B7nAf5zh0Xxt2T9s4BsaRdmphTVlXupwrojkckV/+E2Je6ptq2NR9L1dzuh
	 mwTe1N4Y8387xJJ9RrJ7gg5ihwbnrLAnOWYbMqeC3VJOxfJAjDSw5+N1poujkKiRE/rkD
	 vbDmjMmCjNQHu0JrnbImg+RC+09e+OWsiORDRG0BQDqjc/ZUTYJDYZhIcO76wwjP4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
	b=jCJ+M8uRLV6fgLNRkQvVIqCVB9i7SdmDwx8X8g/2BNZTaR6OU3RRFNXManXCWnHQKbNh
	 lWtuR9MKlAr5cY4bb/03DmicF14QRiWEsntaN1xLR8fNFRIZ4PNFuM4pPtv43otbk1FyH
	 MDn7y8+feAs6pw0EAyy23Xf57Ag+OVePKLP0wzTQykwD8psX1eeNLk9MGb0PKmdbLc0/Q
	 2kPC7m/rrkFwEfrTzoDuUJaRA9xBGYkYrHQhZHnsilmKfbDCUpY4bvPoLCxbbVESP2knE
	 uQ/BYehBbNzDXEymvuUvlLgSPiBA2WddS/oHN8MlNYsDEPE0/E/8iZyZHkBU9IK08Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVuyXl09;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E5760A6F72
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E5760A6F72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVuyXl09
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lmg82025839
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=H4Et3zRFe8t
	0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=; b=CY9VdVoUnWS8hDz/CKrfMbRUI9e
	SXhKhpw0x4gvDpPJXgL71V3mkq+D3wQzf7BTouGamALWdlUFhWxTuFZyVZoGkDhz
	bGgXzNnK5VEu/1h3Zgk2Hm4L82E87pCNu34BvQMSaJdQxKrQg+XGgA5ktlf3Lw/7
	1aBXOKIOTqv12xbGJfEpKUuCxLfk8OHneenEMO5OW7ZGKf4ugsGks02HbcgyUMcH
	WdcK3GEI9HLr6YShCK1I8eWzjVnisSfEBy83Z0ELTiXR5LZcC+/tqFmQWlnW/2sH
	HYP+UK5SvrcjRmc2PZCUC4kbhFXqHh95dENqT7rEb9ifwTzOnJR1Ch/1XJw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc37ee6562so314392137.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408257; x=1798013057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=LVuyXl09NE0PIJ+c0hE8We56mS+979qjYWjczX3A59X6TE7TYGIJo6qYn/jg1M1e8E
         b3BkJdJoecMxuVmdpsZvhj181utA4Tb+cAKYRh8wYfKC2diNggYwpudTHWI+zT5zWhSM
         RhpN4U6UcmZkvTIw34Mfsrk32ZPLsQsnR2A+M0uBEXbJLjuwC0KVEH9y3U7CHL8G9zyP
         E6cRiyjru+2zJoSiSwz1xGq9K8YSRyDIUDbD248LB//9BCZ+yle3DGXeHBtN9xsP8UFK
         rgdn2c7dXe/xcZbYdhu+tdRptWSwLU/WpVePzsWCM68RDTK1Z9Z1ttbHqoVob52/vT9g
         L29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408257; x=1798013057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=0V7/7jjtnHijqjVKhFFRV0Q4h5J5ZRM+I3QT74izfSUm4D0dd8Z7xkHO/leYtgu+aN
         qanl/OmZuDJME2mLbjaZDh+bWWBl+7s1FgZA96MTcwKFvxNa34l9UzP+vgvv11QnnhLF
         pkSNOrgA9jLw8reSx/ecnYtoD6csTZpFHMkahomD6WtPCxY5Q6P5pDi/rVBfOT/wDnHa
         3UFAlautrsGaJcgBzORa/JbEN8i1sUZN/AmPtF9d3ImreiEIZPfcMD0xWW4UfVeRnmsf
         3ptAhFRLZe2Yaw0pUhWVPTb0KOY/cyYQb0LHHOfjtDjfF00VG2HRomE5Uaecw6L5ei/w
         oVxg==
X-Forwarded-Encrypted: i=1; AL+hErG97x740OubF81FT3aH9fXDBTsewCMkmS33kcY0SlVba15OkrrTDE0T41oZM3mBV1JGRXcvsnwpaCV9@vger.kernel.org
X-Gm-Message-State: AB4q+uF7sZhWwiD4JvHSd77YTnqrT04zk3/pm6wzMcvrgB2Rmzh1Y39c
	L+jh5Xf3e6TIYEMaZOX03sD1Ft0eGTFrPVu6uKXOomVULWXLsDO+GAcUgzunWXDQF3+UOcjdrG8
	fALR1CubGk4tIOX5tdoylGxzCYsET6ESmC/W8dQxdbvR5TxkTVKUbwCK1HHQKVnuJ
X-Gm-Gg: AZFdTZeUXWqCQG/zeR2szU1vW04GTAKoWxxE7XESoSjSAhpMwhIyTOrbMuCP4Aqo2WB
	lBW/8yZI9mPGLwJHHeOy5BvM2xBSUMV3Ze138/uOGKPWv+7Px3JiT1cKWIMcrtQaq6FdFk/1wjh
	+U1IgV7qqj0DDPS9bkr0zMMjLFnNpYjH2cnzklyvfv1aHo7WdgyQwBubXkxWsJZXw4sy8DDDaSJ
	jJRDvmO8un2pdrlG5SFenaSChuro6YQrC1MYCxEm2Vle6X3gMoqD4zvdQs5sSeDm8EVccN/52wQ
	HGn0uo8y0DdWp2PmRiPtIZCUTaoBxv5bViLg4A+d5MJmn5id0tUelksVg8pKjOubjELTUrYFKmz
	eCfHYyuUdIQYXMweB5MKP0HQFNN3yt/6RYGTKcJ9Jvi6Ze5YuzPI1cFN9XpKTqqR4ZsFo4lbToX
	4=
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387497137.37.1797408257334;
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387480137.37.1797408256836;
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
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
Subject: [PATCH v6 22/25] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Wed, 16 Dec 2026 08:03:20 +0000
Message-ID: <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX37bGYdBqgv3+
 zOjCt3l8CaFY1Wlsk72P53wajvOvY0cPtn26TPoVCDvqsqAgIagnVU/hcHnnyyDyv4uIIq8OEKi
 Et8G9pFkccy15OXN784BcqXlmpMckog=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4sf9qlFLiEKE
 +2eMO8wkAsIdgb8y1VTeSIsqie99JOp44tbPrxhe7caAR0UOdcxi8NgP0X3IJnFOYhLMm7YgaAE
 d9i+ecWop/Xes6dYsR74nQmPZggEGJeEy7KWv11/AvHVp5ReFqmTkKm+UmJqG157i5bAxpU0FXy
 jynyfs6EK6MQjHV04y02uJgwJJFLAEnY0EPZAmj1RBkFKug5kX75873miXuEyz3UUaK2dx4E4Ca
 FZ5vWZpG3olyiopnFsWGNOHr0pbKBWIjN9Dmv65DK7hA/ElqrneX2edx5eUiSEdDqietVlObZ8P
 z8E9UCHKDfZnVDAKjm1oJLRUZJ6Ub3iogakFg+gNBl+isApsH9laJAHpdl07+7LKZXwEXLYwgZP
 lZNqil7IUixACaWErHnghohLtxXmBpCjWO5g43Nz9DTuXUqFK5QeLHQjhTHWm0qLGxS0edX6eZE
 JzNRTZEH8nv8OG+Slsw==
X-Proofpoint-ORIG-GUID: ax6_6nNFakJOm-w8DLg8m0cYbrRlwXvI
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224602 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: ax6_6nNFakJOm-w8DLg8m0cYbrRlwXvI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 582136b39fef..18c0265d2fc6 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,6 +164,49 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -172,6 +217,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -220,6 +267,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

