Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900097;
	b=EYgDSDL6VjPJ55VMST1umL+n8vJFR3LOKkpYkXoJXZp/jDKw1kO7Dy3P+ge3Woc2w8xE
	 pJ2sAXvGSab6co7aJXCaoFoWw/0nLfH5522oDeKnw7hOJG451YL3TeCIQ8H7IkDGqCSZN
	 pw+UDE3IeDUx7YgTBa/rjJ2/pkCF1ElMhAvcuhquYKwnjJi1laQAxK5wOkJjnFd/5OEfO
	 ONZDob/vzigpwwJ+Oo6ovYCJxJxHeLVqXxAlvksVcK42xkXD7MqvFh7oB41BCvlWGGzeL
	 5cu4DMqEp46kTs5FiWOmEesZA7W2SsQ1G5ZCATFVfxH5FJPZ7ZBOgkVZjyzNrIz43pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
	b=rVTSwyN/NOzGAp0HX6ovZ/X0Vlro+YPTAW7YJk1LwrarJyWP0qUhqudxR+Wo2SDT5xxI
	 jqsgNZo7lqnjs+leIgug5GHxcOMfByjrjofc3KFO4Doxx/flBleAchsvwmilWwCq7A+k/
	 GUbof3q3owbgYa3SzbudO4e1jfn2hwmhquC4YOk6+0R4ur76EkHV9yzPChh3nKD6iQfYj
	 I21JZmbKatTpsscHuYu0MyFVByOj1x3YpE57yGT9HJPyxuPJbZMIOuwONodaYM4gujSlZ
	 AA3xcrvJyQb3/zLkcvh+MwX/8IVuhbA9wAfNEz3sqpJLcCy+MtIffj5tNvJZTHiaRNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ho4k/2cC";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3D5606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ho4k/2cC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJI1c2667644
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KAI5mZjTVRR
	OlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=; b=bGkwAjImLQhUjwVB8xETCOFFS/C
	9DCyh91rgfncZyg5TtaE9ZeR18En80G2k4eHpHYPmwzNIg+DyWQapU6SzlPHgBTZ
	cqSp6tA0JfOaimkk5ouhni/J1tFUKRKc2ABJWQGiS7jo37w8yQhWOHLUF57eWjEf
	dUptyfJdba50pffyvmhxeanHfhgjBwE9jVLhZlVcz9E3NRpV4QkXLwN5n04lJLfC
	ib8wDktjU6RS2+/Lepy3grnC6ZubWbDgSAK5g9WJ6X2KnliREhgkmNc4cWc+3u8x
	HtTw+DKbFP7cHF7B9VFueKxkZPj7NtxsA1yXAjjU6GI4kPJxAuLDn/BmrgQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s03m3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso1294003a12.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900095; x=1797504895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=ho4k/2cCOTScjFF+Q2uI7dIsu1rWe4tYI1HMARAMnShGwA6JlznaVFg4bqek8+OeNm
         KgsLIIGcIO+1sATB5YySA47D0AxbKtJS6GsYryAHVUpHLifcGHzGarIRQhjIva5IgMpS
         H7YL6GxMju42LtM7TXi60YYRZZENX6mFqXUmPL1Z3N14fzHIcBwV5rUtf+53d/BnXWMs
         DJSHJffM1XcSmH1j8pCDkiHoXnMPi7RaFI/UOdupnyXDjm83vSZmprKlKV6xiPU5/zxM
         htVBHWRfSzQOQFfwB3DUo92lA5Usoum3FwSCKv5y9pUgCY6eMuAJJW9T1SE96XweZ+GH
         4ShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900095; x=1797504895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=1WOUteW9+YUml+f6dMD85D8OPjO6v0cbzgwwWwzgVqnIeLX3brrIN5BQePRyODqZWO
         hxuAgDq+jdjXVvYh7Eg91VSklgYQfuZRAsSdD9Q1qY2KwFGqtwn697QJHqRkMVOvcBlf
         ueiPq7gmXv5eEgHrbGVGPlTmwNDS/WiFwlAwxHoVYlVlUv/ope+2H/65dWWgl40DVGk5
         LAC/+AfnUWk95ejSaVDcvIOVlHpLFsgKRgjLf01sgJeFDRHeVA+jzf/SO83euY8wcZkP
         4QL6QkMTDzkU+/0FbT5nAMG6WtG9ILNDALu4V3ZgDlrM+q89AnSFDH1ON9AuEbQ2Zjcw
         dVow==
X-Forwarded-Encrypted: i=1; AL+hErFHp3vVfr6LQ5vfoJAFzQf5zqdHBnJOlPse8/m83Xu0c7rZUvpNCqUSuGH55VKjEWpP1ssKOltiRRgj@vger.kernel.org
X-Gm-Message-State: APuU4Z8pFWYtjajoAxhKBnoBMXIfNYdipGfIMf04LQSEL8RvlAf6u624
	INEXiFm8fQwGhJq+2/SlIcoUl+KaRtYXoADAWvSWllA0ahu3oZnNTGi4Xs3uWs4zUqbUXjd7YYW
	GW8d8yNXTSNTxpRgl4GnHqygACn8S3vVXmqOSBPx8zDNwZ2IKo1hp1d1Y0YTcrVgDS1wPo+cv
