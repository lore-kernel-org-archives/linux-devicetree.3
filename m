Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211394;
	b=4HYTiV3aUB2erxXJ3Itf+hKx6rD661nn0/5RW6wA5eb5Iw71RZliLtLBO3nYwAjdgkKJ
	 lApA/Kh8K1gWAFKRAYLnFYYh2OEXX4ZdIDUWxu7uXKkRIrWMi2ofukoo7MyU5eABYVmbF
	 iV07V2i+W7L25qdA4RfbqQOl9ZY7SExp71RyTxHN1wQFs960EP1FzdcqXVDD0O4iRXfYk
	 +3M213ofwiiogqCx4DQ7q3hx4J2LnZT9tuM243TK7Mb13Mv02S0mqvCXHiNH9toiVnaLj
	 kX04y5mt/Kk6LD04SCpDXbuxqiLpOCZvlV+aPU/TKEXMD6IIRti9QlVXK3oWEmFINtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VoNRwS+TtcbM8J9SeVbcLxWp8HGpjcClaeSFz6/yJs8=;
	b=Qi0JS6y16eRUMfC9fZNOzqEI03ixkJxg1LX3tRXAS+Skf+oKidQj6UcOjLE7rc67WgKs
	 TOm1u/wfWAFCgpvyxR+QvgEyey1Gup1YazQsz8Fmz+9SwzO+IE6TQrwDYWTd59/Uh2iaG
	 7D9FJ0MbpHsmYGf64593RYHO9pjYv+Y9tRDxt7wVgKj9SY298LMrMRPFuNOMqpHjQr2jq
	 OXzAV4T3u+pxxoC6MsMPF3+PKioVXUk5xrvdfqWkJmApGBqFCCIcCylGUK6NximXhcbYF
	 nZ6+b4WYNLZx4QE3p37ddIePYN5QK8UZ6/rurD6o6r979NqoCufDAjXbw6h5aiLwL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kecagpjt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eY2f6vZa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798FE606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798FE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kecagpjt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eY2f6vZa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB5P23653780
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VoNRwS+TtcbM8J9SeVbcLxWp8HGpjcClaeSFz6/yJs8=; b=kecagpjtfiuUNKZY
	gy4kJSZF3oLm1lkZfJirjfa0duUZLR/Fu36Mw++S8HHg3kEVfXTvgcK4iCi/vIi1
	qt8LpI3/PK4Tq/ThemKbX2Is7Ooj1jAw0PE9pp5Ss7Q2b3NT4sqpc/heAJWwXW9d
	BoAwivtTRzEVqw3VFZaXtq6Y26kO8CPvytwgcYHth97AdxB6QC0CcII8B+8R7AJm
	2mKvOXWD1DeZyDiA0AfhlWD32mB0g6x3guwH1eUAYPFh0ofhIgfUOXpkICchz/Zp
	ipMYXaSVjwvlmfi2XFuhaaPbsOqmv2V06jrtAUfyu/GJAlpvTZZWoNEe12h6opHY
	UMuQNQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0au4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:36:33 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so10300397a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211393; x=1796816193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VoNRwS+TtcbM8J9SeVbcLxWp8HGpjcClaeSFz6/yJs8=;
        b=eY2f6vZaRS1pEwgZPstFo8YrdLNWFSHo+37JFt1SRULPvleqfb9CNhfzlFUMwuSd0i
         DjUV6k567VO7Su5WLWTokMq5NxogNLCONPVwXbyVQ7HATkbnNqOZsRUQZFshI5DM7SQs
         ToRmYuasgar3gFH22ZlLGc2uiHLIu76adLaU+HyAcj0E5qlwlwsZZbT0RMBY79UGqzL6
         jjE9PNY1JJoSsbvIZxaOu0MQ9+11eMYczu+fjet+xeRbh3TVl8twT9J8C12m2vLtDC3j
         10ygI6JebNNi21rCNJRlcKV/Tlr4vCH4j+PKaUeljntS/WO/t8J53j70EWXNupAu1dcz
         cb2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211393; x=1796816193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VoNRwS+TtcbM8J9SeVbcLxWp8HGpjcClaeSFz6/yJs8=;
        b=Liukg5gEF1bhFvpDRp/uTbyX506VVKHas+sBf7J0RnpkaMtphnZB4t+eQT0NsrnfL8
         FBcAHmRTMwLztdPYYIw4cIlDNBTR418DYk/K7dP2l5vosN7abwxQk3tRAzZmogG1vsZk
         Hy6ckfhwX7bhzlYYxtE5WOit4f2OMD0jow8Zh2aZS9DbnP/gbeBEvWKJljQ05mbYvylI
         Vz9uYVi3GjaGPO8mdHnkYqFrgZYYUtSizrkMPTSbnQKza+ExyyqPevZ7LY9DMiZmusyr
         bw7KgXogQPk2AqLDY7I52iEa23tJVq3kpISwhCxrVXquPMfiHzBL4SO04eezGxRjjF9A
         xkQA==
