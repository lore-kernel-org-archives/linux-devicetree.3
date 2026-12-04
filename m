Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383886;
	b=Z58HMnQlCuq/bU/H7nUMKuuAIKNTFkqS8AZfHPgm9MVmOCPmLwM8SWGgMhPvZdjjJIGB
	 UhFo3KpAlW3SyjVhZWH5aBog4ZnzF5jpkP5GFNN1nxWFql4b3caQpRHO8m1R5QNMrUOtG
	 lvAusdpw3TmuiRh1EDc2TLwJLVoFhvVs74UyhnH+u8Y8ty76pLUhUvfeuqjH62gzuk8aL
	 8W996f6Rmeye8qX8M7qoGip/yJJSXq39BvQc+SdYZzffWdtQpUn3pio1MEqokBzyRjO6G
	 jfd5p6+Cb6Bm5yaUBl7R8CzNMXvz0+742Ha1/+8l0XGUSgUQmH9yuoagiDrauA12XAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=rN/NB+y2jo7l2cDDEDMP2o40PBcqRyPQB8Ed6sDqH/yjVBTOLpPaVlHfGa5i8u9LmdhG
	 5zA8NrXaZKIvyTv7m1waw+CBnCm3Jujxj5X1jDzpj+0x7DtP8opgEht2J1gZF4LKhxZx5
	 gptARCPi1ryPJuGZBq9t4sRe6KGb96JcRa85H35V++hhfOzotI5v7vPv7KK9QzalQEq0s
	 iVWjjFvjpug0GUK/IotiHpKM3aQ3Vv1nz8R0JIDLMnOSC2l/9HAj2j9b0IufOX0/cPCRc
	 FJuk00H06Nj0uRzTryT8y1TW7GRFE4ZB02UHsa/JjxsDwwXvjiMgqYakzKcXcpXuyfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D669A606A680
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D669A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIL9g839944
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=BwFv4fjfVzlW+b8mmcEz5LCR0T6
	rxXzBPdeHk2AVOx/lvWj40iATTLIjAKnGBdR9Z4qXZnajG5P4CXCoAoRjs0E9WOz
	dEGREpBjGaN+pJFgnbJV+o/k5NxUGNJLzHQbZYlLEWcqL9Cnfnj2vN/DxJoyXVS5
	2k01s2cQBD4S2/J7qIbuxZFHjrRBT8cUYZXRjpL2kvHIkPhPMtt2PZRQXoBa1cjZ
	GujUo5KGJ/+BzBB2CVBey4Npr01N6ea3pnMjD0nbRbZmn/aSSYU43Zuj0JuYW42Z
	955RmagcSAlLDoXWxFWsZGogpNlWBqSmD+sdtVChDvB7orv/vDQPB750fcQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps48p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:24 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso144227137.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383884; x=1796988684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=eg1wKWbgSC0xsK3auwbddGnszTnW2p1Y7wWtJt6i82NwQ7r9bsDjqPhC4pHUnx36ai
         NU0C6L/loVJU7DzCuP8wKp5T56/L4LyFjageSQUk17PFvdBTYnoWBUq0lPqjxvt/0edK
         rXNo5KfPz6sx0ty6+JBnLHzLzbwI/9sW/lc4/ArMxCua/Yi/dMGWq/RPDTeKp31mL9y/
         Il4JmC5zdzBtwa4U1RV3NBqHTXvx7A+nXd6a70OR01Cg+0Nt6k2KLrr1GAYYW4+TAMSE
         GGrzyDwEQEVlxwcCE+jlCpUUDKlWTAHIo3g4VFnsPsemJS7JDni42yd11sFqvTlLwcXc
         NASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383884; x=1796988684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=Mbjqg4esU3lrQ2S2lV/4KgRGpMLBbnz6jUH34Tw+axmxRGjMSNP0Un0VtuOK2elGoP
         J8qzRQEgoKX0RrL3ON909V5037JlST8SIFhYxYZCTbMCGxJ+6obJvI42T8ScqawXT+Ie
         5w6cQ5Nx8HQup4Ca6nDhiaWGhQv3ixZ9HYYNsOtGCK9XbCC2cqh04A3m6qzWWy5D1mf/
         Mfrwsq80CBwhuXas2owDvNwdbmnmFLk2gz/wBMTDu45veXNo61aTkBHQ13kp+opwaemw
         jsbvUHMXnz8a6Hq1E1RjCLNxa4v+BwCCA/to+3yrqXCvn5E4IZY3yZzgAvBVHtMKU+If
         2ppQ==