X-Gm-Gg: AZFdTZdeGfD9FP9hwGwvtSUXeOcGKNwXQKCSu1baiEuKDjfCbzt+5BXRR+A01qLnVj7
	ymkQBTw2YV2UzThe7WI6NJvWX+7GbW5793k9qI269dis76fuJ42jtAwYjIQLbkMe2yIeJQMkbBp
	cnHqf8NPufta+YBFYEaxpCxeeI7hXLcDpGbtkK4m8wuuOJvbuv9pxGKWSTSU0d41uv7vU6zLifT
	pbvB1i13LEq22v9RyKSq98wusLNrSuqScTt9cGuNsbvOd+0F5ZISY1iJpPGvsABEVj+pcyqP0as
	NMjn0uGdZOlI8pkcMX1sDPuKp8PjFm2FYop1hq+cxVE+t2y1RJtLI1U5WBLGTfKQcs2PgbmnhF0
	pF2EXT0xvSEXy3O9PW3LPfuWZdl5Rs1n2DYqh5GNpYyBH76g1zj5b4Ctmrgj48iUlYnsDWjeBDU
	IQDcm/wFu9
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229829637.53.1796900095508;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229795637.53.1796900095046;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:54 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 2/3] arm64: dts: qcom: lemans: Add missing SDHC resources
Date: Thu, 10 Dec 2026 16:24:27 +0530
Message-Id: <20261210105428.1539374-3-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX034NaxqDb/Eh
 9GbS+vQCleSlJ7fyuKsA2hOrt87BsRLD1CSzoHp5ga3Fwv0BVEl9BvbGSzq47yrVA6bm7vLEH5t
 HOt/HDAaF/hLEdh2OdtfdOH6SQ2OU47v97UpZ5TO/T1LZYNb4xdwcpa+qvG1OnLv+t1WjvGrDQi
 f2i5/H79zOuljpomsMQcvwW6nW+7IwY/1uINpJOYJ7MOf29dP9RAMi/6Xs3e9hOEqgV4kkPYcXp
 RNckx6Ewyo9qlywVTqDXzzWX2DHJI/bDhZXM/DY4iA0F3wk9TLUVJgIYsiP5pgtU7H2nvSzzvuY
 G/AjUmKl/BYzhoKxgixY7JLnx3D27PjOm1oIDWdhbTuVT0nE4l4iYmNezWJ31DNK3d3IZYcUhDP
 B4rYp/cLlmUufIXA2yr25anig7gZhMtIaqqIS2Ie3lunJzPjHA+CYsV/NjrS00yS6q0y4KXwi2+
 ZHmgl+14fTUfgqDMrtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX4N49QV3bKm9d
 8jNJzqLWbD3RhXNXVwLPfnDXPPHethA4e/vCKVhpxKTBU41RzeVL4VWLMzRkTWmPAoqUub2kwZw
 OAAd5AvvzLIt7TiWkqH7s1D8/EZtYoI=
X-Proofpoint-ORIG-GUID: CWlFzWRzrrWHfRzO1Szw-S91p4XfqPGn
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8500 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cLkUB6twTbeO1ZdPm1UA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: CWlFzWRzrrWHfRzO1Szw-S91p4XfqPGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The SDHC node on LeMans is missing resources needed for eMMC operation:

- The Command Queue Engine (CQE) registers sit in a separate region
  right after the host controller registers. Describe this region,
  along with matching reg-names, so that sdhci-msm can map it and
  enable command queuing.

- The controller uses the XO clock as the reference for its DLL
  programming. Add RPMH_CXO_CLK as the "xo" clock.

Fixes: dfdbe4bf6ff3 ("arm64: dts: qcom: lemans: Add SDHC controller and SDC pin configuration")
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 6 ++++--
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..2ae492455fae 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1636,9 +1636,11 @@ &remoteproc_gpdsp1 {
 
 &sdhc {
 	clocks = <&gcc GCC_SDCC1_AHB_CLK>,
-		 <&gcc GCC_SDCC1_APPS_CLK>;
+		 <&gcc GCC_SDCC1_APPS_CLK>,
+		 <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "iface",
-		      "core";
+		      "core",
+		      "xo";
 
 	interconnects = <&aggre1_noc MASTER_SDC QCOM_ICC_TAG_ALWAYS
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..c0071e29159a 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -2937,7 +2937,9 @@ apss_tpdm2_out: endpoint {
 
 		sdhc: mmc@87c4000 {
 			compatible = "qcom,sa8775p-sdhci", "qcom,sdhci-msm-v5";
-			reg = <0x0 0x087c4000 0x0 0x1000>;
+			reg = <0x0 0x087c4000 0x0 0x1000>,
+			      <0x0 0x087c5000 0x0 0x1000>;
+			reg-names = "hc", "cqhci";
 
 			interrupts = <GIC_SPI 383 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 521 IRQ_TYPE_LEVEL_HIGH>;
-- 
2.34.1

