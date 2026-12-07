Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641144;
	b=M72NtDCezHaFNFYBvelP4JRroI9JRaukL8to6gvxW+OVpOgfX3dvEf1d5bK5qlcRzRW+
	 r2jh8absg9xiYMN4ClTa9xBwPnbiL7lb/+JWxxA1mmqbINgKd5P8QyrXm5zFejMipWT5C
	 jRUAUHHsXk4tYh+mArMga6AYQjuxr2SV1yRDC3+nVBCcdCImIh8vQbiuk4IYH/o5axHBR
	 ziSWhGytV/6zWLLoVXU+iVI82ZTNonGkZQRp5ozQ8TX4MkGDfcKvSYnGXJ65+tu4RU66M
	 qdV4C6YxdepJXU3+3e36rBIimeXYaiw6nakObTE3JK2hrs0rqKnzXQr2rAXg5bSj3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
	b=GC1AoTyvZECNCK44OGn83bzquYpkDC7YnhcBSPI+StzOEunYT6dPvH6p49qIzGzD9vvd
	 Vid3ellE1/1i73HsLiSs2qwi2W0iPVjT3DBHZaM7c9Awnv9wyuZO60pP0jbTYHHibdSyu
	 r9TBQ+1FsFnwXjOE/uavAcODmqhCx/OdiINaw3/pyJo3cVtN+gMQYV98NwDgjhx8ntqiB
	 OJKjZqoN21WyXtK4GNcqtwSuhDeUv+UFkFD3A1GV1g/QN2E8TjonXg2rIR1sLs1tiUMgW
	 V78GwzfZboyWG5UvyvJfqwZWIMkgDRwDRImqvSESKrtLgt7WLslP8Vt0bkF/MrZ2d3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYQfgUSq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vo9M2ylR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51A7606A699
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51A7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYQfgUSq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vo9M2ylR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBME4162387
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=; b=VYQfgUSqsmMKV19x
	5qG21bBeaknGeMv6vI+WYRhCn77QzWK95mfvhmIgzwdtalw1z5I5VLCL0HfHLhzw
	b7+tXuW7bUrwa3WV1w73BNcfIb6B96CzDaaAlDYb1DYRDgkgOBrhVwj9ic0VwKHf
	MMBx6dfhrd2e+qNaMPLWiyIlBYDn92b6Se+0Bhk3XABOUvvH6RcPuUMwpmEkcfN8
	+aJdQpFM9rqlgsOQdwXS+v2OpvFTQjcCHjr1BoXLS4SmSbeJMYLzFuTdYmLWpj70
	dlAX40xcC8Phyvv8SeLe3ADXcneflY2uCMEuGzq8D1Ji+QHZMZn3HMvpzOHN33Aa
	CoeY+A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt063p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:59:02 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso3600556a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641142; x=1797245942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
        b=Vo9M2ylRGmTlXSoLyNCtmtdeLQQVDpMfHjOXUQ25T0IS3wyOwfnpmO/o4662VxfJau
         Nt7b0BjilOEYiPFSwhcVHX487yOBuobs03mlC+4sX0vkVY+r+ybWQe7xlj6By1QyHXts
         5Q6E8NZPtRt6bIu5LtCRJkGj5A21i5iSmqrX1nrHxgnCGh4BqddENeHOF7ISpsjqDXod
         Mwv9waAfWSivWr5MNoam/kZKeU9/sZHZgphgCOzEBsBxxt3ekasblHXiNQkJnHjjyFO+
         WjZ2PkQXYbLNhy+YLNW48chRderZvx7m4jo94zJO07eYv5KGrJmfQjAxcnE2sGcBPCxF
         /iZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641142; x=1797245942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
        b=vxD9Oujr9Hwsk07EWt1ndqCHnFTjHe/cd01RImE77/g838e69FoLaoBsYHewN9klEV
         B+OA0bBA/fwl3twTTejB5MP30DB4zkg6TfEviwRfh7SaB3xf7krjDvPid3aIz1waAozU
         Sb8v3QKxkI6nc0E7nEuZrFn2nSRyevh61nIZOxwdquEWr+8EUUYEAGGUeBBIgNK9roH2
         YNn0Qzgus8VKjj+tRRBUwJFf2Y+FMu79I1vPgyJPwlAaWClNSG3XB3FyxqjB3xfszSeM
         AnzrlBdiwvGy/C3n+2olIfjA94Yp/fNTiBzSFWAVCcRBl9Y3pnUpwXXxub8CkKaxSXov
         zFeQ==
X-Gm-Message-State: AB4q+uG+rRWS/RsRcr5Uocvh7SbzCBJEFx7sr6bDQd4OrZDCPfh59QFV
	CXq1HSql45azrVPTkn+ko+hCVQVL5kA3UAbHZM9RAU8u6W02mWw6pkCUB7ZRAtJzpnbiYwKGAoM
	RxU/Nr6iwEqD1bLmnHrYtkgMf/O55Z9rTz+4GJZjguobax95Lp/kBvUGH0lNS3f9c