X-Gm-Message-State: APuU4Z/DVKBMBJuQCIfwu1MbyVXcybBTfF4ayqgmusIkP6B4Nt2aRAlT
	+cvSqk7Q2D7TwpA+3b3tjRyogYTeJhhjPMvMxaYVGC6TZFq8SK7/cTlQJtdQQWNuwQeK4wfR/fl
	WERs7scCyojCntCK52ZwHIfbVPVpQpn/yfz1T/2CXLa8UCcYXmDrWGg16s6h0YbWT
X-Gm-Gg: AZFdTZeZLkQjRsthNaR1AFeDYFc9qR8CeCBqVcoXbkcAcKtYGYrXBUk225Rnx9MaH4z
	Safr9n6227bM1yEdf0Rpvs8KUB7AH8gj+9sNSOav5/tU0jigqzKENB6GGkq8b+G7ksXrRINCMYQ
	a8mDK05pOfEV9mNEceSSpGdw62sP/4Q04ekzaxr/TXiZeVPWLesiZKbimOOdtaEWoPv6JfiIB53
	ftYi/IiAYirJQ4vmfbdqNNPTc91AQFLWB/GJUXhAjSXfLmgUCLeHmFqiw7jD7IkQ3iU5xVFfBAJ
	lHMNjMU+GG5k3zRLBIDi9KJyQoVbrlJMuAoZwAG68rjTxAmMoBvZOGpHNTZGAKpEpVIR0Mbs0Vo
	Q4l92oyVj3BEk7oghnWH3rXGy4IbdeJ151XGpAxKQ6y7dTNgUop27JUhMlr+daYh45DsQAUSpOJ
	jCOJEJhuMruh+MCBLnFQfwnczw//Fp5nWz
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr41658006a91.28.1796211392693;
        Wed, 02 Dec 2026 03:36:32 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr41657982a91.28.1796211392175;
        Wed, 02 Dec 2026 03:36:32 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm31078342a91.2.2026.12.02.03.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:36:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 19:36:19 +0800
Subject: [PATCH v4 2/3] nvmem: core: add byte-mask support for
 non-contiguous cell bytes
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nvmem-byte-mask-for-split-macaddr-v4-2-039f1b0afeca@oss.qualcomm.com>
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
In-Reply-To: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211383; l=7363;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=ShDFJnDonjnKccpMuvBayR26zt22z2glIqSe+McEOEY=;
 b=4RWFHNUJVmNyK1SrkQg2O9ZOhIdcvmL6ycrU8NVLJjr6Wk52mV6ee1Cb6ITO5l3pLxBGNe8qK
 7IpbyxR0MkhCaB92rxo3/9e3TeAvdEyP951KOCStWJVxtzr7YnEtQnY
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1002c1 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2v3GwsEA9jBGmIuPRc0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: _qSTY0cAi72JaP2jhTmJCDhamUWOxvK4
X-Proofpoint-ORIG-GUID: _qSTY0cAi72JaP2jhTmJCDhamUWOxvK4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX35FL42misbfI
 +IUaqHU6L7SgiJ2BG1NqFiVKsHfeYfiUTqLR1o/3Z69XoR8XeI/UR0qfChhW6lfP1o5Xu2868hm
 fbXHqzbrd0RbPa7w1DUuS9rdwtEuxbY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX0+UetIOCH87Z
 HtSPSOboGrp+fqjL3XQX0dJlfmerUB5SdcSqk9Ydl3TQfbfMqmVB5DAY8nBGF3SXbQSEISXwV9F
 9F+39R40dZq8Fb3LQuXcokxMYmtnq4GeDjAnjZs3kXF8kbxFcMonwyWKXO7ucnFWvtZmgFoE+lr
 oLFE98DNPBvLA6ImDKVrkaaQZX7C1TCjUd5J/gCc3EHvNcGfxC5rICPaz0WJFtsogbPKoAWVLV9
 QUMikG5V1MsA378NzHOLemIIug9g2myn1e0voZzIjhhqRm4a9d9rJDs9TBLnWoUZnF1+oTmKJQD
 FFKjbDd21qR0eJKSIv6hfegnwbxXK929XzSkXVQhc1uQ/df2jTIJ0CTzDOyoLkJUQ4RlSzfRrpO
 sxSiadpovW1WVN2gUAlM9xLoftbzusIKgGnHwb7om367Dak6B1BNZ4mxnOsAgYYdLE81tq0zLD6
 S0BLIJ8b40sJfzaTGTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

