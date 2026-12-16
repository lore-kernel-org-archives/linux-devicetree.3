Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408253;
	b=u0eN9UQXwjOMtJZSukv6M7h1bWUqXqK+OfGEF/y3mBexu6MgKg6C3cIP+S38TAUpKpeJ
	 ODQ+HbWEOO9HVwoSkhi6vrBIF5FKUPTY0IJXgKfsNAdqEDLhEGvwWXKUgM9NxqWZmpjtw
	 FEL3sz7GVOkGXS4kbJnDjxJMJRO80J0ib2tPtAIhL6zzv5LiCCkZECI7TlyFosKCoaFuu
	 VjZv49G/fiB8Ckyk4i003nr4xQLTuXN9XKOgRe7CK+O50qRtJTSk2tEElqfVzf/95nSg4
	 QLxMEni0OOloGm4vgog2EmreDhomtJCrqKqjELyedoZNT00LPpSb3Gs43MDDm7ls1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
	b=JGxHlJjPYI5jF1uXYO20Z2QFvOxdLyfvaxLri1zZTCWDyMwXtlE68/y/27cs7I4XBPvs
	 DRyWjKLOFtCblM+A5R0rUqYl0mkbV66rg/vOLa44ik4HKnpcnqmD7ouRsIc0JRHb86hVJ
	 Wtly/4X9Ko0oj7PyLWEL8F9i9n2tn7SuCdKUz3d78A+eDKfZols1iU84EgCpPPx55+fXf
	 lX4dnQR0oxafI5vCHfWFXO0E3bcew0XpCP1aN/yuHO9334d/AqH6x3QKZBN7MdUDGj7VR
	 w0eNVbYWkDNm0tlpO6U9/WbS44MQXEH6sn6At34caZEOkAh7yQYocAwdDxXV5tJOcbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sce9ULv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA8B60A5BDE
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA8B60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7larJ1573758
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bRkTMard21b
	7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=; b=Sce9ULv/vOS1Ot5tZx+G+RI4Q9C
	pjpDf6xsWHVnv6xkGdnRbvbGnMEx1fbygDFeaKZsMpNq2mb5sRsDj38us86Q69HB
	vG5Eq5r2aQkHdQ0VcbLhuS2paU1gblCxKZRQl5FCcoZrO2plClYx4yFzCauCzq1V
	cYKjRcJdc54LeZN0+5DYlLm4ZA3wNHWQd613ifG2O7bESueMOUeA9yPJaGo3DyCA
	imD2GGSddKT5+yWzmt5r7iPhOUdbkBui9rLcis1HiGBbN2nHHQ96tnuy6G2IBdDk
	3/MpM/j9vVOOqAl96xY4ib6y7Jdw5Ec/BPTerNdb/CDFsHb3AOOttNTH5Ig==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8upc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc48fbca26so235259137.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408251; x=1798013051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=LwtPH6FOijswDCKtBwKscesIaMWE94if5og7FZ58bDpiudW8tvoXJtWI63p4Pa+b4y
         wQlqnCoUkxNDw8dQ0NXlyZ5J0fCnQ6tUlxtFzECdHJuOlYUcGi0OUdB4gi2zJPZOsI2+
         3mlMlc1Fz2jmP5yg5gbnwhAPImXpznEKdNfoC5yYU7N2M1uLaDA5MIqjk4Kzd80kEEEu
         p0IeMiq0V622F6zFX/LmbjVx0Uq14MQpxGFYdUSo+MJok0k4ymHzPkDUeyKGeYYdjjO3
         it+RCRxZnl47WYMKOGkx9yxZ9EdMJPq7ZkpxqNsjH6iNTZqR88+xE4zH4GpmK97hbB/M
         lJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408251; x=1798013051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=iYYvbQBYqgeDr+E1VO63hhWZzG8kQD+6/9dh98UmzYKol5PsFkRUldRYmiYVBExgVN
         8YmVe6lwy3Fn00beZyfBZs1poAIJkiB/PwfIY0kiEHUhQff/iUal8HjGOEmEzRMvssDG
         rpeGPlnwES5I4P4AxEizcAjrdSO2j/SP+8PxtTnZEkDe6mz+icXRrFtTUoA+7HTjoNBf
         T89PlOsD4B55L07cjrTSAp4I4XfRpw+fZ4YFwA9k2smgbl/Zk+ZlqkBUqUwMtxUnroLC
         4GMiehPBb8hoMVgBoItpq7PnZy8onUavYEFA5sZB58rjeQYKRuEt60oc91iVTl5PQbB7
         bS+Q==
