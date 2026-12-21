Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842160;
	b=0kuKhFC6md0IBzKppK7hKgV/eithsQy9hE5wSB66bJC+BSEI7zr/tiW8tBWeRuseIYbj
	 y2S728zrJv8073x10Yg7We+ASEgqX9a0TiSCeRYCQueY783WlQ9wec3/H6n36IQBWKa3p
	 gauAmhsmWpgLDZEF1vG7ImQgMd5Hty77gz5ddyDdoFwnoX4Ymq8Y/Wxfwg9bPFwBbUmQl
	 q5PlE6kYpiKMZeRvQbwCbCZJSWdRwOosaP3j8H++3KROxgoGJYbi5mP9NWfFdRka1hHRp
	 xgfr2mABpaFsAB+pCF5CBZpnMzKzHJ9q4ErW/6K6GkoErcK+b3EcXYP/lbXBAo+yB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=;
	b=yc+O5Ik5YQNUEIz/WJKP2Uq2/6rXZejwcdUOBFjjeM+p3WOqQBCyJ2dT+V1U8E2dcheL
	 bOwzPUCjoLhcCiFKkD6y7KL4yXuujH095pYNoJoXVZf2J8nDeNgMtGO8cuJ6NcZM950Yu
	 Pwhun51nqPL+O5UcxBXSznkAF+Dagb6Wp4ci43QuAOT5395g3kA8YDA3uuCk3xhbi950C
	 SAevgn1+gJcJzPvWYqAN4R3Odi+h5io10+WmkzdKZapDIT6I5NB2/Fv1BJhUeBP04Vd3e
	 nWrglbnmAFTqfy2XiwBl6KlhvW6mIOwzbZWevXvSnfZSCWSvW6zpHUmMwst5xYWlY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a3kmI/Oc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLgLJywo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9888F606A687
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9888F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3kmI/Oc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLgLJywo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pK5h783981
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=; b=a3kmI/Ocmsm1wSBS
	bb1pSrBV25J5+7vKOLLditFL8VC/EchUdjtULJMt2qgX3W7mX19dxbKakf3a7MCI
	G9UzQJZDdyP+uVGgjKQf3/owIE2pGykE41jMbMbDxZx6Jt1fjTx1GEX62ykbQ0Iw
	ygooCkddo0Lm/nfuqX6ar+bCG27dp7SrFpGzOZIRuXh25EN+01BHOAt12fTTL9A5
	jCZT89deTkmxI1QuUwgdykkTgTB21jE0RDOLB3Cza6i2zRYW5pkXZr4s8o54EzSs
	vdJdp5R5HIvw6RtOhZ+kJMAy4nY0BXvXRK975OB5TL9AJIHNvsa+QRkENhTeaNDj
	NgMKZg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w6sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so669884085a.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842158; x=1798446958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=;
        b=ZLgLJywo1zk5KpPq1w4nEi/DvtY/manzbpZQms6DK7MKChA8x3bBumOUIwKVcHOo6u
         PrH3m6SjP54/DnN6FsmyfOHU0BDwc5E9d5XP1MuPDzji1qOo2+hyDFn6kMEKtzTHZHaI
         8sL8urLxJentt6Mb78Ms0BI14TLAzJZh54lHb7iGYnRenmAwuIlE+1E8O8rYMSKhWYW2
         FQh9NjChaKmWy3K9Xsq9PScUrYNuUxLHJHclkUh+bDBpXU4LwMMx4vdDg3Z9D4XQh/fS
         TD32DK7Ja9qkJyOk+WUp9HKSOkZ3ewK2+C1v5gnV0hkwPyzUh/S/NM8lbXYaS31OV3B1
         x4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842158; x=1798446958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=;
        b=GbWex0C5xDGtLrhy1h1cafGaiBtzBw4tR7xQHflm5rnsb0MhOJEslhkTNjPmzl/Dqf
         c7v4ZK81Q6C4G7lKLXWoD4ZCQmZq6W/AXj5DlYEyHpDeVC+stINltBUiE8H33Ar38zsq
         //Ct10HFeNDh0QNMozWd45RdrTYODw5moRZR6w6KTZqgQras5/KJZGxWd/+EwjhhPy/F
         HxcpARMjRaFACnXeY5/6x4lHQBtMoLTVkW367UoGANeIuvbk+vvd079iw+YA5WG0hE0Q
         O/zF/lgmGKz+XAqFpCRA0N6BlixgXX3ZXLWHztW3eVd6JvYHK/P96a0tvpLeaxxGmm+v
         eiPg==
X-Forwarded-Encrypted: i=1; AL+hErF0jVBwglH6EvwfeClQaciLUrQFosbpRG1rOoL12c+6GSD4G9hVfnxN64ye28OWgBwTo/i4havyvqW9@vger.kernel.org
X-Gm-Message-State: AB4q+uEd8BSHGtqRT2884HR8LoEOKwKgvkxu8jJAe4jN9ZdvE/DAjNcW
	EHE610xGvRoH8KYBv6ILTgoGrWPk3h87O2qo7D4C0zUdfBuk3rQlwq3DHWF2oPNSLZsZOVEW8cW
	aU2Vtn5S3A9J/Lm+f8GRvHPix/k0JW6PpT/Hxnj3LyI//3Ggm50KHGQfWVHQ13nNB
