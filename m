Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508074;
	b=CaJcnBBQSuB6vPdOmKdmKbFMUD+0sQrFERteDYW5JLjKWfGJrUIKci2ZxDs3AkTuBCGp
	 XiQk416ScB1QQoHoFGfaUkCzOLPwbbSUgCYcI8KAhMGIHBVZAXIPBsCYKc9GzIwg/Nidv
	 jMczSvWg/FcA7Yg1W+GwaT8vtt1suk4OSrdYIer0+kvn3kbwyvJengwMvFdXWoApKy3ED
	 vctRZ6Tz1QiZfVUVpF8vJHVKW0DlB/CJy3jKxm+u1oHLdw5Ty670ebUjC6dohsOgDCsyk
	 OH1/AWrThsgTxQSxw2R7Vt/VWfU2yjopIZiP8shZNcV03Bo4jS0iQKw8PuozGcjk9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
	b=U2Zy3c/qTe9enfPmKW34EotFQf5Lm7L3ZOPVIAkg2YcEToqTraJ0dBUSB1kJHAr0NVP4
	 IjVW6HVXRrcLYvM7qkADMiwMfwtlRsQq5AQiYqOGEKTEv4lPTj8g9WKaHcvPwdUGC2Ull
	 nSJf9J2AvFEWw4aPojVyeyzfD+cDVzDzp2MrghqcGGwbX+KNt2abnxuYQ+Qgip90XQnYs
	 QIXj73C2fmBGUs9kUhrdqMjal5Kfp3QQO4Hs1+QaD/RxACa+iakGP9jIB4nVST0wXc6pe
	 HCe7obDNxxKEL+ON4ZUDgqcJyrpiNnHyVppa+3iE2lEd+Xva+/kGvN4EINxySTWKoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB96606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQMqA1322278
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R22OGf6umTMSCYiXJHi2bf
	/6HYnNpiNNc/R1ZEdLlL0=; b=bgCo2XmqF5IKNg0G1fgZ95E8C5qeW4LchrGiSN
	9oxo0P0GfeiCGANIj97KYEjXtueYd8Gxfvt0bxCslOdxk8d1a/hv8jlCj3tmftDA
	SNaBbwwz+Tx9A4+cUOgLB9ziHk2NwvfAvOL1dEk1lzctuX8T3K/+t7BxwVOBMWJ8
	oZGYWVzM/9XbmF5JwiP2R5YCH6rV6WdsU7u3HeRPbOPaI8A9M0PEEGsaNS4dwhVh
	BuuUgHnmilxXWjIViM0kdHoWXaYmJxx7BcdKyU0rrZsO6l+OmSVpsI+vQEDcLaDy
	3s5pAkscKJMBzcCnacRIZK3oDySXfP5t4SrOmVOkPmmAgRRA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegj31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso6810265ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508072; x=1798112872; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=BDJGXxH1vNTuLNE6GVz/fijjGjqScTJ76+EIHPbTzWWPMsvWl1WrProoCl1z3dnipg
         7VusWUNpzNMbHiGX5mrHIuCqykrCbsmiRmwLQDM/gVIw1zlRS4sjrq36MyKy2JdThzAI
         cnaxp/hLRfj+KBKv9x0iAxHvuA7K9CcC27493x8dmrRX8ZjUkdrmoAFxbjfES+DVAp51
         VVocmQLeJZxi86z8YTG4YFWeKzdsb1/uVxfRVIZp7o4AlMPj08JNQX3ONz5VE1WUPOcB
         mf8GoCgRAq4LUH9efgnHGaFjAUUDXVNFZvpJOu1DXNFVNhjHwhBWi43cTFRsJ+Qy210Z
         UCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508072; x=1798112872;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=AoLAqzqIjDVSPGKhQTNT3XzijxblVOCmyU6nUGq5YYFE4fsYQ1erzuQYP6z6SvvmdB
         qgWLybAmPq4w9A8StAR7drq0DPv4s22LlxR8opu+ae4VVHc0XFZE4vhmdsJZL+dtJLdr
         Rw5HLJsXQJMtM5xC4plC5OtPJCPBLscd5VLE54/F/xJBN/kVad3tzeYV9oVS6m101WDO
         oLQ08xcY41Fs3unnnH9RJdgPiaafJqZbQShmlufhHhEfHmZYXtEG6sZXy3scrWka7X1q
         XF2uiWbWvwgHbJRPivDni4+RmaWZMZBv6GZqJTLmesqxEI1HK/yUZupDqWuRgN3fFmDY
         Y4NQ==
X-Forwarded-Encrypted: i=1; AL+hErH6M51/XVrF1wBBB7IRBXLFMv00bjweJBb8hUWWA3GJAYf7CpZaxTeEgZ1Y09YPXFeXTLkUds/dkzwo@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Dq2bB+095NBxW23mHLdLIOW3QNtCY5l85tTydIWZ7akRS0xR
	OTbltvzAawMWT8aNntSF0YnNVbhzgYfzPRcNYCM8KxLYZKr/vU8JWsYHIpjbQ8M3ttdeIMBDB+O
	d/ZKQg/DeLbT+NtMvkUNFq0mhj6235fbXarTbmEIgVgbqBXJvSyP033p2KnNzfrKy
