Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594260;
	b=hQYoqX8yocuGsndbrAKEEqc3Bcycbv8TPyd/+Q/gNilESph0oX1FDvftNrw+A6A1XMgc
	 fdUwKKZo/AK6S0SKT8oHQRat9W4cYlcFVIfKBQZ5QwgRxN4RJNj43HNu0BmVrAYDfVaj8
	 v5cHVPglm1/mH5Hlx0oWcdZXuY+R62FdcuI2sd8O9ZEWSru8cZuYlcbpydtLZ/j6yr8ms
	 +Z9q4beQt73B9UGzROzuuM56V6WzseLVQRLpalQupDaCuCdMdxgd0ueKvnYnJ93jgw+Fk
	 C+BL6LSpNEVkBoy5xHVtrAl9TfouQk4N8yTokOX1Ka2ki+B6V3+ygiVxhL2rJpBOgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=o2utkpeQHSE6ux+8SLVhwOJeOJB+dRmtvexFJD5ocz29yEMc/ZlrV4IHoHkXPmJ8wbcS
	 UGVU5M8LWcaI52gESoVEpdFw06oH67TAzMMfRXvAtUAAIzZkd3T0svc2CFKZbeNJ/BeNP
	 vmoAZw2C6FohpILrBKGrivVe92Uzs7Ewb/CdklPRmN1gB/tS6t10GtilBGRiVPCWPBVnI
	 naPqK7DrMSvHuJIhKEVhOvc/rGZ5WxqG+IQKePbVGZlxJXfZt3I9LmlgHfoNjeXvNwQhW
	 oDLqcl3FyF2v+lLbAAvB4g96gCTFl9oI1mHsFMkmk8lG3PM1e+yswzgydWLw5m5AdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCA3606A684
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCA3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdU3471304
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=UOVbX+yWX0a7hBFb
	FmDDAiT3W11sJEgKL93f4iCsWshdXXeJDPFl1LlAZxp/wua4U6Iwv3RSwIHFszfQ
	+q7tRMaDQKtqdWRByF0J9glKV2D4K4Dc8unrA4O3bKugbg2JGE5ID8+s/b3OufLT
	XKzGaNAZrF1n0sdLgPfgCSzd0hyzjnisKTbtraiXSlxE6nFYkEg92fv37+mGzUf+
	8LKd+Q33Jvr9hgDbQ9ksGZFEbKZYRtJMK2pbTEbcxBCpt9RuZoEspK1yqX9QXG7T
	8zkMF9fxAawU14tOO3jaP0OrLM2e1yJqDBZZbrCDwDoysy5g2FWmhO1dQT5kdse+
	Q/clew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9r7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso1459979a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594258; x=1798199058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=bMHaxtf+634nzVBAfh5LTyDlGq9zbD70T5HkfudehrqGhK9mlUjUV6qvXSgsI80HFA
         B5bd9CI0QIxrE7GhoJydnktPZTXxdlVLDG4epp2lYixXYlS67J/pOoY1upWBCG3cjqD2
         oRI0fYBqkWdCkqz4Nwg6NIymO18VOBvjHL4pKlmIajRB5KTB+5ziPZfu4BNO8/WXIDz8
         agOD2ZuTuy+mpT6PGw7CB8cYNtZNbcwwH8wYWSU1yVeAxPny9YLYnp9djXkKgZPa3kXu
         RVdDsvT2RGsOkzlh6tMXN5DiwnSdQLPa46FnSgLbBcYPMM//eNQpBTxSIT4cBzE+oVG8
         MvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594258; x=1798199058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=y4MW/u8h2fC66AHRQzqf10bxpIl6oMg0aSf9zPHX9OP497oIC+F5IySQTnT6ogHdbD
         3YLLzpKhBAIlDT2G4GZd+Kf62hMf4h5+/tp60/MxZANIzYOIwfPJUrlR0DArBt6t2Amq
         pHZmA10WmEc81qmsqBCWLa5EU8omR9imrInnj+xM1/28yM8QJib+12ee7BvdB+H85TRm
         79+UeWEajMjryCY2eo3bVZoo/J6AKZ9wNKXnCenC3G9cTySKXEaIPeSea+5tBWs8goV5
         6rght4/Bx7NfflAOu3d0tdnqq8uO0pXoJTp89WPJupYIHO7T/uvxSfVg6fLr9YiqeUAB
         bLlQ==
