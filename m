Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211397;
	b=mbG4rmOxI2qh5DCoOL6IKEYcQFByePpu1iYW1ZoS6yq7pOLCGYWTo3cyMbeinIVDqrVH
	 ZJC9T1rD33HG0VBy27tcqF6Tv9JxHZ7+hQU1cFBlOLNSk6nSPVaq08bjWwZPOV5p4ON7q
	 WtyAjcFg99LHYU2mKFmlORR1t9oK3uawDBp34dM017As2Iqiu+hnmiVEtWp28adDSCJXH
	 fXFXSzZ7h/ICtAdDmepIkuxfpTQIKhobF5Y5+9rtBBnvzRRXZNakBwH4wNJ3KAy6hHlFm
	 SlNOkOwjeeztZX/69TOwegkWMKYCZNP1j2iPg78LWLviKuPZz9Z+2NhFKieYCHIn91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211397;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
	b=4cReghOVh7gPCchcWGg2Vgzi5jXrnJ1/6G73+P4Gd4/gr1vYSvurV1GqoCAbbTADPcpe
	 zqsHsjtrfWVGjX3qVAnP0/Eid2X0bDEotZZW2pCBygjkSJxcUjVh6KyuFw0px255VNzwL
	 ADlscairtRKOmN86i+6DSFfQFiCj5QhVilY8d/yKK0EQDfZaCoaSt6OMZAzqtMjJ9hrb5
	 b817sUAqBXEJOp5Aab+x7BsS8+h6/AE2WuRlxGxEgAVQ9k7m1b2r2Ixed4hz0dWr77Kjk
	 7LWeAhP68k3aXlGelm20N17a5Cp5D65dYhkGP1FGR7FHT7ssQxbIUp8QQ3jPAwJK62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+i1qgeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvabcsnB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EA3606A68C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EA3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+i1qgeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvabcsnB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2sv6849201
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=; b=a+i1qgeLOHTQtwh1
	IHdElVU3xJbTZigaSyWthWXkz77C6nBNjjU/3jEKQTFZVtF3fqhdxhPcxDtA6zRt
	Io62L4FPaz2m1UvQKrApW0jyqn+t+iYuMwpTbjKAbb293pa6X2x33y7RyK5GGyjO
	/EWUTx3RqCGlkPEH0Kwo4k6OuOL31pmrGL92MWpvfml4DIYWRHIQv6hLHXogIzNx
	ozI1bQiBnxpzT+QHQ++yLmyxcZmj4IBYzhXmTAgPH0CPRjIkQr6hcEHXaiJxiF92
	Iiar42emsIdOgAdljAF9EsADv4KbfMiZyHGJLkXKyRd6isQcWIx5/c4WzF+GJU7P
	z72XcA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4304a9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:36:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so11868001a91.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211396; x=1796816196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
        b=XvabcsnB4uVrpxnawEUO8qdUAxuGldGlEKoogRGB8zTDlsYb1HqG9lwCMWzQFAqvo2
         eDStrmUSi+z0BTx9VcBOvY1v/QXYZZxkfxGJS9tuWPBqfKUyHXkjlZMbI0ij+DMwNR2y
         2fYyKROwunp8ygYZLcqhi8LLwZfpxJ3aPR68PvyCgbngUfnIZadg/9Cvk4LHkwkoOhbi
         2T0Dac20TpkuWPtkPxyWHf9cp5DGQONTDSLaNtDmmT8Y4n7Fy4y2n8gemYttTWKuQz6i
         fXMIrZq8qwYfUhuqr+km2uLTKLB7r3ZAV1fRN65zHw3L9ncMe7oAvsj4JkePsjF6Xydw
         yqXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211396; x=1796816196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
        b=b5X0TCK3KNxVKvuVxTtCiOfSWpAoiYaOUdjefszSt1+hexdygv0itmKbs8kb5Pp94q
         p+LCBnAeyVB1H5ZVp2EwAEZR+QOBKfbGWfSKyy3xpOtXg6ckIis94xQlKaqGGUGwFTiD
         5RF6UwQMB7PZNx5au3K4EUHuSwgq787ddoP2sqwvBWZsikfmI4AuRpMMLcDSeCECrv2E
         07pWO8ESExXdVyLh45RjKTwAk0CmngaFJU4hqYlLwRalcDf4xfemH+IBh1sZay2jPnIi
         royfV8k0lcXxEeenYS9rbDeb6FkYD0feX7LyqBNyvRAYdLS9W2W5kTIkWuMT9LYzXpIx
         GdhQ==
