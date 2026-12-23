Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985047;
	b=mCwSoj6pOQG/Qq08D5RWfprmObEXA2Pi+Po/L8hgNBMLDNuEsckZm4FD5ykSSYkkFM8H
	 LXCHg1VmzOBTm63DYnvA2lMWsgW/PBHxjGpAwGFjsSR2xcx8sSuSRxVaTp+wFaw43qwsR
	 Mpd1zqoI/8g4mLtW6OHlJoOweLEzwKftb7lX4ZzSTIkd/+jGh7H/Jg10RkgFAEBJkDNW0
	 WckTupQjR2GsAebFjryjkgxTqSgom8B1/XhOGwvXWQq3plNv2FN+F1iGh1sjfZMeMUKwq
	 bKqdHZpyJGQb74+IHFOmfPQqUc2l0Ak+19A4eILDrvipCWvBrut+/TYIixoY5a95nmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
	b=2uzdxCFw0q6pl9GRZym7Dhz4gmy1ZbKuwraYdK80WYHEHAinF9gsbpNNwmHhWX1U3vBn
	 zb5J2euKRYnwWLZ5TnJEPDkTemzuDe4ijYpM44NWx01ucb4kXfAr15oKV/x9ZWGot5faR
	 bhEcRoZUFtZ/MgKNcH3lirpFA+YYIJ+g4hmAQJUuRjM9wSgCRLlxkfIFXRBnxW6Alv2M6
	 yXw9Z99BRv8Apxw6IC7BIHVFMYQ5FZQXx9sql3SFBSyAhpnzKkByyzN9vfvify9R+zlZf
	 TLIURtmQYUl0a8HmRQzHPdF7AZ0DTXK16G5rSx4ceUxuy9YSeUy7trBzjVZeAQ6T9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ga8LA74n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9097606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9097606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ga8LA74n
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa7pZ3566543
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=; b=mXhFECa0NByaEX5V
	sLQdTdjPcGgDnB0uUWTtEwAqiLz2FfQEc3ySdZYJ29YVzFBwJNt0AM4IWOHWiJTv
	CJ8N4ZqFzaBCkcbon6N+0fCVxefX5EmeBte7o76zZN25Mm0zYV7NJhmuyHgvn2bT
	62UCpmLec+1vt6DUIZxkmoY1ljH+vc3msl7lSMdtLTEHZG8p1MxVvGwoQ/Ribd1g
	jwfqvw2FeKBMPLlQiUL//ajYOPwWsb/KRx3k2gUJiPVKaLOyH66joFP2aSJ+3K3a
	BiaN5lpU1ISGxdENAVkJpAsVb6zGk9px/l76UcAtTd0rW0lpamPLTxkiHP1F5Rqy
	QvHBKQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1ruv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so321391485a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985045; x=1798589845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=ga8LA74nJt4JMec63fgfLjFMwSOULTZ/x9weF8HNgc7jFihuKDc6NOcTcfBsvMXMsu
         GTAu9zccbKDNi7OxxTC+sIesfPlQwP0aelEnpPere+L4J8Xo5XjjlC59jjG3sGCxUPjA
         Q/HjpaFTdX9dk+3kXoWSP9n5bOara3WFc6HO/B/PfEJj+JDbkTYh8IBmRzipVZleS01A
         z9/boCdxyhPD+ugFPIAIpTWb41fw5xKrFKyWtrS3+BdiBxdT2u1WWK2lk5nc7cOATgxS
         fX46v8m+jvrpZ+diQHvR2CqbWyrchYpi4y+g2d2n9CyN8Tepeo+I995c3AY5WXwxMcLi
         oBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985045; x=1798589845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=XqDsKnYSwFbI3Zws46SbO4a5lHR5dIUEFciN0KGIlxby05I36NvCI6yGqx2utLIKuV
         PTxMmN0CGpFzW2FeO9ANyST6lBgDLWA/DmhNMu1ktY04zaupCis8yRsWfzAwvfN0W6qE
         Qx3cgDtCISTvWXpwD/oAVizTTXFqCdf1rkpLA1j7U9FPDfR+5IZzWnHuXnDRXgB5dbBP
         mRyK+dQLJr9OlizjlA32b+eBKNVbXXEFSD+vzNw+jxHTpxemDjsScAchPwgqDxLx6I/Z
         thqL/lVDfRk5I/n+x5vGKLXASZ1W2LR55yZy27IDQpX8fHLpO9hpsicZcG/kPplVn+jM
         CJDQ==
X-Forwarded-Encrypted: i=1; AL+hErEewUuK0SeRX3LDi2SXcUrplsWLwc9erRfmJCRHiljZOaXNdjOQ+u9TW4KZi8r46cpQUP5WdEy/ClZM@vger.kernel.org
X-Gm-Message-State: AB4q+uH5SW5rC3cD/9JJIQ+NWcOb1x7B1DqICmrKUVJc19yHQR5oNYm+
	eKb9/FDXtH8EWwyl6OKLBDszHBlBzBkXkbUWPK7EB6sVb1mYh3nzmvOlw/brfWh8abbgrdknE3B
	aW4eMG9yQoxx317XHWivQzIhejCOMRfS31RKXQ5TzJhEOif91/KEeSDDY9UBgDD6O