Add support for a byte-mask cell property that selects non-contiguous
physical bytes from an NVMEM device region to form a logical cell value.

When byte-mask is set, bit N set in the mask means physical byte N is
included; selected bytes are packed into the output buffer in ascending
byte order. If fewer bytes are selected than the cell's logical size
given by reg, the remaining output bytes are zero-filled.

Four checks are performed at cell registration:
- byte-mask and bits/bit-offset are mutually exclusive.
- The cell offset must not exceed the device size.
- The number of set bits must not exceed the cell's logical size (reg),
  to prevent output buffer overflow.
- The highest set bit must not reference a byte beyond the NVMEM device
  size.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/core.c           | 95 +++++++++++++++++++++++++++++++++++++++---
 include/linux/nvmem-provider.h |  8 ++++
 2 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 7d4cce8e2742..8bc657cd9930 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -33,6 +33,7 @@ struct nvmem_cell_entry {
 	int			bytes;
 	int			bit_offset;
 	int			nbits;
+	u32			byte_mask;
 	nvmem_cell_post_process_t read_post_process;
 	void			*priv;
 	struct device_node	*np;
@@ -589,6 +590,47 @@ static void nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 	blocking_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
 }
 
+static int nvmem_validate_byte_mask(struct nvmem_device *nvmem,
+				    const struct nvmem_cell_info *info)
+{
+	int out_bytes;
+
+	if (!info->byte_mask)
+		return 0;
+
+	if (info->nbits || info->bit_offset) {
+		dev_err(&nvmem->dev,
+			"cell %s byte-mask and bits are mutually exclusive\n",
+			info->name ?: "<unknown>");
+		return -EINVAL;
+	}
+
+	if (info->offset >= nvmem->size) {
+		dev_err(&nvmem->dev,
+			"cell %s offset %u exceeds device size %zu\n",
+			info->name ?: "<unknown>", info->offset, nvmem->size);
+		return -EINVAL;
+	}
+
+	out_bytes = hweight32(info->byte_mask);
+	if (out_bytes > info->bytes) {
+		dev_err(&nvmem->dev,
+			"cell %s byte-mask set-bit count %d exceeds reg size %d\n",
+			info->name ?: "<unknown>", out_bytes, info->bytes);
+		return -EINVAL;
+	}
+
+	if (ALIGN(fls(info->byte_mask), nvmem->word_size) > nvmem->size - info->offset) {
+		dev_err(&nvmem->dev,
+			"cell %s byte-mask bit %d exceeds device size %zu\n",
+			info->name ?: "<unknown>",
+			fls(info->byte_mask) - 1, nvmem->size);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int nvmem_cell_info_to_nvmem_cell_entry_nodup(struct nvmem_device *nvmem,
 						     const struct nvmem_cell_info *info,
 						     struct nvmem_cell_entry *cell)
@@ -603,12 +645,22 @@ static int nvmem_cell_info_to_nvmem_cell_entry_nodup(struct nvmem_device *nvmem,
 
 	cell->bit_offset = info->bit_offset;
 	cell->nbits = info->nbits;
+	cell->byte_mask = info->byte_mask;
 	cell->np = info->np;
 
+	if (cell->byte_mask) {
+		int rc = nvmem_validate_byte_mask(nvmem, info);
+
+		if (rc)
+			return rc;
+	}
+
 	if (cell->nbits) {
 		cell->bytes = DIV_ROUND_UP(cell->nbits + cell->bit_offset,
 					   BITS_PER_BYTE);
 		cell->raw_len = ALIGN(cell->bytes, nvmem->word_size);
+	} else if (cell->byte_mask) {
+		cell->raw_len = ALIGN(fls(info->byte_mask), nvmem->word_size);
 	}
 
 	if (!IS_ALIGNED(cell->offset, nvmem->stride)) {
@@ -804,7 +856,7 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 {
 	struct device *dev = &nvmem->dev;
 	const __be32 *addr;
-	int len, ret;
+	int len, ret = 0;
 
 	for_each_child_of_node_scoped(np, child) {
 		struct nvmem_cell_info info = {0};
@@ -829,10 +881,13 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 			    info.nbits < 1 ||
 			    info.bit_offset + info.nbits > BITS_PER_BYTE * info.bytes) {
 				dev_err(dev, "nvmem: invalid bits on %pOF\n", child);
+				kfree(info.name);
 				return -EINVAL;
 			}
 		}
 
+		of_property_read_u32(child, "byte-mask", &info.byte_mask);
+
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)
@@ -1648,28 +1703,52 @@ static int __nvmem_cell_read(struct nvmem_device *nvmem,
 			     struct nvmem_cell_entry *cell,
 			     void *buf, size_t *len, const char *id, int index)
 {
+	u8 *rawbuf = NULL;
+	void *readbuf = buf;
 	int rc;
 
-	rc = nvmem_reg_read(nvmem, cell->offset, buf, cell->raw_len);
+	if (cell->byte_mask) {
+		rawbuf = kzalloc(cell->raw_len, GFP_KERNEL);
+		if (!rawbuf)
+			return -ENOMEM;
+		readbuf = rawbuf;
+	}
+
+	rc = nvmem_reg_read(nvmem, cell->offset, readbuf, cell->raw_len);
 
 	if (rc)
-		return rc;
+		goto err_exit;
 
 	/* shift bits in-place */
 	if (cell->bit_offset || cell->nbits)
 		nvmem_shift_read_buffer_in_place(cell, buf);
 
+	/* compact non-contiguous bytes selected by byte_mask */
+	if (cell->byte_mask) {
+		int out_idx = 0;
+		int i;
+
+		for (i = 0; i < cell->raw_len; i++) {
+			if (cell->byte_mask & BIT(i))
+				((u8 *)buf)[out_idx++] = rawbuf[i];
+		}
+		memset((u8 *)buf + out_idx, 0, cell->bytes - out_idx);
+	}
+
 	if (cell->read_post_process) {
 		rc = cell->read_post_process(cell->priv, id, index,
-					     cell->offset, buf, cell->raw_len);
+					     cell->offset, buf,
+					     cell->byte_mask ? cell->bytes : cell->raw_len);
 		if (rc)
-			return rc;
+			goto err_exit;
 	}
 
 	if (len)
 		*len = cell->bytes;
 
-	return 0;
+err_exit:
+	kfree(rawbuf);
+	return rc;
 }
 
 /**
@@ -1776,6 +1855,10 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 	if (cell->read_post_process)
 		return -EINVAL;
 
+	/* byte-mask cells have no scatter-write implementation yet */
+	if (cell->byte_mask)
+		return -EINVAL;
+
 	if (cell->bit_offset || cell->nbits) {
 		if (len != BITS_TO_BYTES(cell->nbits) && len != cell->bytes)
 			return -EINVAL;
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..066d27bb4284 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -57,6 +57,13 @@ struct nvmem_keepout {
  * @bytes:	Length of the cell.
  * @bit_offset:	Bit offset if cell is smaller than a byte.
  * @nbits:	Number of bits.
+ * @byte_mask:   Bitmask selecting physical bytes to include in the output.
+ *               Bit N=1 means physical byte N relative to the cell's base
+ *               offset is packed into the output buffer; bit N=0 means skip.
+ *               The physical read window extends to the highest set bit,
+ *               aligned to the device word size. The number of set bits must
+ *               not exceed the cell's logical size (bytes). Unselected output
+ *               positions are zero-filled. Zero means no masking.
  * @np:		Optional device_node pointer.
  * @read_post_process:	Callback for optional post processing of cell data
  *			on reads.
@@ -69,6 +76,7 @@ struct nvmem_cell_info {
 	unsigned int		bytes;
 	unsigned int		bit_offset;
 	unsigned int		nbits;
+	u32			byte_mask;
 	struct device_node	*np;
 	nvmem_cell_post_process_t read_post_process;
 	void			*priv;

-- 
2.34.1

