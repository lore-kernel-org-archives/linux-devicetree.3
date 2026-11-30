Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073794;
	b=DAj2wQOev3QDImm3CTexnFBNm2nYMIhhU/ypoYkycsW1529fA+Yp8mwE7B/Diy4QGgFG
	 MdiLfeV7j7wgg/fptjgnQcATSDPe9Mq7+kZ1bxe4IaFyhOR6928h1Dib6hC1q9Q3Qmhj9
	 Y5vH55Pv/SKNr+3ZtFlq6thM7NHg/3hKsB4PgAnCKB7V52rL6duNzyXBjgEsCNXi+0FYW
	 dcUJ/cb/ETI+FA7qerHQZy36Q/lSpvQuNa/7AB7jVnZtXfQoiPtBaRQyzyGK7WQDSRMv2
	 7JJCEJIkR4NnwHLqLUsLldHQzb0v7LsN2q+uHGzJoCpBQjpVKC17fX4X1e1v/E2X+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
	b=sVyVpX9myRsR9OVUFQMLPUQNDoaUm5hRU/9LjCYYboQ9Arw+f+Y+GHsR7w5H12ZNCfKb
	 TiiPPuU7YqbL10hRoylaUFuIiz61R0ctq+MOuTVc8ipAnfbekEDm3ytmSTAdYOpw0WiSR
	 UUrSRRUpMnqAZzosEUg1XfUPENeXR1Ku2VnShYfK840TAT5bjbq75gzB/BnkF6rj296Dq
	 5l9swRl9elhexi2gYITHnX0IrmGbnX1YedfKtApMB/NeYxnfXHESvKnS6bMgTaQH+juJf
	 iFMlZWYdj/6QsjvUDClIc9l4pkW+k8r4+2JDQ5UBCntFcIDbrdjj7kzb8nwdMja6OxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BD7606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMFO3186535
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nz8BjQY90Zj
	DAbLji0BuoKMCvbz8SQXNDy64wIluF3E=; b=UvJyZd+rBDt/wKXtqWf7QJmoaTd
	eae08j9NuIaqR2fx+zuayk2RcflOn5NSuFo7kvdidEKm3RW7aDiR/NJSwDnIyU1E
	Ii50QZSAKrm1U1z0FvTB7FCqT07H+irsxuc3qoqkUEqNeUTG9m8EqXaojHJqcjjd
	HFo6XL/3W44w1+bXPrm9uVL1vuBQrC5kMKObrdivf11Prs0sz6AoResb6/+a3wXO
	EkerV9/Z+jwnxZy3EhpnkIwSJ9EEwC18Eynans5MSKO5BydUwtAe32Cf4XDfIp6J
	1zrL/7Jfm37ucCQu6FeytiUkvd1u7nsDGYIHX6Hb6y1PyRX5VEqEGQYfmEQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9se-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so1869357185a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073792; x=1796678592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=QxTdrHSAF+kRyM9BFjYzkDCCj7P4quYmmeuDVJ1XGXD9ACp0Q72GxDjdu4kDlwdQuE
         +87m4UNjnz3qGyVS4pZSOPLL/cbIQl5K7+xpile6sHYYl5LY4Dy7rh3tAGT+Hy1KLbZA
         qnpmdMwp7Yu9fY9b7OaEZ97A3MPP8uCFnOADoOOeG8894YZlbxd6NqEMKbitcU8OscWS
         2VOsjof4XnFSdM4GJ0BKPaWiZ9O+nwlk/NHek/qsdePzC23/8AQ89IOngeYhWy5rr4Aa
         vH+pd+iTmHCyuWp22Y0AD7eiuhMWiU6VJODS9UgQe/2keCSyXp46NikpepQqiFYJC7+r
         Qt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073792; x=1796678592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=H4yRyBi8NcT2A0FbCh9r9EDD9umWhh20gK4kvYFrHfqyRRTTg35WXYykQkr0Uwc0+a
         aKIZ8fiatUZl4S1wFxld5kF5PywCJmnq8+BCJKOwLwGyuDGI33aqBggz4d1LmKNa3TVm
         emgadCe/OeJsz1Wxo8xx6xQiAFuBt4Nnk9Jn5qgI1r68zjAS65Bw5UIILNJMLEgZ3u99
         Az9S+TJc3EvO+L2cZ7GKjVdEVF8uHpr9ohVQfUItFpiAltGWabeVLJIRh6dGoFlsN80V
         OAvOuO16tDfSwHkN4g+A1XJHfNSCHSXnrMpIbRjiIKbZ2AE7pY6ehAognoWTPhMHR/8I
         vxzA==