X-Forwarded-Encrypted: i=1; AL+hErF1Qp7FmIcKoU9+UYk8tAvsQQdEaztkRSSk6gC6TgFdqkhJdYuhVYj+c0WQORV9fjQFfOc1uA/JvGIk@vger.kernel.org
X-Gm-Message-State: AB4q+uHm3gRWAsUWVO44JLoppvr4oJ48UrAsHI6gde1yq2ZcG69r+8k7
	jbzBHbOFdN4l4tB8O2ZEn7vTdNzLL3cG55pxIn7aTg9w2zxRqDLLhGivL3EetzCG0Nn+8rWVaOz
	M38QoUPOetWiZxxNfaEUHhbnjxgjf5hvSVvduCpXFpvi0v8yACb1kejErsnRz+8O6SaXJomgf
X-Gm-Gg: AZFdTZf95HrvFI22D+UsfFItdLIT6qttOuG3jc86Etg9FTdd0ktwBIXPJ7VAqmEoQr4
	LWWZSM1E747093NTVu85R87M038ZC4t8+vDUZxmm+Md+xYlFXFG4vZnATwRAaUwf6yJa8qiTxSQ
	seM5jLr4zQOuRyhF42fyNy8v0ghXHaLxugt+c7zGPseqmoQM0VqwsKFG3BkFXk8N+ri/7AAfNO2
	9VkO/10dLmcRAmNo3SdvdfrXlzdjcBM73vLo+fUG2ZKggww50Dk/bXjMBd8R4X3CIiLm9nSqhfW
	SUDR4P48peojSfGMVdN6DJlgGN1BDKmWmjsDNLxc+hrmp2oLlsLy6RiOAYofZ/tB6BmJ7tiLHCI
	Hp1lbOiv9+VYftTyqsLydCVf1MADRmN1OtSzX6n/JGOc72Lg7fO38k6ibsRPOBX7HTwYycsyaUk
	o=
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426474137.23.1797408250908;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426466137.23.1797408250502;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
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
Subject: [PATCH v6 18/25] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Wed, 16 Dec 2026 08:03:16 +0000
Message-ID: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245fc cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 5imWbT1-3H960RgLGiBUZytgsXggxEZJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX40nt2AgwctiN
 hEpD1/BMaxByZ07TFf9odwwklXFChEYoZfgMbhCSy+Dv7wSW9SwshXF3TWuI3pybBgktLf48y76
 t80X+NGfpWuK5t4o6dU4aJ8NAbjxJaU=
X-Proofpoint-ORIG-GUID: 5imWbT1-3H960RgLGiBUZytgsXggxEZJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6KOoA8pf8Hmk
 9BfjaOuJef2UszMSGq9cis4HzFXlij9OJFj89k90xSWfVzX/WS7/4VDfR2xEu0HDZcmRkSYnevR
 vumyiiYFEZA9CkNsSm4XqpTaoRHUo7iAB5TZ4GHT2QK2thh9GdvSFG4ZRqtLeiiWiWobh/k5K9F
 4N5MmZ935EVn/M4zPf253mQGXcdgLJs2l7StXw/eTjDk/5GW2JoBUjBGMTJcUJ5zxaohGvch7of
 9AaX7XWAHmVajTGJz8GkEw5GHXcgYQY5CkYqMvcix088/KrNJ90kNmVcOYLfjPW5Sxp1hubPLfi
 3Pj8x4Xwi1JsgImreLdPPGaDBrTMwlZBu9Pc9j0WfN0xyq3Zo165jgj/wVKKIls+37/EAkdk8LO
 aMf+aM/OOaOHPxLqkGRr6boDhmI4YCEom5KTYLmPtLOvYaFEnQ7GxQ4+F0LxXPEeULB945Pr8YR
 60SoMhPFY6HGTs88UVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 19cbb6098fe3..ce6e807079af 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2162,12 +2162,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

