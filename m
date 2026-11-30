Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073812;
	b=wZFbeX4cEAdYNJhGfMHSTECnbROhnn8M+LqwOVjMghlDRPPYu4QPbseiJg7zoAyn/hSM
	 zQknxbIxiRgdj++6gtQcmA2K2LnggH6WT5rACbEiJzERXlp17XUfLdxehe+Xi4BtT7WSW
	 dOZDj4l2sKt5q+A4eMDacYiPl8NbYe6EKtaUbJoQYtoxD+CKKDBTK9l11hwZOTNoUcS1b
	 grSVC/kugL6y2x7fO/+eM0lrFbRr+qOYGn9XvCcWGbzEkFL8a3oxI8T4uvOoQRnWwvTzh
	 qW7FG25Jg/m9vQ1ZakgKMicTWFnWh2jHv8IOaYCESEU/WaPR4GQ2YFvRCpOSc1sQNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
	b=UktdtJwn52qbi/tbQDek1WQtZXddsP7gUFOx1K8qFhRjpoA4b3VcObd5y+xkpsql3Sf2
	 zJFtPh4u3ribGfhjg1C+Ddsmcm+Na9q13tv6veYSaR5dxCev0wT8LvO/tJ14wWrFkQsXw
	 zNs+zzq0LdlQYYPQtNmRHT7AM1e0o4dCg4MHbOSc37sd/+a/oWpZjXnwxSH7V0FmPHmru
	 cuFnEZi4bHALUZUQhk+/oE32DBtlEl6pGtXm3RfNoW/o1BGeFOIIhG2iZJtzUAul616H1
	 aGUlvqerrvFH5phO8X0KPb2iQl0WMPsO/guTAIeOwSSL67Gv/T/TRdb/nNmDTMVgUSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7951606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7951606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQkif3187069
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HpadF0RTs5C
	CcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=; b=Zc9Cl4hdOtHpK0WijcAHd/J1j1f
	cQbe1tZqIM/YoFvwjLSHFG4YhdT66KcgubXX0Qlhf1GhcAmeJHrMwltt9x1+xg/t
	kY68/i7cgKn8t5VIxeiYxJ6GjAG7GOTcEo45Hcl+XSEL78mBkzaql+wCA13pKePx
	PwelHXBx8HBwBRIvQzGahIl1h1rFl66yEav4Vf1MdJAwAXTlykmO2IdoPouy8IOR
	OnsiBe4moAZZf/PhRXoDH10FceTnx1Q4xVJ2kOJcZdyTGU4YIv51MlXlNTSE0LnG
	cFNhduH9xGl3sMZpCD1OGsVcre0IBhXh/B2Hg4nrgg7hRqvDDK2OaREac/A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9v1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so2363266985a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073810; x=1796678610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=g2elUVpF4ipdjgOZ4NZkMLHOLAZyty+6YkeJI6rz6PmEE5tGZp9SojQ9iomCNNaXbn
         XseqKzsUY2WQ6e27Vvcn4f7ZsL3CRp+spqDJX9PUQ8glg6TZ9eLHEw8f6Rh7HaD2c/9i
         GgEyBwXonNCMxv7C9SempfjI4c/rzjK+A6PMieW1E4kqQiTFR6J2sCrqMPEY+whAjT4M
         TIDBHlEI+bB7TovGRkfJHCD/n6SU/G8tb4RPE5mGzyNCQfu7dVCidQjUwg2P2KfAm1Ct
         J5BEtEz0w8HGU4TakMGgeEyvwVfXoBbCBlTA0jnkD+OxEJXst9DWOjRaTQeBhrvtf4rb
         y7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073810; x=1796678610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=oLk66ZrmKCDPMEbpczKMyhk4MaxGijLlNHZF9T9kGIrGh1/RfwFc64ipQCyMuB2Ls9
         yjkMaMBtoqNMj6wRPUKCyIdqJL5vV/Na8EjBX3cOx4Agr1NvS0wn9YcACrjRKVlABikt
         4d1BaepiipscET47lIyHRwxhR6GYuXNPkfTkMQ7yXDRzpuplwCJ8gDehtGqE7A5R3gBk
         LhPw+MGMyB1WZWssoIdYdOQrrsABTyLoHSnLilbVoIWcs7p4ZhaIRM9WbfIHtkftr9Nw
         OhLHzxpUtrEpLrWSACCRdM2n7+10BDztRcz6m9lDCKZJsOJfu0Ip0lRwiJ/5WGfpG5/l
         PsVw==