X-Forwarded-Encrypted: i=1; AL+hErECP4OSS2I7cXbPcywOghxLJp2P27b/Dvsv/Qg0nOt8Gw/UYorFW3VjUyfsJq+yw8oQhdE936Iv9EJv@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFNWU8uBSf8hU/SOY5WEXo+hyukulEScwIhW2oo7Qvs9jFPE/
	O5q8W3SMqRnvRyXYCAjSaG4yiv9WAE5sd0UV2ZZnvoIvtRXJmhfjatzIzEmXAPLJEeyzadva5CT
	z0CJyt7SEsfyaRmmMUGPqAAExfXxHHKa9OrDclZyW2kxpklxR8UU1pRgaeMqXb+FS
X-Gm-Gg: AZFdTZednuFdt54nuv+cnG3vszVxUCZpePXfK1FzDHF6PX+G1T5EZueO3PCxYrewqLP
	RPY5A8vjpaVPXHX23RQlcRDU4GY3ZBVG36LSgGgGiS8WIxDsTMLrNxVe1w1kb6xCDQ7Hu0Ie8ce
	GoSbcq9Fs5FLzPrVR2nmKIVJes5tg41tStQ0kVodsTVty5XeTy+4Kw4IPBe/WM2xh+MZMP309TJ
	hR2CDbVv+Nds65mEHLvScIaR+YndCGgCg4M5zgapT4MSltLc9ofYxvEYIB0j6rNNrMhCv0LhLpI
	13HuwdJBWV58+lm0ZH5GCgiXRNbY+kyKUALvvGw8x5igZ6Yxu8agvrfvo/BJD67W+anXaDcXQDA
	VAveMp8MKMikl8Y7K8UFNP1sohmUfiqMFXnwMB9FwZSZQSA8IqhqSYlZklZ3Yp0pOp7eMkup8dh
	MdPWV1/Ysc5yAcnA==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900557a91.58.1797594257943;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900528a91.58.1797594257350;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:00 +0530
Subject: [PATCH v9 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261218-pm8010_i2c_support-v9-1-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=sYS4uLh+RM/QnovhGW1s5/zjCPs9unY/g3P4WxlorZTJrEPtWxmaZxzZCg/uzDW1fppzLy+5E
 rA60DScB9vFBdsSPUxblwQ7YN05etE05Z2cFz1zXcLiUAC52GJEUG0a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXz1pJu+ai7dCu
 8FlhqgUfDhrysTNczt0RMZpkcoUlQjh3D8h3h8XBHuUotFsYe9/uZK0U0V5qqe4+dqniabY54tI
 OrX2CdjXTbso+QUINPaJA88TEBcq9gc=
X-Proofpoint-GUID: QpHdcZ_m2TvN_RDKEjYAlLXqC5IZVI3R
X-Proofpoint-ORIG-GUID: QpHdcZ_m2TvN_RDKEjYAlLXqC5IZVI3R
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251c92 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXxZMwlbxgcl4Q
 hiJSFb+ICDhNyNqWZLdPnVZ+xP1d5H/eADIZ7yot03Qcy8cLOcR+RrymqcxQlVx65lVnpTR/kaU
 ufBZFJ3t+lTyC7WUDL2i5xXLk5dI5vVDq1Ksub95+PZku+cmr2yZiG4pT/tm5/9Ff8Cc8QN1HdA
 cXEsSbGMdcIROBaMKuN0H+uV0PKlWsIJLMC6073a8VQeVlWf/Vbr9p6e2ifvwY2ogK2wsvKislY
 RnSdfrL4REVAuT2MeCUMd5vgIQvAtnzr4uWkPaJAexUHo9k136WfofsI6w9DztljWB5501cx+9B
 bMYDfFUWDKp8trnFAt8XACRp9I66epeeudUyw8JVKhfR2E2Pt7Yi46Xw5LLpHCm4gCIb3YXq1XV
 zEX4qoWn07SXSoy8jwArssJjycmBfVmc4ymjLvLH9P3d+mBP5z9JoE6EEubJq5EeLiKra+I5GOB
 +PeAvrfiflzqCUtYlaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

