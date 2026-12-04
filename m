Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383889;
	b=pBH3OjdhcooWhkEH6Wr9hsi7dutB8P4BONM4qEyWUXjU/5QOcsKNGJTHtnxwewZ82xpA
	 xfmaElK838Cvjl3Mke8T22JWtZ7GFczVLzcBf4MbTiNh57cU1uGC4M9ICldpBVoi1x/4h
	 YrRA8uitWGtjWZJWZW4rq+cJGMlfMx8+ed4pu9WQ2Wuv7gljotNjiQ/C6VL2I3426N51D
	 gklr9y2fRBtH7TCi3jVIJT857oyu9ulTXWuJjyZ6/rYRdLoP+A10AL3tuRl4V9l7Xi4kf
	 Tezxtm9hNtw9F28s1z1PH5i0FrfsI7c/ZqKVn6je543NmUQXD5ghT7VoX7p8Y7+/sRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=ETk2OpnkEOOGcjkJJ+edoxbqgx2HMhX28VS6N8HsyWyyw7eTFWdhLJ8Li79CvbwCy86S
	 1SEms+TnYPCQ2kFHPNg7343G5gkyvrBZDHkD3QQLVMv7SpZcUj+6WZ4tvvNU31JJTdPJm
	 atpKf1EhFEjKy0t4W30p+EcW4mkdyFRLeGrnkcjbhh7IC3pfj9dXi5NnQ2nrfOo994VWH
	 Q+RBhdMoxHTpCexLkdAYKgxU7JFh6b9me7rDFFgugBDWKPiZ4lNf728XyePcHLjrpze67
	 KDrK5gHaQd5i3oKTMaFudrDm7pxg+EnnMdFmQdenj6f8LTH1ZlXqhraT/D+p+htqB+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1250606A68C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1250606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BINnR2861902
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=WmKtAPCV6psb4u9Ekm0AdSVgz2+
	I0uwODxmiF/7NAnFqgdlZVMfuA053IEqJyxgxljRXkjoSMK+acZmooomUscl5uo9
	desWVVvT2dtKzy3fW6ez+6vBRrEZbUtF0DQsYeypVou0SdXCLunoHIXsH/H5E0e3
	kNxJnYcSoiE/eLNTfIwxfU/2mzI+CymsJz6w4LJSVFvNHK9LmXFHy6plputIIuEp
	5jpz6SBclQmaXjTB2pQVDte5ClBcOMBEZj/fcQAZ8HX6Xqk2LXcVGIdrB3ETbM6F
	buBwWdHAD6SoImeV84tqasozA9TvalTOXqI+qTNreY6NXpmjGodfRhbQ7tg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4qv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961ed97d6so142190985a.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=kO1gL3yltybdvZbFACGnPt6pCN57j+jpKFxneM7GRxZOIA+WqKPErie/atV+t9G5Yo
         a131mLcuszyiv3ObgaOJIKMVfbSnJ0atvCypJ9cWMUtBBda35xR53/nifgx/XRWm9eE9
         L7H5T5DTGX9DRck3Gxjww9aq6E8jrzZX4C9udOXpmprjl9+93AMop+k1s095mSQS7r3o
         ZZp+q3dKkBJyaMH9f8MkWuj/xw9QC5KzcAm9QkL5RmLHue1nrhMYGBy5Y9G0Bxih6w+N
         m2DGFCKOx2sRtRnqGdWIMKTnv39HP3iNy3LcLGs63AyxuzqX7hWAeqAgCsSteieW52DS
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=l+v4anaghZr+hx8UqFgObOPg8+NI/VO4Sy9ev1X6xRb5pBOrf/R3v4uR+pJu7y/+GF
         DkCrTiG2hztbKRpDP5XWUVb9VHxp2WBkdA/MAA6j7mMTjdJZ8rfshq4Xjs2bkI19gSrZ
         pK0mGzN534AsVUPwmpeY1adO+nMoqtSenGKjuFE8DXhIV1P3gSd20vBYnB7uwyc1ioxJ
         L09+FdbshcQAIQWMNfgjQIMDfjUcolkWM/fsYAGYnYtWKlwsylWSZYCSbOAxbo4XMbuu
         pnCZmYbNX3OEE3umjO5fXZaQZxOqxIU9pLm7gEBIhuGS/XTzUreH8GZw414HBVj5ytq2
         gJ5w==