X-Forwarded-Encrypted: i=1; AL+hErENut4gggAeWofNl/7iU+O68saG7LUTg0dVM3geLNREPmisbcOgFUGsP002CItpuJdXPJxfP86rYJm3@vger.kernel.org
X-Gm-Message-State: APuU4Z+BPJMiTlZvh8oBQCgQr7H/ebUfgcq79rU93vgveQ+J5uhLHWt8
	E6JWcyx05CWdqrxd8w9UDx+8h2T5t3Kl3IzFQEJ3aHJAuPOCSkDf+qipssR4MgPhmlK0vglGwn2
	88GZ7FjUbQmT+Mb5Fx6eo2wrhI0Ol6xa5FGAjfEH1tHVQeai+Bonjp7+1DmMApggy
X-Gm-Gg: AZFdTZdwwt7buJXc0OsrzXOIYDWxtJVLvd/T15nWeK3fUgHNdRpZmniS7hJl7CJURm/
	Yv874BiiWIGjETVUCqrTjb1dMq7FrVkQC2gHfryvVmE5dLjGsUTEfGq1gJqTvzhI94ZBay7zpX2
	XqQdOZBtLuTmpTHCVZL0CcN3Lz7JR1u3lVKeHkp26kmlfQPeeF2b8EyW2ZKkqW+3qlxsZXNQ7cV
	wJPtBpvy17VPYQ1rWBu91y9OZ8e8+rQFYQ3o/PQH1m077dwgSQE0pfgB3vjqJBezVzbWPLrCpYP
	Np9joyXhnAm5SpuAyI+okLRFhKI7iHuVkPhOdCD3wPf4YGI/KRb0eUu8dPzmJZM7gg56i2rABjJ
	IEER12SmpTU2F0l2GskwtpnAU4q0izhKZ8yjJNFDfweKvbhEicyrAgQTJDHirSKRy
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351107685a.73.1796073810261;
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351097685a.73.1796073809313;
        Mon, 30 Nov 2026 13:23:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:28 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Mon, 30 Nov 2026 21:22:45 +0000
Message-ID: <20261130212258.7376-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4Yk//ZVMJVZB
 jkzQIo/F8epexrx2pPxz2iY3zsfiA3Jmu9hAZ29CsWFHMLi7/dp3u1SiX30Z/le+4s3HCccxnMP
 0y91+GN4NdZhjhD6OavmKE7S+BKeJGY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de953 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kyQ70OroIodpsFw1dg8LINOjF-Cuc8Qn
X-Proofpoint-GUID: kyQ70OroIodpsFw1dg8LINOjF-Cuc8Qn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2LcsDJoqOgxr
 sDvTso8T5EMWuUz3O3mE4aWMSv9BapBqf2ioZrWWM7rhk7hN7Z0F73+921ZiOFn4dG2JK4MaWOh
 p1mYjAN8z6A2luApoO+HM/sL7a9ronGgNB5UCqPl+8plSCL5dzHWOlE8RzN8VNfB4leGDom0ELz
 Gyk2EHESI6BZdrvohBeOczk2gG2KWNtfMlHIYK+FqbfvsMt6/mG9mnKR9jOnWjZn5pqlWNNSGcE
 k3cwOGp2oQGact6AqmcG4JOmpuyl6OuyE1ze+0lDdAJ80HBuUk/o5q1HGrDp47ODC8F5fn5aO0S
 q82G3oDk3RxYenz5cTWzSv03QoTfGoVwolo9PjFTyuUysNLqZ7VeODw4SVtuo5mNzvVXkRqqWQc
 jdTr2pwi8e59qLhkOH7566Ed6f4zXdEyHbsheCa/XqQ/UL0LzxLkI/eFHXSDVrm46DkSr1RnC3b
 kP5LI8y6ZBrypJB8vUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 362f30679020..09d10b005e64 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -204,7 +204,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -224,7 +225,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -780,6 +782,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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

