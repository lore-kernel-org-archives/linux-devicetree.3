Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408243;
	b=aQ/BIswkzDzUypM/hh9pR6PNfpfJKVhckIJTqMY4d5QQWnJH+jlMFGvIIJWV1EGI2sjn
	 W0gBZB9G3mvwoaB3x5kzeejAa4KKRGw2LwpX/oiWMQfFpjzE5Php5yFGw2Jvelt7glAIJ
	 tDBp+ePM6+TVL6sLl6eOT3des214UBl0HX1/DsV6/KB1vbtT64u+wstIfzyk0xC9eQfQD
	 riBNStHTMP85WCawOfwIry39iRR3F9kI0DpL0vg03WKKglJGmUUVEMwTVgbhY4Bzs/a3L
	 UL5YxhWXwXU7wn61q35luRXInz8AOPYVNHGvA+UrpU2XUCQacb+0+7S2fqCpxdYbJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=BwVl9KPZClCSuB6baxS4gjpObVMVgBurw9pvGPVQme4cw69xUlkVp1u2uhoKFBI77Ws0
	 FqBG66YW/8iWkQEuQKXSsVLi7s5YUx/mK5mmVuZABXH/6AOBc+IDKqtIQ9NNXHTcGXRDV
	 FZe2hwuPqlwvQATACbrKwzCcNiBivGW8OwqQEtL2LMi2OaJCZvB6ODBsedNWXZuWV0AVL
	 w/9HWTTIlewThblSkNYycZPj+FtwY7iUoYDlpGekdmpBF1/6ociBQeK+b1UvmXqRqMGMM
	 3jS73UTZknrVda9/ipSspPdUyxqdC6ZCGmpVyzWNYwN/0bLPA7l1pCuYYVq1di96EUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvwkIKFd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6E360A263D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6E360A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvwkIKFd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lOwh2956199
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=JbBE6od3uNtdil6wxVcKS2kYKAC
	eZLoZGLcuW5bfvB80GDNnSdFUTUi6ubZ4YgRmK2DzKYUb+N4HLVZ6Y0qzwtV4ux/
	cn8c1ZA4G3OKZGWmtGAo3RtYq1cjBEeXax3GPRYc9dk+BZa20bn3JUxow3HJGH0n
	uAIWNfYW6pQrZzsSXhcbLN7ZNjI6dczbfOe84ByUPk6RXrqNVN/S+2EApB/qC5y4
	zBx91YuRXwi6XB/1wD6PThOxEYYXO8quwlU3z4ZJaMSz/seMdNvhnYUdrnJD+1Pf
	82q2lhwfmoxyQDwRwBQEwnro811JqAQICH6tc/ltsV2pJUDIbJV+x2p63pA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so352252241.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408241; x=1798013041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=gvwkIKFd+I+kKfEeN20iSGJgKBOBMKWjsN7v1TG5GUf1lT+MW7liOLFN8Mmi6c3snX
         ++/foMyZg6cluF7AOVD7RBFRVToCaygG4a7Jyq0qfwHrLLiTqbXsSE7lXE16EdIoIFHy
         QrA2DX57f72YkFjjPQaeUnomhn5vC+9okTCpD4ZP8Sx7U/hpIQxCBssIvcU2EfLZxPDN
         937BqXZLnGgdFTbT0nHL3elv34tXxFEAsl3u8Of8AMyrfQXcrWNSvqkGA6ZVvXN4o024
         2eoqiRa6JThuUnzB31apsdFz2tfGwTg4A+t7bfbWgDtt8aXRa8QfdaoEP83c2z7tQ7mG
         A8Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408241; x=1798013041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=xEFuYwFqAiPOw6B9dcFDAN2fKYhP6mcpWBwKR52oi3+A6Gw+IRPrsIEsdzbqlcdq6k
         v2Tzp56qnqD4xJ3xW0SQ8yfD4zZ+Ao83Gw8EwI50aMz3k/gS4AUSDzImS7f/pDhF2BWd
         f81yZXCx/dwRNYxszMQ3xMua6NSmtHkH4/OgRIaNFTIzIxO1gYGpnuvrebBBS9wyeUo8
         iFXDDeZrPkHkPBhTgx2rroYXWo2W5OONazvONDPg8x4u5CK3vttRvWRjA+aE18IihGL7
         M3ccBaqxcEgf93Kmi/XypkbD+NdFepNte2/Lxi9d2iXWK8mpV7OjEC3Z3UzJCmhrQZ9v
         gwmQ==