X-Gm-Gg: AZFdTZf78qBPwONSbNR0AvkezcgWlOYLpaw17QI2qSQfkDrF5q++fnSzKVPUNiJJv0A
	bJ30dlQTvMutDiIh8tepdYXTvfxPRdp01QvJ9+Gtk5XXo5oyp/E4K4BTL6euCMTtGmVIMjOfQTv
	BvHULKvFhGbL7CueRq6NNAkO1D4BC4lJ9Hd3bdUZNfWnFNtCTf0XJI7iuQZcu03/EuAL7iNQf0j
	rzdcp4aD1QsDc/0Y2aXghSKXkmHYGDmnlo2XXCxZ8yyg3fjarVmH56Kxyh5WlK1uJ7BPgpyZtbT
	fWDETb45WBa7SUSjqZ/FxFAxBoRvTyl2HbDKdxA4rCKxGFVsl2vm7Q/JCXzqr5Uoz3fMAVW2Bgx
	IZrfGmOVKscu+uxO3Nenqgff//w3WqKfYRxa2Yk5m8VrSBfOhHtQ/6QLzZ82Yg/OJ34Ep2Bc8mW
	Lpyw6a
X-Received: by 2002:a05:620a:44c9:b0:949:44d2:3275 with SMTP id af79cd13be357-951dc6338d6mr1192223985a.21.1797842157717;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
X-Received: by 2002:a05:620a:44c9:b0:949:44d2:3275 with SMTP id af79cd13be357-951dc6338d6mr1192220885a.21.1797842157149;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm745363a12.16.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:46 +0100
Subject: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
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
Message-Id: <20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=887;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=WiWnU75zeJ5lmewKqhKXhBK7WCT0LQ7OLStFh/WLLTY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTosld0xuA0myYwiIA6ih9N4fZ0IURWH5d/J
 VwkVnrMjyaJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk6AAKCRDBN2bmhouD
 14U+EACSYyvRdivSP6YpLigG+7Z3zfzCQx7wVWlK7StFiJOr4kJc5x3NAq/SkdcwxXqNR6xpqQ8
 FdzunSCl1+C2Xdzwu27zVz2Gvo+7+j76IwP9EARtcRESSPkQH8NrtSm5boJ1tSuDd+rbin4+s1h
 LaZnjcMZ7AYPmmuFXtSjlswaYlBo68LINBqTU85UM3i64fIbDg7KwlbVYsnu8Z7v7qlqj3ec8Cw
 ceBGgoUa7zgbwF/ZjkzwPPdQv5AeH3eOyV1dYC0dEo5jwhp/4iUg1lpL9VMQEGY7l92BAuJiHnR
 1sgiy29QPHdQr2vAFjiO0VrQnThnERnwixQXjtWAR2iZgZJtx93pxm9sfBTNyC7qIUaMJZl7LMp
 OD6f2A/Dsv6hJoqphFe0AeIUq7rEFR6Kr7QKHjpv2A8hIoxtLXx1sKP1uAquJdN5dH1sAg6urpD
 w4aBr9JR7sOxxJhhkIIT6lMxAy+vfdf+ulq2OcgIBdzRb2K6dv1W3eN/ofaF2EfxqB4TQZF4hVZ
 jE1jnnCOjw82uXmwIF/wRlgzA+QU3L2sD6d5zpqu2+8wcTyQxIOA74DOAaSbn2h58Mh9sT7kIfq
 z3BGfQtY1wA2ulsq8xMQd2zAelhMxxwslOU8nklOeJHr6e9nSuJccru2l4kWcKjzvJZz3Hp2ItC
 8pOE+hh3BUrHhIA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4HdEtErKUvNq
 AwST0NDtzyePQmFlFCjVSp5wc+O66dytwQXSniEHlDe2qBaMFd9HXxGn/hgjbI1A5EybhqNHk4K
 2toFXu0Ag0MHQ5Z2IWklu4OHVg+eekc=
X-Proofpoint-GUID: N1GnjS6qcUyGRh9KgzFKjiWWATTiC6m8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXzdc/iBGjMtID
 5pCTcmmslapfoJ8VeGegHZ1B7wRsua9JFfGKbWj0wtkxMzf6jeC/Q93PNtFfJrdYXiekfvCtGs1
 K5gQG7R2S1uO6J5vPnkPl/VX41QXYpboSXhj7LcV5gVCaaXA57Q0ms03RCqvpe2qv66W4tIL91b
 U6Yn48KPGM39XAYtSYR7Gon9uW6q0Ct2HlOIpMQVRYk9FBFomo8wtmFMtTPgrM6xRH6AdTC+bOy
 t/R1HIcKNKda+gDZ8P0s/WMDHIXtLg5/PTsVV+DciQwyaUTGXLtHZLtBBZBoEkCcxjDnKAy1q8N
 7dMJzdeGIzWgwtqVptIvpFMU2q+lPG5EZq9Qj7zikvwO4M+I8Jny04gjN/fpDxN1JXf2SBOs7AX
 DK2bsoS+KOYno2q5e4WHbrRj4GZzWGsTRWv+fm3rpIojImYy2WHnPamhpAIbJR2iae3ETFL0N3v
 ZTJHyEOp5mIcs67rUbA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28e4ee cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: N1GnjS6qcUyGRh9KgzFKjiWWATTiC6m8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0