X-Gm-Message-State: APuU4Z/ZCgOI8rb7VnlCRcwokB2d665cy2Aw8eduZoix9aGAxzA63SaM
	y3mwMh2CAiyRDxz3ywH5vChxjpN99Dy98GjV+VwhauZuGr8Uy+sSZKOqv5CYdw8tGBDTsvV/EHr
	GEMx72VLK/URHtYyNJCD5cER/KhKP1omUnWpwHHfB3YHLzznlPqP/iCwWVcvBUoCC
X-Gm-Gg: AZFdTZfso3nebffifQTFxzgbFSVivdlj//aSlLhIUbPongksuHTLQawWvwRsKQcah6a
	qlxdMPFPdmwugqVq15VFX2YQ7cSixzVZSLq3kkeuSq6Q7UO5UVh3F8abKaKFo4bqqJXLgKFu+eP
	R57iwLiRWLvu3We2erXGa3z7Vi0bUnsOufAv4rWAda+i96gZjTvqxOoq2+lpGASugE4SQwgX1CD
	85NN3zUkwSbpWsw81khcBVOliCQF9CK0K/bFcIvfJJDPhZ/Eq4srwbqVEKThn4n2Ba9+f8EoNHQ
	+jwD1vK71plqZy0jRJt6WdBU6ji4B0KPgxOTpqPPcM+DwiZLUUCJiQmGdmsijyRRiy9f6kFf7Po
	5wnXoahDTts9pZl/fbD40BL1+2FH/h40G1NOoas6tP5e7JDLyx8kL91xe21fapLRBxG93CG0HX8
	tStias5bUruM06xDKX217/TO6R/jzv3Qjk
X-Received: by 2002:a17:90b:1dcd:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b41c975107mr38723297a91.55.1796211395505;
        Wed, 02 Dec 2026 03:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b41c975107mr38723272a91.55.1796211394951;
        Wed, 02 Dec 2026 03:36:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm31078342a91.2.2026.12.02.03.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:36:34 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 19:36:20 +0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261202-nvmem-byte-mask-for-split-macaddr-v4-3-039f1b0afeca@oss.qualcomm.com>
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
In-Reply-To: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211383; l=1722;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=CH0BueJHMdUGvlQm1Dz3Mb23NoHf6wh4duU+iuOeyhM=;
 b=o9H4LBj3wDv2dQle08MIbZ4X7o0W4ANjBbeNQgnqUz6H1+mTfz/vqLmrzmhQq8MBOeO8H/tBt
 H/1WieV7m0DCzpl9vjAtepJ96A6I2yCJ1zrLCgAGk39UV0GEtLaxhm/
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX4omIWkrDVJ4P
 RkmnKXyGSwnsNpZDgrfPqKOP1+ZgYvVAKmcvImWODt9GzRyBMQuCkjovac8iWZpxtu7U0bYc5Rr
 5GUc4xJL9Zm9fawjYMakPvbJ3SRtXpy4oiQP38w8SW05qtic8VlEziwNw8r887uGFPDVU9SwK7a
 1T30zqRNbDDxPWXYalfzlMmru60i0lfQ70FCXHvFZWEMENywJRR4XGmm/PthJDOQ5fDBnE+4Ray
 mCp5mLJT7gmCHxuc7PveT1BKX9xOlakgzgonutJ9Q/dJ129SlCfXGJixTipovEOqlSC/uMG7I9M
 s3UcdJu6tG8rnt36KzHIxfdQaKPIDWyDRgS/4WCOmoz/FYEwWtMrijLgLzAI/+Kl4JBrdwkJppj
 wxxXwhB+1bvDch1Z2KPMXsHtofNBlsR/u4fSkaGB0JopcIVme0xWLpMcUsYVaXEfFKXqCmOMef4
 stiNh51z4QXIv6xYrgA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b1002c4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX/iEQmZ0Ic2QQ
 c9Vmg9/DIg8/HkGXizXw8sqXxIsLeefonG8TVHsx0LwhdA/ZF/48jaDgD2hI1EFAnmCGq4IDD2N
 DL1WRCGvztAigz4/Al/JthMcv7NBWNA=
X-Proofpoint-GUID: rrhbyO-R77pX8LevFygSo7cHwhK6H2H1
X-Proofpoint-ORIG-GUID: rrhbyO-R77pX8LevFygSo7cHwhK6H2H1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020046

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..cfe1f39648fb 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1471,6 +1471,28 @@ rng: rng@10c3000 {
 			reg = <0x0 0x010c3000 0x0 0x1000>;
 		};
 
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				mac_addr0: mac-addr0@0 {
+					reg = <0x0 0x6>;
+				};
+
+				mac_addr1: mac-addr1@0,1 {
+					reg = <0x0 0x6>;
+					byte-mask = <0x5f>;
+				};
+			};
+		};
+
 		ufs_mem_hc: ufshc@1d44000 {
 			compatible = "qcom,nord-ufshc",
 				     "qcom,ufshc",

-- 
2.34.1

