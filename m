Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383894;
	b=3qlB4FYRZU3V9itxcHoudOQ2J1tcQISr4k5K4yk1YR5FmUYVYoi1ATKjf+7xfrjFZFsW
	 h5m2N+BIMGuHt4RnepbWWXqRCv6Tbc3R0xx4fLS7FCmnhFF3F5ahN9jAlVWf4pFle+zZf
	 2D7S4eR2uz9rw6togQw2r6fFyd5At6XbZEGXqUoc1p8As8+7D0q/1iH15/nR4oZ7pd6OZ
	 1RqccaDW4BNVbApluwleQzJuTTBJ3qEJJ59LPu8Hio7+LwKTgarTnqKiXqq/GMQAZi1fc
	 LtheFF1a4TXKf6Z/QsY9OOBHCA9vMmuBh/TnMq903WR88pjGfUkoaAcH6bdIpmd8wCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xr5LNAQfUIt4XSatuIcotleXbjgMyJwL05VMx5DsRcg=;
	b=t/gclcNjXErhLFoE1HDRiL7/+PDZaRzQvLaCD9WeHUrtz1Gsm6TFrFqy2HLXkNIeNVbA
	 6OvRwA6bTtTHJlCSXzElsXaqOeNzXQnS75DHJQoHI1ixIgn49vfIzjgz2z/IGCxdqFM/M
	 WDzE7rXuhvOBheTLjD0iK6CspilMfSke2mJ+4+M7AWYqThUOqMUjs/FtHRp5e88JoCeOf
	 8pjEqGtGR1Typ5Nmh4C18zcrbRAkphh6J6HSJyUEff2W+9iy3C2/NcjY9TrrCJn3d3jLJ
	 RgNCVc0+7OTHPwKcuIObHzuueBhcdOzmxK8qS4UT8w6/nfQBSmvzujaRktY7MIsD9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDpaa49Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EF8BG3ex;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC2B606A6BB
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC2B606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDpaa49Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EF8BG3ex
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BId1r2471559
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xr5LNAQfUIt
	4XSatuIcotleXbjgMyJwL05VMx5DsRcg=; b=lDpaa49QYEo5B7e7P5ldFyMHATo
	CofDrj5cmRddKzpueafE96fammPCrT5jT4SDX/ZUwwxV40FO79FM3I0de43M8AAq
	NqKqgN55CFz1heox8Ygp5pza8qAamjulazOcD0Ynj4rAaK9c3B1fj40iB5MAXoRC
	PbIBiuOiFg/3HOL3cVYXA3efPNPSM8X3NV+/kGAIrDgs9X72iJAvcqRuNsN8OH3z
	bZVi6xQTcMa4BilIcbzv/jhgymm5KmcZ8MAujWHVAD4Rdn/T5kuWLC+CYmNYaIox
	5xIhH4IfVGS56RWRr/wTVjTKSK/fwEZLs1OLWedhsqBwr5rIAfwfpOZ3ldg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:32 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc48fbca26so248729137.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383892; x=1796988692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xr5LNAQfUIt4XSatuIcotleXbjgMyJwL05VMx5DsRcg=;
        b=EF8BG3exb1JG3LgonvXVnGcS3DWFVYIoA27CD1OI0ee48DPdBjozdvFWeH51Xxr05l
         7tOttibr7/DDN5MsIwzlk8YIVqz/Tc9bWwrI5A0LxJSKaeiCXucdJZbKogveMJOimkNg
         Ckphx2EVAYRVgNKZEnGmhWOZpOmn2tTneFjjeghDNEmRcgHdjChVmLUzuMNLaIDRvb9w
         ZgK4c5JZ9WCdbkSTijQM/aiuN0EHLk8ytWpBuicRrt++oLTsCS5xyVvXs2liopoTNgXT
         UHigW+M7MuBOGspDugHLfxtu2uqwE0luizH+0yBWkY0w8nTlcUVYevoI5ZKgAju34n3/
         9Txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383892; x=1796988692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xr5LNAQfUIt4XSatuIcotleXbjgMyJwL05VMx5DsRcg=;
        b=T5uY7ITSny9XpHOBxIdX2pS/4YK2bAZuWDMSi4Pq7wDnKkYN9B/nMJQA9Y+JHPzbRM
         Rqkjl1o1GfN43zmQs7MN+m2X53QyEEk9C4CC8sKY0r8qp/N4Oupsm+5OTlYJYWxNmFKf
         zU2Nl/kSA4Nr09HS3WtLG7KYm97M7Se2Gw/9M9g5xwfaBL0KnQSuPJhoXimtV3iBDGW+
         rTps0LX5zurt42F50+nJcrBWVPLwL946XiNIFEFaeU4o2P3U6SCk/FyVKd9gbTQgK0rC
         akbRJd2tqjPhSGUlpQMLVggRT2AcB0XkstD6eR2Mf7+QLbyiK5H47J6PIjLj3GfzT1mQ
         Rc6Q==