X-Gm-Gg: AZFdTZfO/9USUBKUElmQP6qhhrkVtRr1EykfVUInyz4pj99NAIyD2VT1eaO+z4bPGDq
	XMOS1KJCLK+1wTkHTnK94dksbyuWWASGyUx/m+HSIvkh/l0oBdy/zK5exViQZui9KM+xAra3DjB
	Bqozks+ByQRJROLdHr4IytH4ggV5MvCaaJVk/qnfr6Y5YhqPCrnpdJ6HPTbvmOe5pNzy83UKfXf
	Vt1Y0kJyxmfslofYJVRKMBn3kQUzWp97yZCQdvMMyYDDuW3JQUtJC/Yk1nTZBAnFUTAuEyrX3dW
	dYGBlj9ScycHTZm0F6ugnsAH6VKaRexAEwKKhxSbGUbf6MYggdVT+bRIttjR1P1p/u33nfQLKiM
	DZJO+rb8fRzdgRevW0czKn3IXr+ob78YAs/3+Taaa8NzKz+wWAZejR7BMzuyw/okgUi0xHjySJD
	6kgNgXK+3/B+H02KgCHTBuyy9n3qc7dluz
X-Received: by 2002:a17:90b:17c2:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5e0631938mr6393578a91.19.1796641141587;
        Mon, 07 Dec 2026 02:59:01 -0800 (PST)
X-Received: by 2002:a17:90b:17c2:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5e0631938mr6393573a91.19.1796641141138;
        Mon, 07 Dec 2026 02:59:01 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:59:00 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:41 +0800
Subject: [PATCH v6 4/5] arm64: defconfig: Enable Qualcomm eFuse Ethernet
 MAC layout driver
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-4-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=1163;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=T5B07O+lXacyHUExYMlcGMdaLZyUidu190Dvo2OTMU4=;
 b=Y6vdEGM9xCfFjBLjd0rvUv30gmXRtKfNINu76hS9RTzKGHtfvUKMD+nADeRYLom2G7jjjf4Xd
 lBZMzjdGTbuCJ8nuznrqQBhsnDdvI/6FXLAlHBeYLqE9+UWYi4I1OZX
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXw0Y7vEm1hAar
 BB4cCiJrud1qFsJQHSeE45qvGbvF1p2wuKUi4yuVfRRvLQl4zNJ6mM7mQzvsgkEQJiS7TkoOchI
 6UfjcGOpmVkPYNYV+2O4Z+0A3z5jFpc=
X-Proofpoint-GUID: Af22BB-G3gnjk1XOT5i9mVzkr_gOqL8T
X-Proofpoint-ORIG-GUID: Af22BB-G3gnjk1XOT5i9mVzkr_gOqL8T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX1+u/1gAbzHiK
 fPOAYSMhuQavD09Nz7IBUTEAH0BbifmCaEcD0UZPWehbCRgafycyD4VdGlrR11egWRpbgtbhKnc
 56prBkUwRjUHR9m/6idoaaC4R1/2Q39sTXhLma2hjX0n4fHoip/4j0IZL2POCp3Q2z+QwT1/wWa
 cFEjEBGExP48UJmBtHvGgjzSqCiY/r0b07AGKNLe5wUsx3ubxQoF1k8slPjhe8H6x3XhmbnfIqG
 Y0edTWoB/usWsAS5lWzM9E+2MKZtq6kdNjdrqxNu1sHSbQOy+pJDGjp0T3x7DvMJ+knFAy9GH8B
 YIQiqudt4V83psN+h3nZkkAgQfDl6JSIYspb47rFVgqAu99IJgrWsM1LGv70KnsIgzwkUTD6KOj
 amw+Tt6l1Z9u2T3K1yoAS0AE168hQo1P6FBY/ThyjyqrIq2rnkY3vgwn1Pun1GzprFWYcSgel4y
 IBdADzO0FSTqmK9HTdA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b169176 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tNUjHwjOoQRk4wCrrYAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Nord SoC stores Ethernet MAC addresses in eFuse registers with a
non-contiguous byte layout (e.g. bytes 0-4 and byte 6). The eFuse
registers can be mapped as a QFPROM device and exposed as an NVMEM
device. Enable the NVMEM_LAYOUT_QCOM_ETH_MAC driver, which reads
the mapped eFuse regions and handles the non-contiguous byte layout,
where only selected bytes from the physical span are compacted into
the 6-byte MAC address. Without this driver, the Ethernet driver
cannot retrieve valid MAC addresses on Nord-based boards.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..cd11f9f29b27 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1722,6 +1722,7 @@ CONFIG_ARM_CORESIGHT_PMU_ARCH_SYSTEM_PMU=m
 CONFIG_NVIDIA_CORESIGHT_PMU_ARCH_SYSTEM_PMU=m
 CONFIG_MESON_DDR_PMU=m
 CONFIG_NVMEM_LAYOUT_SL28_VPD=m
+CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=m
 CONFIG_NVMEM_APPLE_EFUSES=m
 CONFIG_NVMEM_APPLE_SPMI=m
 CONFIG_NVMEM_IMX_OCOTP=y

-- 
2.34.1