X-Forwarded-Encrypted: i=1; AL+hErEip4O8HbmjEnZmfR1l4nrStEQx0Ojc3VbxWPJBbjaA6rWmKncnNjh4ic3eabEfaWA7OzZASMZ4DB6/@vger.kernel.org
X-Gm-Message-State: AB4q+uFaUF9HOeoBo79qwdNYDvrFw1GwGzETAEqftkpHDJ9o5P8WfS1j
	+evXz0gGaPg+9SEEBjETHQOuqfUvnN/UnJ5vDGwUECNWBqoiCHLPg6Nl97Bf4x5e27/QEd83rxa
	ZhHFz63KbuN8Iz4Ms+vfutPFfecUCJG2PM86aAeQ+vZTZ2jNDMlOTzC1v9jX9uvks
X-Gm-Gg: AZFdTZeFCHtfTKHvL7Ss5l8Xv5SBDYY5coHgOn0bzZBFtYAVqWhaTCRhvidYo5rcepE
	PqTOrvyqx7yjMKPlj2lW1B81AdAhPERX9PqcA2FeUA4Esb7COlwboZbJzz2Vl1BO2GczsSJS5iI
	etTTRt2BhSoCAj87Hv/krChSW226RnR/l2ZoYSOju3281EhkB7vv0nkXLMcvJQz2SswvwGjDIbV
	QhBeS+nLUyHRYE2r+bTb30/VBJD7qC3XqOTAvDV3Z+2UCjFFmVDtBo39uqj1olcj1tCPf66ZaYi
	8bM3rcViLOkoTf35rRSFxNdQIc5rWNDf4P6BoKOdeJIjBeEMDw1xYt7vTLItXssZ6wI7X4XZt/A
	fOfEuuyCJO9HpyeVEYtpnA9Fz8kDxoagzc4mWnXjmsUgTmysxwNnaryW1cI4fWq6GwtkYPtW77l
	k=
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524559137.20.1797408241542;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524531137.20.1797408241034;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:00 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 12/25] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Wed, 16 Dec 2026 08:03:10 +0000
Message-ID: <20261216080323.19893-13-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245f2 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: XExZhasldyZKeZFm59zGUfdv7JRVhpwS
X-Proofpoint-GUID: XExZhasldyZKeZFm59zGUfdv7JRVhpwS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9iLtjKyPkwSK
 3fNjfAgAg6G08EJBrdaobSZMJIiTsz1hlpqteucN/5dWaBU9YojBeGD8Ev0xWUEReI/0JrMDxt8
 a60z9C2VUl5E9D1qyJgJu9gJ+fJIduo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX48lcRSK0K2lJ
 cRc4So8c1viVWySgDS0fxGXvNZ/864t+QO0QYcHI3JewDJ/Knd7NNj/Ep1qemzFWBu21pT6kRgA
 3JjP+kw9ocXaEejAM630jNVqsH4whvDAOaeS0lediwsp2VomUIohWCEKDf9XN79in+slg++PxfQ
 3XiIlgJofUFtsTeN+xK3xBumFdekFt8mwYYX3MCxWGu8/niRbg0ej6aWqF1jrklb+syBaxP0mO3
 Q6p6ZNUO6+5rpNIi+7iRAEEBovoRddHloVX95a/zp/vA/tR2ppxldztRAhjkkoI1Odm4QBKWdp7
 HK5vOiv3eILqHVJVeEesAvkddW6wwSP1Rxi4ByvF0CWASo+xvN7TCUJLDCugIDwxAi9Rzymb+ID
 ndV2cg/xVWQ1MvbEbWSRvWPZ0YPcGZUE6I2hq5Bk12UEN5IQFTldYWMAzwBeSiN4VKU/NmwKufp
 6qy74YL8ykaek/8EfmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

