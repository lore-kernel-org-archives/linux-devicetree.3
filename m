Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139125;
	b=iZEoOtJps58S9ytCbGNNeMvuLoBpEAsGKrGg38kzsjyHHhQmanZCAIVe8ggKV2R9sZLt
	 lwxtGrAdBaX9ZlckHHQVNKAS7MaFBMPEzVxSFIqfsBzevKVylibtmCuQy8rbXKwYpoE+u
	 2UNj2YkSyBqSqLuQeDpy+H85e8KV3+bzLYrgXyATzZkZzvJ4xunOVYUKJAKm36+h0Whjb
	 NnOTMwT36mfEKtWVAv3N1XML+Glbf/ocqqIXBmHPEm/tExKf0xsGOUeeFP9lDO7Ill9wc
	 /Hk+KG5phiZ2kfk0iIVr1DOLQOFi6fPE4OhszmwC3jq5r1aU/Yp1Lzq1K8162Ub9Ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
	b=0vznqD65aNqhXOkM+31mjOwmzCTgEFPpIiJSLZ8ah936eJEZj6nzb6SbuelssXpIEnHi
	 xEjnGIcqXPkmcv9rKUgOHVT+/OGZmJRizOBYsZKZYbm/HZiX6OPbDf3noFeFFq/Nw86tE
	 nafgV+wLjvjsQad3T73eCXmjvOr665MVFDLGRsM4aa4Lq7Ad/PzvNq5gNVfe3qRa8b1LY
	 XKXtnLmyDAl3M01LI/MaE5pdfK9xesIoWLnyfvpYDCXzfPgX7tyuKG1GRxYf5PbZdBOWp
	 OGZ+sqxWBqzabvsFg4KNNszrW4eVEJ5eyzkQ/7h/HsXZciY4l5D42iEyZjhZD7PwIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XpMTSJRA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C60606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C60606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XpMTSJRA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7EQc2931579
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=; b=JaY6iba8pqjdwTC3
	DwQh2MP185u77mdvZ6E7em2ECJaVjF2504ue5TE3cjEsLb3qSQwPkCIvZuRPeQQn
	4RvIdjHhmwwGoaRoHgRilYahitYsTbmPA/cM3QR+/muzA7FXyC4mm/b/TC+hF8rT
	NdbF+0wDQ3m6D3mO818bWy/xY82dvjvIu6aaY9S44vC3wJFgjKGXnT4TPqOPdluC
	gIgi0W3yEBSnE6sZJoCmfQ+z71fg5D50ad1ckWU7orA3VlyrwdeeIMAF0hcXVH7K
	vwaw5qsPAqkqbtK0cgLwz7yVaKDd58U9PLJ91U6RmBHR3TP6nTOXRRnLaxoXaXPJ
	I/J7hA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb6318p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:04 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so3879069eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139124; x=1796743924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=XpMTSJRAqpMXTFMtDmS5KKgxtJyJpn6l4u6KgTHDPFGkIhGtNOc7THn0wAUpSmv9kR
         5yHz77XvrOA1Yf7b5Dbg7NkbK6zLOQOrzSABTCqbiODy9ipaGyl8AtN6dNYCRxDmT3TL
         xdZ2wcID/QaBa0E64tjA2dN5kvJk84KME9TyQF6+r5c9DWLmUCcqvDs03f/4YgO+c5u2
         0fDacizzf68RB5wUoLnVAb18MT6cqsGemjeL2Qtbs65ZVCgVvQoNLY1RQH883ZpPm7pQ
         Dp9Bu5L87tJOtEtuFAC6x8N3iJ6J1EvrHUcGrzOZTeqO8zr8oYFYfNyPWXaa+iDO5edz
         JgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139124; x=1796743924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=01yLoKgkPDUNlj1cHgT8tL7L3fAydSB4Abv0H7ACv6lqsUwgwid3Ifg/pcEssVL6Kt
         0toccPnxr8eFtL43MwY0CVtbQIZP4dvynQhGTA9VxLVwBjSgBfJmum3G0VQiQcsWQq+n
         Hr2F4rZoLBWMeuUjCGkkFOBlHk+GSHB4sidBeJUH8snZQjdIAJqvlCO1Qojm4ByaXj4T
         LOcKYWP5V2VfTUe5xBhoAvoXKDGfblnUh40FkbJ2mCb5asXOPcXSZwjmPG2Gv2qrBalW
         LE5iAV8Gkz/nvcAR7D5ut8xJhZ2sTsRkB671gJ3V2zKBDPQLXjz0qR80Jw5bMvstMdBp
         AwRg==
X-Forwarded-Encrypted: i=1; AL+hErE2zC1wRdycjhEdfGbay6GBbcDLp4hIunoY21uMARFZn/MrEtLyCDkPP7AbnFNFgrUHTc7bor9vWkYq@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wtfl6pg/uMdhAxNe9gEGCB3mWgXQXHsJQfLmlR4lcFiFB28Y4
	1bgmIIqHzieo9Rcf0ft+EvLGvXTS3TdiRt5m7Yy4ZIB/F3w571SR+LKAdFQS0CYTjNRzxnmWF6/
	3m0C5sSULO5udNurtaIXngAh2/+wJkaqsMiUKXatXeqYYM8O5hEnq1tdXGzTkgVEs