X-Forwarded-Encrypted: i=1; AL+hErEhL9m5/L/4WGm3XQ9Ni2MoC4Ffq9QBbf50VFGQKq4Fq9lEX3IN/JHZXWm8YmS3o4ImZRMCC3FH1MyJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/AIIIVBqVDzb/FRFQVJODNplRw5cIZQGg7JZMu2mkgwuOEpSVG
	YxhbgVjq6lxQwgqxmmoya6kb2Qk7xWQ1B9PMqjfXXYO2YESHYIe/hI1/O9yI8IDqPFvVHb5yMfa
	mEbRUZWTcc7JVp1yU8uD24+tAG3l+bpCLlrDP0Qt4WE7P1AjtIFuK1QYzJZVMTBnv
X-Gm-Gg: AZFdTZcCHrcdMRF2yJL3l0dvXUDBlRO2FdOd5u79D2piD6BSXHNY4wvUuxQ/YaKEh39
	UwZaYxJtZNNG+749pPK9Fb2AFWIVcuLvs8Wlgr4AZTGKwDfGK3KksfnN0Z3b2jNCmq9iUdMAHXr
	WgdI7HZAIN2+PFP0JCyT66tN+s1hsR1Uhrp38PT4KOiBwmEULWRAhYe3B0rlMkE8N19zFWMCRvn
	uJzyNyi9p5d9+hSaAdKz17KNSPgeT7birId1BwhZiVo/faadL/yMO1On/ZP6fLxdh/TCDnmjhRU
	1iU9GREEq78HiGoyROQv5mJjA8uiH9eRlVVHag5w7uZqMC0MPzrnih1hquYH1CEYQUc73FhEKzK
	pb6jAjJigN93VB6tg6zqqyCxNvEe0JHR/vQSk5I9zeguu10m4pbdeu0p7KPY4Zuww
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087851137.7.1796383884172;
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087824137.7.1796383883680;
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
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
Subject: [PATCH v5 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Fri,  4 Dec 2026 11:30:37 +0000
Message-ID: <20261204113101.1141644-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+AhruYKkN0BO
 fArZ0Gi3QfUXuOjKUpDX3anzOrQUZIzkFX81C6urj5ofgfMg/S1p4xFyeu4be/xL5uvuxp2wDhH
 B/dyAe3oCfnNAmcL61QsBLhOuCPMSiC6InsZEVSIKPHdpG/a5DvwFQDOdSfP/k0DftAOhoGiiTz
 FYCWZyJj8tvWDI+nOi8RywxUVFS0xYx1ULLtRno9B8bnLY/6+wDFNZY1GAydd38jGxMf5DoYL6V
 zHiyIoGbaSni/XB95MJKUYQrn/NunCtXNLOABIypXUXPKhY3LVMJKG3vQWWXebYrNLjmeJilBfz
 EOBwuHk1WgKa3TqtjUqypSNOqlDIPGUWBjSCzUzXkunimi/zbxbFfivX/5zzQT+cqPFwZCLpRQ5
 QtRvEZnQK2gnuuy5Q4fjo5AiCG5UM4TxDi2PrPwVG1wRZId2PA/ORMJxCJk53rfhqCXCOviQmnd
 UYbOG2myf+jctA5tuDA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a48c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8Ph7xTQTPJTi
 f0ZqywjnadrbKkPbinv2VaQJIyMNl8fIa6O5d5CccvEmlqC4LyqmwrKiytNB5d6mSUlMsJx/3TC
 LJzznGQilMl7WuEboCThzMIUTOQvpWM=
X-Proofpoint-ORIG-GUID: hfTHGZhehhqPEEdAJjFFjqGNNsgK8gKg
X-Proofpoint-GUID: hfTHGZhehhqPEEdAJjFFjqGNNsgK8gKg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

