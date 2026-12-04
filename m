Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383901;
	b=4fyyhYgsdm9aiZS6iXU//UWA24P0NGwOBV0i9uqvk2WhTEERjGF1/C3ak8o4+R1it6+J
	 YZo1Vak/jzWTkRIER7ZBJV+hCxG/S+/A6rnMUoFLOY4OUV41FA5Im/1nEmzjvE3bjw4mf
	 ZE9Jn352j/ijb+Bx+5gG9P8ufR1AomoWDIjVLxWK5vz434WZZ40+0yFuZzcmrcYPjmX8i
	 /gIF2ZGwWtGpYORePedqBogs2hNQxYA0++g8CARQAc3AvSRtduFLzwwhLRnaPk3DAm25s
	 qK6WWGCeyrPC4wRgwwzKttDZ2W0ZJA23efGI5kps5aqPQVQUpInWvUsOD93Fvy2gbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=vQFjVxmxor92ciLccDusvJeHu0YF/+btHrLIn6D9x1DdE9jw9wUFFjgVfVDZjqA47Vpx
	 PmTtWvuJ2x07xuP2VJE4Pb3Z9/ocsI8iXga+PuE1twqiwOzXHO0gbs9ocYVpnHQs9KWmU
	 HT8cE2Gtv5kg7Hh98th+uj7OF8rbFXfGijgmO043Am2sFFtabSDGVfJoF5MVQlfFG8thz
	 fScvBMYFR9/Rov8hxoYzApDoMSZ9fN5taMuLdkXgXxja7SgcD3FvWZGV2pcniecc9K0eH
	 91BdfI0VoSVBf4+DXa0Z/XZDFTzS17iIyMO7dI7RqpbpNJcMVGTMq7LwbJbxANICOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ACF606A684
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18ACF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BILrb839932
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=Nu0GKkrGg1l7NzbI2RjRJ1HPhUn
	E875yHzOzkBuwyb9smTKUZ4P75yJkAxoH7kMpPWdgnQuIMyYeOsyaifzKE383bG2
	Jhq9E/4OdQRrewwbg4tBf+EXxr0595IVFMN9eZiVupBj/ZFMhFagldDAMctdDjTn
	s3xjBLjxf+J+0SsV/2w6PRwhY1jVnRyYD2D23b4rhT47ESphlm82Lt8LSo++zKts
	LszysNVCBwrCgHteD64gcb5FEwfiyN/erP/OoQXu221Kkz/hytG8Jy9/9GSg5aun
	onelrMx6qMj+/bUxdfKqwPnpasLDSdvpDDZre5wvmVfqEweLuahfJ33mI3g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps4an-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so137151685a.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383899; x=1796988699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Xi7JZSlVHsVp2cZvTlqKD11+J0hliePxYT9BHBWyHNLvKUvbAl0fs6MOIUN2R/AETW
         M2vHbhaToA+3dQt0RLnwxy5KADbzZxhCLfEnLaq2ODsoKBgKbSaSJmaKgX4YPgLZCt/A
         8VDm8zPZo7W4pmzk5/8sv7emit2sRCfgDsNZMmAeCh8oUIS3atKRwQEv6M5D4bMbKBq8
         P9H31QSQ2H/daP6MXHS5kI0ZgGnlvjxjOO1EBg0OLFhg6NKXB2DEPK5M2k6Q/c0B0rQC
         xo3/eWuPAaiXmgObdeW1dfS7o8WDehCy/fqJdQZeT5cvDAszVIRlpuWH4j2acI/s26eA
         Zjiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=FrrucJXayjOQlxEJ68CbhRHknE3f1q7+D+VN5CwitOtVjEcd6B15a7ApumSbiHn6Tj
         vSWeyZgXF+mxGsfxk3xr1NrgrRWJ3Jbw9zcRT8kpWbl7KqpjOKP+pqSFcUAzdSFX5+ug
         Loc/AJZK1U9+bdfq4Gyld4fQATOVpSVzi+NaAxLO64ZLnDWVeIYi632/605nlDfOsAMi
         NnnCXu9zRpR6D4kvfj2tcXXNbdpF+0/R4ZfZ+nmByuoDfjwxoTzcFsINtQ7MfzS8zzSB
         zjWwtIg9H8KewX3h96krLctOe1TSUIv9bFLkwmbqIapeDVynJ2AQQVxa5ehooPU0tKDS
         MGfQ==