X-Forwarded-Encrypted: i=1; AL+hErFpFvFsPgILbUy6tC/Drl5+PLXYoAbqFYEqQOgCDw1Gc6gnvPo2yutWI7v/ocfubIt9acB1xktkJXXp@vger.kernel.org
X-Gm-Message-State: APuU4Z/RDK74OYkxvOfeW5qAQwXyrhPHMVNq5P/U8xLWJRJFb311iKWD
	sbkKMd7e4RVZk81yBgSN1Us7CddOBem4g4bfyU2rkyhfe+XbK2dPfXOhK+C9s5+Q3otbqTwJ8+T
	w9vQsQIKijhx7L+6zZ26XeLaxtnl/hVKLYJc1FlX7DWeAyAlho66qxsxxNhKXQtaM
X-Gm-Gg: AZFdTZeVCG+nTjyBU7LjCRrT5kCX0tv0THyuDx0aSKycMb8y6R0KRgVGyV3UXt1PQLM
	6lXYC0SphpGBoB00MgfBQu3oBjVgef8ISJ1nOVr2tZcb3mKx6ct3N+CrpsrFJPviChgXO3Q5Th4
	YdeLU8Y1E9S9dmJa8dfib5TNnnsC3096igZ9BwyQNE6nP0TJTtNYlRaOoSh4PovMrN/I5mi7lfT
	sU0HPWWB5gbnbD/KFAlIpeOgkz9MAzJxjE0d7DM1ZpHyLJByJLuCRjv5RMwCTNq2+ju4E8VH+9z
	qOEh5FzFzzT9LFNHUEHXm5rzbQ7Ci/4IcnwIuOU6rkouVyaFPpeYnbTvy2Cu51+HNwwdiLV7cAp
	9joOoZGr4v2AkTSRd91QuDg7JVYuEiiUx5WsF+zPA3DQ9/YQgIoYk3cPu+Beh03GT
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827719385a.19.1796383887272;
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827713185a.19.1796383886681;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Fri,  4 Dec 2026 11:30:39 +0000
Message-ID: <20261204113101.1141644-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a48f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXy8EoaaC8W9HB
 G/OE7NoTMlR0gt5Ar45HFuxqS3ndZnrdPsRk89U/kRMgKZTqquJDeiyN5EL/KbCHZ3Xh6VRBYXj
 klkltx4Z7d0kgdPwCutNLBYlQfAk3+Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9InhZ8A/iabC
 qTZfkPPUi5FdCwtvi9qWGAq0Qu8PgM9HUvd+o5DWNQIh2L96e252OS+cw4RWZCSf8S1lrOh2Czu
 4n4GMbNy/Vkx81m+D0HRRzA+w9W1SH3oqbEX72ZLRGQi8N3+yH8SBE9iDYuh2tdxaFgZpOBvGDp
 xk7VY4y6wQENXwcx1SAuTtZPeQfMShJlsHU2QB5XPzvm4YYCJYexN1n4xQp8dkrvAUxiLzVMaCS
 /cAq4rpge14kRAFUv9OeJnk5w1BhV17j9pWxRPFfwXx1TQqmwJHnIiZpHh+AYtmwqROA4FvDk7v
 9N6SvDIJGOv+Dey/l6gV03yKyWp7nk69cApX2nUrTelRo9C55x8jAEWnG4poqqIOnq3SXmCjjKG
 GUo2lCF9+ckwLvRL+E1XeMTrTOi0avpreg8+7VRVILw79iizMMOtvCpzcq8TjJKscidyc9K6D7p
 KkqB8E0ksYp04Cg7URw==
X-Proofpoint-GUID: 4au09meiRFkbsVE-cQowowqFjBCksTNP
X-Proofpoint-ORIG-GUID: 4au09meiRFkbsVE-cQowowqFjBCksTNP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