X-Gm-Gg: AZFdTZdzxMfqk4X8z4qR4qNHLvlSoPEyE9I5tnE5xEhPfx+dGan6rxgoffMemSPCcCl
	0c25YGWF+njhZIxchsAkKSr6ccnFoUE87tkEFjtU0OihO+RiZCwYEso6Bk9mlAtPdBIc/W+FTJQ
	XuFoZw0DcmaVAzU3OploC/gybPUP1mkbPnS2iNmyAxOrkigVreczBChsB5MkdMJZGTnHikulGOI
	kZfSXevbwbflJzn2wsGw2ujvUjtRQQ0lDX3Dqs4ASN3aakkZBQMTQ4OFAUo5fPSM3VgavbZRFYA
	9kVQdIFHoxfsbkmrhe+02/Ee19ClK/Oc1VAwiGzUHjHaw82tDgMPtY4c4jS7vigK/jfg55uK5eJ
	BLoT+IhMWkHGpuMVsFcj+4hRQQ3WZTKICuMr63OkKuEYcgNjtyuapbxy1hmC9/w/K/I6AkUthmi
	XTf2pBfhMv2thYaUixBWp36OVtTkN7f+9vGLkCi/OWakzZjshOvPWHrNP2JSmryVZ7XiK+sLpQ
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647608985a.25.1797985045282;
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647604385a.25.1797985044838;
        Tue, 22 Dec 2026 16:17:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:55 +0200
Subject: [PATCH v3 01/19] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-1-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3078;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BvV3K9xdGP3rp5T1LPHf/KTbU6k+lfLry6noou0nzjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL8mY25mNJRgTlTjsGrfF+aJfWqwAWXC8n3S
 nO3QKCvTcWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/AAKCRCLPIo+Aiko
 1SVnCACG2tbfRk2xOj11cdKdAqeO76bBo5TjIFm69x7y2hIliU4bxiBsZdr+aDAIlQg3NuWgSdr
 Ix7y/VHl/TYHegaOsOy/T/vIbwHeCGa1RqzQpsB1esfj/toxBqOEiSp7Y2Adj+bC37vTVhRyXya
 lZ8UYQMlQHVsP7ZcY0goRA/l8Y7yZq2O654vvl9lnPmfyYIXTPhIhpe0z/4uvkdy021L3D3bxwu
 6Z95UDCy2UMuQ6M1u3WkcUd2FAhaNcGFP5zJjfykOc2GYEuezJm8n3czJTCkTrm7XFpnI7xu/ZD
 KOu48NQsjzDIMS7VoRUnsqJEXqqGmg8Jb3JNdcAmhX/cKnyQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1315 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=lSNQYDhmAAWO3Gl03_0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: IEzIeJLQi2VmqYQ9K480CMchLC3TRoA-
X-Proofpoint-ORIG-GUID: IEzIeJLQi2VmqYQ9K480CMchLC3TRoA-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwm8+m043YaMO
 MfAyvWfaoR4XtREhD5eedVWNkRKL7xsEj/Ho9kA5KPrN9XOusE1ch0jIWayUSoGvc2SyKUWTtmS
 +k/2XiBzCtBXWVVGZOoZL4rJYtG0/yM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3tY/2YR4eK5M
 XPE+slDkBZ+NXV1jtFmNcpBYDfarsrCDHccsmk0BZjXYeetehZI3xuKY8bKFIazTt7j8jCzlWEK
 kEIOq+ii7+B8fbnC7N9M3t+K7gDJb73Ne+NDJJkks05the+h1uudiQ7to6ZNM2knj42Uqb+4p8M
 QzOQDkosBglcuD/exf5Wgz/4ktgrQTXjDIoIy0ie57Cu7EvbLm8U/xnCTzXWKKe5AA3Udy68sIc
 EtmahodLvaMSa7E8O3LDZqwBN2yEhjeOK7FLhHdiewLveXKbNr1zeskieXuY8bIi2hsuscnfUN9
 OPAHwM6P0oyPcs+RdUHO3Di3TQBT/We2jtKgry1InEumwxmxaMyFzptlzorDZoNwGNvHAZmuDOz
 USQiWBpqidH/3TLiPA7ASBgdy0BJTG4EvRwZQMw2ipDJM0UkV9iJ53pRGNiSaoB60U6f1VL/Mjp
 frB6AGiGhguYRDZ/izA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml      | 29 +++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..39bfdb5035dc 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -11,9 +11,11 @@ maintainers:
 
 description: |
   Qualcomm "B" family devices which are not compatible with arm-smmu have
-  a similar looking IOMMU, but without access to the global register space
-  and optionally requiring additional configuration to route context IRQs
-  to non-secure vs secure interrupt line.
+  a similar looking IOMMU. The qcom,msm-iommu-v1 and qcom,msm-iommu-v2
+  instances have no access to the global register space and optionally
+  require additional configuration to route context IRQs to non-secure vs
+  secure interrupt line. The MSM8974 instances give access to the
+  implementation-defined part of the global register space.
 
 properties:
   compatible:
@@ -31,6 +33,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +56,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +116,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