X-Forwarded-Encrypted: i=1; AL+hErHhUkjLTGF2yk3yUIfeWg+KZz9TykPLDGaQ8226pJYYTEau/Jkw8djxlj/oiqwyGWDMub+JbCxPeFem@vger.kernel.org
X-Gm-Message-State: APuU4Z8/m3GAjobsIe0U5Me5Stn3kH6jJZUTIjCP3QVsFGiLcFn0Fo1Y
	AN6csvEUprMNhRrL/ZpTwXJEKVHvekaxWC7tPThg9pH4LIhWeflEIcSVcVB5d496t/3eBkxCDvE
	QyAB9SexKmyo9wql8j2+nJgr+Qi1wvm28RfbU+aqaKVAtkTrVOXNU0az52ZgakZW7
X-Gm-Gg: AZFdTZe/Emkh8K/SGyvsgyelagb8tfvVpOE0aDl5+XAoL6VW1Ce7iR0acvlqDd23HnK
	O5hbgOOXgWrIBBFK1qXsTGbyyQh0pRCTI7+9G8mkikBxEG0de0gAryBQV4dhwan8iwK/VNy3RVm
	4IsxFCvO2WMvfzaZvdFbXZ7/rB6RCsNJBrUKDmxEpXNBVStZid37iCDCqAAzGQPPuurTkxKL8SY
	b7Pwsv/FsUq0uT1WtniGvGQVu0Djefi8N4pAxt5ecHJYeL7FeBcoKsLB1ljN8iJ8rDZ1UrrG7oS
	MNzNPtxXZBrmPIY0cK0eRGBufXHbwCoryj6ID/kL/QksPPGu4LcULn+bQOo4o/7pAol8yhuJPLE
	emWALJLYUPhcCSQvuTPn54+HNzZOcX8Yb3IO0SvmhFdIJG5PJGffQIZczV0SQuiwG
X-Received: by 2002:a05:6102:3e8d:b0:7d6:a582:afb9 with SMTP id ada2fe7eead31-7daec830e11mr1041359137.32.1796383891670;
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
X-Received: by 2002:a05:6102:3e8d:b0:7d6:a582:afb9 with SMTP id ada2fe7eead31-7daec830e11mr1041327137.32.1796383891098;
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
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
Subject: [PATCH v5 06/24] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Fri,  4 Dec 2026 11:30:42 +0000
Message-ID: <20261204113101.1141644-7-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a494 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: m99aZq1fnpHK4Rwck0iYMrjZZz3bNg-S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5lgPBIR/FZjc
 Khn3vDKMmlLjlH2P6jZWtUKOF6yBo3hSSSdGjqdWGvlUWbOZ/J5q5AIlWFhkhiyl7Xup3LvN8Pv
 mb6gq7ZKgXnrrJPRubCa/Vf4yrEsna0NKY7btzNTETQTLEu8NhYEuHyA4gJ+3gv9vKVEvTkCuiO
 9kCKWsM2V0POFFSCzak9jsG1NY6T+ZdJAbMW3vu9Ojqq7lAL0lL9PPnaS935+5XS333q08Ph3ip
 yY9Zoyv/gsvLURGHATUSjqewo4DLSTHxLT4SGRslj2cgHkx2q5WR2ZLBk0CacSCKFWMndt2Jrl4
 /R/AuoLsxLACBd0AM115P3IPF3jglKpQ9VVCsAvPR0JA3kl4mXeLiLaVViUNcv3lQ8/fEZVpmcD
 hn6gpTmZUL3LI2137vMMhssdIjAB7qROuH90waoDwWD5GRdrEZ9O5R/YWzJ/equ8AuVQWTO72ia
 pBCnHLdRy3o8tGNOL5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8Hkl0qKDw/qR
 Q53uL5wzkrB2URFcKIVk3mKA6bByJOwo/pCDpNWWCAyO1N2C6I7QBRYEO8cLb+Cd2R+3faMsNzm
 ZzB/u1GxmZtzARvII1cffL0T/gWvAIg=
X-Proofpoint-GUID: m99aZq1fnpHK4Rwck0iYMrjZZz3bNg-S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 97 ++++++++++++++++++++++++++++++++------
 1 file changed, 82 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..abf9d88ec7a8 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,29 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+	unsigned int num_ports = 0;
+
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
+		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+		num_ports = 1;
+	}
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, num_ports,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1806,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1833,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1872,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1908,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2156,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