X-Gm-Gg: AZFdTZcGr8HIUpwZit4OssdBdoaf694SCIukvGZwEHeEkUT9f+wJXLLBjWMxFqA5GX8
	La4JkHna7Vd0Exz7bTtltWWyHbbDzxejVfyza8zHKWJnM212VbF2iHLB45pqWCPMUCJYiJaqC0W
	Bgo/zUGl1OnUkqlqtJoEtj+HDk4lvUq7wuFuRh8Fg+U800MF8KEMUWAlSA4BJy+CwhufYh9/jMa
	gSanVO+geMaU1wchgrk9Zneb5JKHJcA84cqF+WV/D58aXpV311eTNO1EnoLmFFU40EkBNR0NUBH
	7KIPVqUWyy5njHf+GffXK3nyt/Bboq7FNyJvafkr1voY2F2SNdaLsUxEega7biwocF/Zb5yw6ia
	BmemFLdp6BtenDpXC9g60GfBfIGVHUSuvPcOOpVVWUvwkwh1l9wqfwv6GpGOimP8EMDCb4vu1PA
	LTfYYt
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40581005eec.5.1796139122537;
        Tue, 01 Dec 2026 07:32:02 -0800 (PST)
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40580962eec.5.1796139121889;
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:31 +0530
Subject: [PATCH v5 01/21] dt-bindings: iommu: arm,smmu: Document
 interconnects property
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
Message-Id: <20261201-smmu_interconnect_addition-v5-1-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=2417;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=L9ZDNV193MgcYYJuTHrN/Rk+LSdrA3XbSL8eIPKsLAM=;
 b=ZqnYqDwiR7PmypYG7ZJAv8eFPq+XnMj3FHWEFlpmpqoWtEZjujRYpkaGmHHF4NS5wtLsZekCH
 t8X/Lhum52gAI5h5KOqLDsGTPeivgZ1F+JbTm80oqtibQvMAvmbd7uU
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7vn4I30dv6yq
 lJSKme4pDKzCjs0NThs9O7xzn5GzKmhKYuiIjH5+JqVe94CNMUHCZ8mhqh5eEpPZgdOJnlcZqyV
 yf2Mh4LT3HbcATAe4TIZoJZfnQrejRo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1KpPIb10CO1r
 ZBUc66rur6XY1B/qTeXnMtw1g3rM+jN1lFcRLR/f5gozFzoJr+NXvUx+2joPbMYezK4URkRDO/b
 BTpp3KppIKsIVIsarqzPK+DgRgUpPMrzCQko9oRMMsGsZEptuHAmc5umIVxZYq4trYVVSpIZ724
 kaZspNk5KiuvksDNfVh9TyF000itXKoujxu/sLXS7raWwyP9w4325PJWOYfXeVMoEwcCvR1bP2o
 M8Zn/06UNMb+vYB/uZnuM12gZlytvV1w03e2B7PFqBBebvVZJqYtcr6D2V3oq7OxZwIHRfPZJRo
 6cIciamZpR57sgrUzEjoqYUdj0yaRUM+jib/KbhymhxfYKE4yXD6lkee+lyNd0DSYe6bqwNgyJe
 5Dlt6ZQQprk/pGKogLKQfvk68F2CRN76Ru5ZA6iYNxqCo5i0+VfRISbZ7TtfHf7Uj3PBm8chaSy
 RbaDeTldj3m1fCC61IA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee874 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=LIGS1bie0qojq0S7pNEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: mlUCp0Kb3EarHooH166Jb842KgRtoJeT
X-Proofpoint-GUID: mlUCp0Kb3EarHooH166Jb842KgRtoJeT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Qualcomm platforms using the ARM MMU-500 (qcom,smmu-500) as the
adreno SMMU, starting from SM8150 (Snapdragon 855), an active
bandwidth vote is required on the interconnect path before the SMMU
register space is accessible.

On these platforms the GPU TCU is a separate hardware block with its
own AXI master port (alm_gpu_tcu) on GEM_NOC, independent of the GPU
rendering data ports. This means the TCU can be active during wakeup
while the GPU data path is idle, leaving GEM_NOC without any other
voter and causing intermittent SMMU register access failures.

On earlier platforms using QSMMU (SMMU-v2) the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

Add the optional 'interconnects' property and allow it for all
qcom,smmu-500 + qcom,adreno-smmu combinations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..ec0fc5f7d4fd 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -252,6 +252,13 @@ properties:
     minItems: 1
     maxItems: 3
 
+  interconnects:
+    maxItems: 1
+    description:
+      Interconnect path to the SMMU register space. Required on SoCs
+      where the SMMU registers are only accessible after a bandwidth
+      vote has been placed on the interconnect fabric.
+
   nvidia,memory-controller:
     description: |
       A phandle to the memory controller on NVIDIA Tegra186 and later SoCs.
@@ -656,6 +663,24 @@ allOf:
         clock-names: false
         clocks: false
 
+  - if:
+      allOf:
+        - properties:
+            compatible:
+              contains:
+                const: qcom,smmu-500
+        - properties:
+            compatible:
+              contains:
+                const: qcom,adreno-smmu
+    then:
+      properties:
+        interconnects:
+          maxItems: 1
+    else:
+      properties:
+        interconnects: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

