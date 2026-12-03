Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309623;
	b=Ndeem3D3/Gs91eoxZjhQF0gxZJVOLyMBkdiU9lPurUG1q4kb8sr7md2H3iNv0HpYmJe8
	 WMwiTv5kCJ1aaw1yQIQtjbvUCr639y40Sh5nxoPHVwgY+p/s3WW07J+32qfvEaU3LEOuB
	 8PDZGqRr16NC58Z7PVGCsFEWELBFN+72rWCUnicGMIX7SrndU8AP406+p9Tg0v0yzkMQd
	 jX+0vThbiqk/+HKmPf9PAX5ivMl0CKAihO1/ShAdnkssbHXltwntFXgzzPGGKHANzenfP
	 Omb4kTdEBTk8wOrzI+vuuU2+YGhLmrACD3StFUN3e0TgQCu3bFCbCsglUh4pFp57IVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
	b=PSo9z/7eSfCudcCNnD1yepSDvzUAStJxI6cqg0KvekV7600CNV+NH7crOyRAbS8kILWk
	 ZK7oUaLBCo90rHTjhYdjSocuaXnzpGS9cBlaouEWmjnWEW4PTr75ertrnEkgxMVH0mwK4
	 6mJ+tsyo+RY4W/ioXIAh+64HLRz6BUZE4rUAGdCi1BikUIk3fyGywI1DqUZS02zfe231n
	 fOkxqkmpXoIfvsjnmNbqWLzemiOzjjFqIbmWIX02IRoTnD1xw5qu9kMgyRE1JJ9tPmcXP
	 GKl0eAwJO7YE/xUoEjkAlJYHO1BbOEzEYz0qJUliuNLMVK+BAE1R+618QADWJPGLiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D1D606A334
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYAIA4192318
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=; b=R93vYlHLQfijDJ/n
	F6vBWCgSOgWCjG7em5yPuuiIZxRx0Kn7YKB+USaenmzoTJBDFIJm3ijsujEraly1
	bAzNx1i4BUiEkGasxOY8kcE/CTNGymyV0XuqRml1o9o31IHMzDXkkFbBn6EZQzy7
	zoDg0O8llstfq/K9fUMU0nkNGHrf0+ukuDnc6aA1QfSHuWmo0sY2XAO2VIYsMAdR
	xe6X+s7ylWJI4ob60BIDJEDSSWY+GqEagPJPcNqN5RY7nPS12fuhGhcL1i2QeseC
	ixZpRjYzKow2gtaiQAmwUFVu8h7NEnskuAMniUa/nrOVfYe5dBMYhxoatl0Tixd5
	P8vLPA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99tj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:53:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f09a37f41dso114574845ad.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309621; x=1796914421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=VUUgUl1exI7W4SJgdiQUIy/xnHIkaNF2f2Su7PaTdySSXyJMiACpvA3wEYxeBz38fI
         nvIjUBphH1G47Bydls8eQXmI0vQfNe1DM+TtrJFhW3DZBoZ9EtbaM21aedh6IXiOR8tF
         1NgRb/r3p2PI+sjigp1dflg7o+NYh+u3goPi5I2NWgp15F5x1WIfvlvqUbGEsZ7Mjewg
         1eRDhiyMKZaz3vGGjzdjk6LGtLAlGRgGcnhzzkcine+8aRB1DsdB/mxtzhD3NPlfs5UT
         JJIVA34WcWoi+b8yNv7rxIipju5XLLnVkI2rRXGimGLIyXjBPZKy3U9d7eDtpf3mYtVi
         RE9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309621; x=1796914421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=XqTqZ/70kOG7kGFCjHw4USHq61MozIyn9SSq4dSOJ+1iJKSNzBKxF1bpFTsgPT1PZn
         f0JRD4On7db470CysNOWgXLw1Xv8uY4kkgMFVB1ShvGKkCPbi/PHLIaG9hYD0ZNVdvTp
         UwQEWYuNiS00OUQ+OOdiiuVeExLoSJVds2SqDmS7PBAzQLc/H+L5xk29B2iRt344/qcH
         NflZ3xh/qYXOvM4p4rZ6Bg2ynpGAVkbKqo4lFA6F8oAlqbP5ScFlHp5jZZAu+lsvRPp4
         gFT00sYjdOl52YwvwowpswAxiLtP0Sg1f0ahcIGpKD6++uGIhuApnLU4C+S5djtqLt/F
         /L8Q==
