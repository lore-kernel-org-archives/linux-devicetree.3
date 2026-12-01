Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129304;
	b=Mzzed8MTI9MjxfUgA7fDWGOrqYfLZYMRcShmvzXn50ZMCbkePzv/cuI+HN/U2n/Tzgm7
	 eis8pjTwKngmswR7kxRtELbJeZjiacSXVmoz/crYr/C4Ro/Of4PITL07Q1xnoeio9Ya3X
	 3PJKc8j+W77FSgwSAoRhiTeB/ywXWWqxRI2AMGj8N5g59dlhAUnWLVMuv7AEOVAa0/2Ca
	 DCrhy1OqwwlNif9aQ0S0lApLvtc9+V9MABvEiC5hozOdC0DL0Jin/lXPheIm+q0jB7kBx
	 aL+HeD0lPaAJw9AyYvrN4ZQX7waCl9HGSNywIL0V1xPwlTkYMSk6Kz1p6VucSAeMVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=HT6LYBGop5Mb/x2pJe29cPovgc6YV3RuOSzSswtFZuCFQxXaSfe0DulTYBD5MQwTWOkG
	 3f/2So+yKFrT7e73U+iRNDYvAh9CTiPRj8hCT/L+PGiiEWXKhmD1J+86yc7Rix0vxFhdX
	 MjLDZAi28QyDtpo6Hb7VciXT2q78Zz43drlqK4bMsQj4TovXxZh4sabqyRtwjqTD60x7T
	 p32D4kvJ7EQeFN25WCPVjBGT6Ao7LaFuQNHx3GE3yHA3eLH2I7/AGvGmGMu7OAb6AKg09
	 CzQaz1YG77lHlkeC4JXhi3d/yO/i2Dog/SHkj+XujLi7qCuCX9V0iF0QKXXEVeQpyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8654460A383D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8654460A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQIZr827622
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2281-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso252136685a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=hzP07qmEA4hSJ5cKBmHYdanvyBYzjU+7qlGO/Zn8QJtB2JZ/2idumaSfiS7NTUUqQ0
         k2GPCaNPCYHu7yHtl2D3RE8JBjetrJ493LYYuV6ysNsSLcfmjH7k9NcMbvQisPh6CDre
         mqU4/KnBoB42N8MgcNOV5rHJr8nJgI5o9SO7SODgSoDm4jnWA26U7TopxvTeZCfGBA9m
         IEMgAxv+nSpgfWgIsCmQVW/TzQ335qlXFXHsn7MjEpToND29QcP4Uvk/Nh9qkh+/JveM
         m/BWZr+HoWNUXhIDcdRpQGgqDsGCcTjoIzvFOPDNkKoKOAmV2DeM32/0qBkrvWY/PMeW
         jZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=bDkqMkz/PE8ESOpInpCPoUSg1sblURGvGGKvGDG1lYeFdjVzrzEytQEj2K+98aJ7eb
         TOaV7Xmx7sGF0SoDpv7q3vngBqVdmshO8kpNb0wnUPtuKj71MfJmfB8h3TwxDvUXDfSO
         CkvhcYu0PGloOf3SmsyBz33QlR1fXZv+Ng8jl9LZuTzTWyXEsOTkWr2t7ah6SlcZPU4V
         7ZVKwEZE4KwPjnp+390s3Sgy4Odwszjk6RRT56e3eD5DNq/22lzho3/IwwDQ6c7Ps9eA
         ywJQGbCsGI7hNu4QDTlAKwwo9NizkgKk6PTcPAkR1GXf7mBQnVPL5zh4iKyWWOR60tyT
         loLA==
X-Forwarded-Encrypted: i=1; AL+hErHHTNtt0cjfdmEPfQdX471/tL2EqfR7PZNRYqlm1Uhm9kF/SZukm5HRYTgzzAP9HxupwvYK0FbQr6Xr@vger.kernel.org
X-Gm-Message-State: APuU4Z+rpuVA9ASOo+vtdTeniEp/4EeensTPR62AOuRvFNoFBGzMsjg2
	2CsT4L10uBhTyO+8v5DgIAWxLWdXq3Lnz0sNOy9DshO9ZzxtoliJrswKzXY/mu/RLVEZ4ACu3FT
	Ks8zwDCcujvifsox6Ybw4cXtmLJ+NSG3OWyWnBiQKBRTTYyQAQz2zB31qSAhw1KOZ
X-Gm-Gg: AZFdTZe6//Rt4NZ7C3+MNWF1qf2iN+XcICP2ZVfISD5qzXDbZ7Tb2hXYZmJVXKeH1y8
	t0746obyJSpfHSPPJGJLJ1b5R3o2QySt5Ve5j2RqpJjsN1P9J0x1en0eztDUodWWtISPqyicVM6
	YRdSjN0OUVMRr/bqw/rU6NfiPvPxMu7QO0lE4YrtxeWiVmDd8GTiP0JnOMwtoIDIsP06YwcrT3F
	6F0qg5dZao4D8VldbkoiGWq6L+qb1RWwrlTWBho0mhJYvar3FR18nSrk4Sr8NPvP1OBiLaTdvER
	3WsryVDoBDGJbbhdRR27Fsd2jb/T1IPVNGoIvnkSnPUYYsKrb1ToE5L5BYtRzzED6PyvKPJeMDf
	y843jprC//mXLwj2rKd2Uc7JGorAgk0sei7F6VcwOI0Fd4QH7Up3nll0fakwXXaBc
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674978685a.60.1796129302760;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXz5dW/a2QxdPt
 hIZRZRJ4cqt+Vqc2HlPI73S+YqQE/tJHXAxxITarWTxKgqyT8D+8gohDrDX6Y2BUfO+S51j/el9
 q19/y6y/TWoDjp6PcgOcOIM3U2ysdoRRf/EmTZl4fp+MB9/sm3+g4fihvhxa0uYZ0/Gg3aJ7KVm
 FFsGcs+6dfOWAECxXgGicYZ/v5dd/T9nu2cH0x2CWiDdHFmjmjS0qJxoMTFwSG6j/tIk2xPaWbc
 jhC62bRrRwN1IkW35zcy89Tx7/POXBcgaeyd7bR2zdutSkb3WCNuromMZUnRC5Jt60JfNsjFj7u
 IvpqesEJU7kzPHeVcF0pr/dXwp/S4MzIKr0qCL0Z0vLQ2hbD6i5XP8CDUOCpJDiUpEovWp47Ypw
 De9Ol7sBRSeUatYW8cQyPyL3fHRzDTHN6KF00JWcYwfaaApR+LDn/A7O+WGe3X/SL3OI+toxf35
 bU9v6OiTfc0fuS2B8uA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8XyACDErts2A
 AKnRACO7u4cin8kkNXQXDs9OgDhvKcX4BegQMG0ig1pIqu1UuTDMcerAhM756PTdlmonYlWgIIp
 OW9Ag16IrAS0XXQmVxIJR/ecm+iNOfg=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 4zzb0SZ2TvCrzt0w8A8DtFuC67xaNRFV
X-Proofpoint-GUID: 4zzb0SZ2TvCrzt0w8A8DtFuC67xaNRFV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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