X-Gm-Gg: AZFdTZcahD3NyjnV/RHZXVi39vXMnGwytT3XUJTEpcH7j6QWrLxjiMb2KtZwQFGyqP/
	DbUhpLo7cNBUtEawAiX6dDeghO8GzTlNYbxI9H5EtjilhTbyra3WR/tHjfgmAItbAfjLBuyTcit
	O3Q4MYcLqDAygSndBWLeiyeKXpTmePcJOUT4m6DHKGSbmh5DBo08jlG6tUpUjJNI3n1qGvIH0BW
	tU+SRQ0wSv9EIEwh+L48Pn5qe8yX2ZoV5MoKNo3HBK5kS0VUIeazsMtEJqcnuzphKL6w3WhLvm8
	oWwQdxz6nPpP/j3ON1scT6O2W2wvX2ULXzgQnCmylx+UYXjpnyMGMYk9/4I+U5n2kyBKeSUzC99
	7YXWx0/rKRNVI+h71HIC4GvDnS5vE4DWIwu8aPj/tZAARvC8RqnJ3PH0fctbEikEJwDZswKY1/q
	omS3CuqUvc3GvIafNMZ0VT
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092241a91.58.1797508072364;
        Thu, 17 Dec 2026 03:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092231a91.58.1797508071888;
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm16247391a91.13.2026.12.17.03.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:17:44 +0530
Subject: [PATCH v2] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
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
Message-Id: <20261217-ufs-mcq-msi-sm8750-kaanapali-v2-1-3c3c2c46156c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAN/LI2sC/42NQQ6CMBBFr0K6dgitUsCV9zAsamll1FLoANEQ7
 m7BC7j5yUt+3lsYmYCG2DlZWDAzEvougjgkTLequxvAJjITmZBc8AImS+D0AI4QyJVFnsFTqU7
 16oVwFMLkTSkbyS2Lij4Yi+9df61/TNPtYfS4ObdHizT68Nn7M99+f6ZmDhyKzGb6VFmZ6+rii
 dJhUi/tnUvjsHpd1y+Z14Qv4QAAAA==
X-Change-ID: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1697;
 i=giri.goriparthi@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pl0xFFsViE+IYdfePL57Ftm2x9yZw5wiF3LBOLEkK3I=;
 b=owGbwMvMwCVWK/tGvsrB6SzjabUkhmzl04+XsrsmzsjgPnTvwUKngm37TOw2WZ7/fXVh+cTH6
 Zln3s7l6ShlYRDjYpAVU2TJXbrpnemBjLxdN/2YYeawMoEMYeDiFICJ3HvF8N8nX6W/MULpT0Lz
 tcMzdA4vPZOn1c9Teed+aVlo/XOrVXaMDCvKn8bMfcDWGHdjVvD+Z6rnDr3WdJ/g/+vXBjfJg6l
 8i7kB
X-Developer-Key: i=giri.goriparthi@oss.qualcomm.com; a=openpgp;
 fpr=6DA5B2EE35C0686EBAD94E037D1DEC1F7A4042CD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXw9K4yy1SwTMh
 12wGFmbF65l6tDGQ7Xtnlrin1tpQVxpTZETQAUw2QsX4U/LyU+y9P1qP8YzFLz6XSBcZm8MztKH
 PQEZgbBi/mg1VxAIUI+H9LxkDByG+Vo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9T9PKgs1IQ85
 4UsfB5zJWHBVqmUadP5Y7M1eCvKTfWerPyzx36mQaVAVF6UDF5bb6rA/C9AkFeLtqWvcWrBtFhr
 nWFBOqunnbJUfM2Ca5Nd6POpMHoIs74Zu1GKMNrX7LVzege9iVFwKifVC1naMLeySXi/vW8yav1
 vf9lf9gVdqPzWx+exGpCtZTUQyPLWA1523HV3f4JsnKnWc8xGuNlcGRcWOQAIuDaeVs2eC92xJW
 PzKnNGXTMYjtpxAwLY/zzUWcEeQj+mCdbpNHuFVflFaerkH38NP5mEhBLFSYVhAeAUllJAC1hMW
 c51mkkLD26d8ikgRY1a/lLbg6c2SCKBs88eMATRZn9UCBSKpQHofiS02qo0yTU6lXVi5aQtU/2J
 XjXeYzYZdhDaCN7tW7ZyIgwtSafmav7rPA7hUxIiLHXXfRae8yS0kMh2ivS/nz3GNE1epSCqIIj
 MxZ+sgvbwuzraUj69hQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23cbe9 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=4Ipm73td55vxhAJ57gcA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 3cEhxUhiGkRKOJnyuo5OQRvSpd3EtcnS
X-Proofpoint-ORIG-GUID: 3cEhxUhiGkRKOJnyuo5OQRvSpd3EtcnS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

Add the Multi-Circular Queue (MCQ) register region and MSI parent
configuration to the UFS host controller node on the SM8750 platform.

The UFS controller on SM8750 supports MCQ mode which requires a second
register region in addition to the standard UFSHC registers.

Additionally, wire up the GIC ITS as the MSI parent for the UFS
controller, enabling MSI-based interrupt delivery for improved performance
over legacy level-triggered interrupts.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..beb526055824 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6130,7 +6130,10 @@ ufs_mem_phy: phy@1d80000 {
 
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,sm8750-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -6168,6 +6171,7 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			iommus = <&apps_smmu 0x60 0>;
 			dma-coherent;
+			msi-parent = <&gic_its 0x60>;
 
 			lanes-per-direction = <2>;
 

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