X-Forwarded-Encrypted: i=1; AL+hErH8v/x9PlIT/0YYkRkR12xp/fIs/rqmqeb4WUaX5syp5lUODDnm1tFWMFP2OgNDKKdMMkfWhrS6Cf7l@vger.kernel.org
X-Gm-Message-State: APuU4Z97XTVFh1mOYL5ezczJwZABflfmcWfjOGOmFf8N8hPJZIyxo332
	pOX20gaOsGU9O8ULVPjdsfHlcYj5icKBgqUpR5o8k4D3M1T72AkZdLGy5frqG4B0cGI9GMB2xq5
	W6dlmHT4OGvkYllc8ERNcAh44f1pKe3FJYO8xc2i9ggSPfF8BZGQ4XO3TorBfx6vL
X-Gm-Gg: AZFdTZd/AggXBIk+NuL456ORP7NMJy3r/YVYbRCNwPH7NtEMKbfjtkHqhk2xXvlJUa9
	2FcGz1pGSOeeOwvDjaz8l9j8lLFFF5HosH3+n5YBCyczx9zfOkhYqvh3B+AuwWxxbuPmu1EQtFe
	6ISuEur7IKKZmyjU1HEqIhF8y0yRfj2x5DwGrY83xpfSQRgUI6Gy1w5GxpSJWR1zTQmf1PXGfD0
	YsrPZgoL9xI9j/yvMFi1l+zVdgV+n3X4seEA8kOqnX21wZwkIEHEVDvPvcyiNvwiQe2Z3FPcZrv
	muxd4wtSsZmiiCYSKnvRG6LUxCDsmsEXHawTW1lWR9uXjF3gKibvHqksey5rqc7naRysgMgGNZY
	aGoV88Rx7HPF8f8y8tifJJ2hcrBbMqw0hXSpyWHUKoX61xMAmKX7JXZr2BWO4vJOTdnnW6EU18x
	736ZWHfaTcew==
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642825ad.37.1796309621015;
        Thu, 03 Dec 2026 06:53:41 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642435ad.37.1796309620436;
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:24 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b118275 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Z1WY6L4yYhw8-TYN-yMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: BRu-cw7nq7xlCLc5NdIfnpC4h2G6OG25
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX8fG9zayjczkH
 UWFyuAuy87sHloDYnbcgf9swdYrc6Mqsj0gLq+UPIeMDXDJNpo3K5/cZ/NNbrsy9b+dn1AC74Y7
 /oKzn9rWG0qUaXYzRoBssUL961ew3VwtZWC9JLMvgulY7JJFAaC3TW4ok5PfYQA6SIVGOBjxIdq
 rTxEkCsd5E4MdCsOdPDREvXW3r6HMnxtP4CdNKc3OUHPV0WQvjB0ylc75KOGH4S7tiLyeNRg5li
 pCp3i650ZDoWPkFSzohGZ74YORZpNGYKgnZqR0p/nx59zlxLptsk2ZdTAjh0T2+U5G2pePsth54
 9dA+pl+MsOp0KjOM7LQ8RcLD4kJUczPBLHlSwx9Zd81S9Nw/H2J5AD7GBNRydLquNaVschaINVa
 TNMO8t9HSrMqHmipiW4cC7YzIyZMvwgbGFPGsWSsuPhZIVEyjbbgzv/Rwj/8qbAfHpX8PgviCfZ
 RHokzqovi+W+R3wLOPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXxNlM/PjRCc2n
 kamyrtiOC7A9dwslE5JG+BvUfOM/qjgFSVF0AQIpap+CTqgSCrGBZ06cSCr1U5VOhT3SNF+IAgq
 a0VH7NvJJUmjBmU1twUyn/gTdOoy4hI=
X-Proofpoint-GUID: BRu-cw7nq7xlCLc5NdIfnpC4h2G6OG25
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs
and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..efd25483adcf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -197,7 +197,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
new file mode 100644
index 000000000000..50c5057f6683
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
+
+&remoteproc_cdsp2 {
+	iommus = <&apps_smmu_2 0x0b60 0x0>;
+};
+
+&remoteproc_cdsp3 {
+	iommus = <&apps_smmu_2 0x0f60 0x0>;
+};
+
+&remoteproc_soccp {
+	iommus = <&apps_smmu_0 0x1960 0x5>,
+		 <&apps_smmu_0 0x1966 0x0>;
+};

-- 
2.43.0