X-Forwarded-Encrypted: i=1; AL+hErGO4qfm4Y/hqIsW9sCzyi7HwAenKD1Aj5il97MWX/rg8p4jep08yqnAZCtLO2pKzqf2vtkwkvvINykY@vger.kernel.org
X-Gm-Message-State: APuU4Z/qh/7hPh6je7H1uXUBLCZe81zpouvf05xJ4Nluyeo0XVDnTw8b
	QahCTc7U/Zy+gmrOMWCkSqmC1UMGpvdCpyhKfPqIWkLXfbShMYuqS4K9jILGPYyMPRYIFOh97cv
	/+L9V08C3DBUgUxP8MymR/Ej2JK9cSG79NfURLy/p7Icc/0IYroC0mxsaEXg6nlyk
X-Gm-Gg: AZFdTZcXWfc7le5t7Nhl86zMZia6wj3LN24MCDD6DDhYWee4itm2xgjY8e+UKbojuuF
	d79GSK5oCIXIMPaPSmQkRWU+A5UUiEEAkmlhqAp/2qh+ypip8aP16E7fza9MzdFbnEwoRle4nu6
	8GULzURxJrjfepLScIpMxs//jPABoayX31MmN96sqS3jSo29sH/arU+rAkCeOGSXzbtnlgoWlUn
	d7YxvAgKnNBYLY8fPXbUDq3FPRC8oIZrC9tv30z5A5RIBDRnwkttFCgxatNTywjDjlGwNHUO0Mz
	jOqGwShySA/74Et8pTAfr5QUDCaQLzqZoahwnqkVd8D+lUxfK3kxAYQAmZAzcOt5HKPlAMPTRHb
	dAzSrDMNh+I7Au9Lm3vT5bv7UHfDWGshd00SN9xuRqiaCLSAgAqC9xcfGq/wl2TiO
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897444885a.41.1796073791934;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897438785a.41.1796073791395;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Mon, 30 Nov 2026 21:22:35 +0000
Message-ID: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzsU17kPmR7TI
 GJn1EJBFXnREsczzfiUce43LqQJ8tmQ8oniZZcDwAL+XOk2K33/AgSFPBenZzb1ToulhnhbrIRg
 cYFuIUIL4czLs+h4mbvwnVgWWP17lvI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de941 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=t7f8eNB_dtoVRbBvnb4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: RyN8ZpS_YpWUoHW65q0tU7iQvtw_DZ0r
X-Proofpoint-GUID: RyN8ZpS_YpWUoHW65q0tU7iQvtw_DZ0r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9Sh132DkHzQ+
 /Yc/VozlDSAu1NBH9447B+i4J2epcCbgadVqOg5ZDtHnvHy9aJiXN7HlXITFqrAWu0/HZUtDVUg
 pfpIY/0le0PZw08EixWe8YHcRmjcTvA5Q0JyMqXfa5X33LF5DtHSzfdnyP19QtbPDMIk3FsllLm
 lqWlOW/oj+rrThoideJiZJwNxBDEbCR7l2/yab2nPRQVtRELKYeM7zxX1fORu7hGAVMTpuYBrW9
 3veFWZPN9ZO9P2Ya6K9ColMkmE+FBWU/CERNDEi1yxOxKuA01LTEtrFSxaS8WFM9A52uq+aB8lJ
 +ycqwso+tCw74/KMs+AvSwpiVJqWSHhtNRHuT7Z9P2h2//jh8n6VgJWW55rhthn2CflwXQfOUj4
 tlZJqelv7LzuG8JpabYmwbtB6vq6nlvG2cAOMEcAEqWfB7pAr5GlMOYx+J8RgGhEUcZ3XZiMHx1
 MCvKtawPQnqlnmXaYRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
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