X-Forwarded-Encrypted: i=1; AL+hErFsz0uT3XSkLLBNPy+N/wQia8rnl99uhNii1GAkxah5mHnaKBpTc2GyYccbGEfdCJFAIsbdw5hI+kuP@vger.kernel.org
X-Gm-Message-State: APuU4Z8QILOjXCk7BBIBGKpOgKpfxQjz8XTSSvnwQSnvL70Kff4lYgyu
	JTAPVzJgteqnZ5oRbbqu9AVERQn7EHlrKimy+URe9Z8KQOJHzGVZHqsMkXIHewY3tgtX2yP/BTV
	DSfcyI4OMUjVl7DacUTwR3QzyRBOiRAp3fW249A58pApbSPHuXuZmo1MpqxdQvvPx
X-Gm-Gg: AZFdTZfcJVepoyi/kgWRWnJ7CydOK8RJjU1yP8ChP+//tDRAWY3h3RPLBo0f7z9zQET
	xuaPz17vAWHdSZG9rnbQdm1r/WCD3yU/8pOUC+zkOjfcyuvAG0a1h7Rd4kkkq/Aoeauxdq49NCC
	UhYgZiJiQ7t/XCRG4dzYeuzdPv4W9PWIa7EH9TDEaOZiqnO+Qb9dKzn8nbJe/+rYahhRUKmXQKC
	bYXgGwCT7bmTgsiCVbzuW7vQcRu066wOhs8j3RKUWoVcaLpdm1GapSCIes1JCYNVxHKvPMe0K2t
	NLIIBoYD58VNqoT6KEXy64KitQpzI9T9MUBZG/B+H5HPfKmBBPc+xP0t+y7HU891M4/eSi21PoA
	4+jdzjaw01SBDa7lnLYBC3KMDBor30jgrm9R+dQoR+3OVi5ke4A==
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224972885a.69.1796383899420;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224969385a.69.1796383898986;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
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
Subject: [PATCH v5 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Fri,  4 Dec 2026 11:30:47 +0000
Message-ID: <20261204113101.1141644-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4Hk1Br/W4QOu
 DElw0sP4ceTM2bh6+s/j2NYRF0r/yZbU9riObXYUF4QLbcJNUqtksQAFPdp0Y07pnj38qfX7ZRZ
 FqIkPhCAKvhryKQZztNWUVre9L0XmidNPaXBS88X+MCJp90wY79RJirTH9JHAdJar8uLBSsjaCa
 djno/gz47wJyjk8MAxuvCa8ar/1Xt0PWYOj9rNVdZ8PrZXoGJJO6Q8tue+rejRyHuabJ5qTH0n8
 u6itooylRBnEf9PO/vubON+X+PEjd4Ws4wFUoJc3P51VWxNP9whz++LqO1I/v40ocVG/DXog65c
 KVyusGTNe/8AVV+riSpq4mWWGVITT7i4WLz4i/PIy/nMc4GwfhJxOzqTSh8WVp7Ja5xJf1IzRlb
 QthQp8WqB4867WO7icMzdmlNJZDv+oUEQ2UabRc2A1hJgbkpiSFGQoluhmbAUw4jUc1BB3lFm81
 1FNeLnDv9mH7SdCHbMw==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a49c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6nfJlh66l50F
 6OsY0/euGk95gluhuBCGJ1ch47z2rpzX2ZyA4FyEzom0+2K+KYsWRSCs0ZZUrXh1f8Mu3+yENG6
 GuqknPfKyZB2cNAQ2+RhUA6wOApuGpA=
X-Proofpoint-ORIG-GUID: UsEm-DUIV7yjUIMCT-oXgcl1uUC1w6s3
X-Proofpoint-GUID: UsEm-DUIV7yjUIMCT-oXgcl1uUC1w6s3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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

