Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407328;
	b=0dFutfyvvWAqTb9zjL4ACc68SXlRVHmuScpuvun8dnjyscxuShsN3Qq9K83HMUfRgiIC
	 NNdiJW+O9DTJxxfktTzCaw+QEYQ+uEc2AmKvpgV2tzQKBzJRilpjHinxUaS7ceewlELpV
	 iiMv9XGDiv4x363TUn+n3XvSo5R1rFCm7uQIDr/3r5I0uq/8kixtKpmsFqZW+0chb6eY+
	 43sF52Z+WI1+/RWOUxHTv0WBiuclHu6gxj7XjWFyOFuFgTjZHGGpLCWR4u/a5o+l9eVNJ
	 Ks4wRi56yCRdl8jjHGKH7IUqkrxR/XgknM1qMCFinQRZXYZsJQbE0Svmbaflfy2OJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
	b=CfRMKegtE9bpxDsmZTdCmUkL8UxiQ6q0b0I4Su/nxWxgTcFwMqnC73SXzZLy1uMSXLFY
	 eUOY0ICuPKOz5A4MNrM/bL06PzRgyvQQPCjKxYKJDZGkFWbolpyd6BytixqFMWDdgooWt
	 srTAT1wHJXbbY6ZE5I/vM3KSSGRNAvXIXHs5JF9p9sWxPAYvCLgACcicdtRMTV2r7xLGT
	 ytGWvI1WQB8bG7y+stUcBI1Q9tpn5lTt/aCanvGC082fu/9qbO+DqeGuAfbeL020IvDXl
	 IJWJahZyp8Oa0C+n4sk6/Mhu3y/EYhzOLtnV5pXsyIJXc9Kf+41ujLWE6BZ0/I123pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C477E606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C477E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rTnl105979
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJ
	XL8MFEsc=; b=TW55Kpx37hEEMBz2M94FaU261AMXq7Tj5mMsCf6D4WqgAgkFkGs
	NyoK+AeHsHUZBglMrSgJah57e+ybgOOa2MQvzZhrj16gO0vqyFfUe3SfBSUZI6+7
	mbOeJ0fDZqx6bhwYa9SDyk7VP8sZMHai08tgYUnJ8XqqVxvaIQ1b/1mUIzXVG8Uz
	dlKkrRswf2XxW9ibChsM6jPAPjOy36nsxfhzad7jMKxr9th6ABvn4aYCf89r+c9s
	TJNYnPMzukqcPDdFkmAnbQJfFyBxQ2l8lMGhtp8gHzefAnTD0vywyUkU2zOeZBsS
	Ci5TTDv3n6uy6lQJfBElD8W3yJZs/0d6saQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rek2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04046f427so2872665ad.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407325; x=1798012125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=TtXdyd6Qqj6dpoCIj9MLG58PIx45N9MpjDvi+Oi75EunUAfhZYUwIkrml0Q4LhzNy1
         xqWZpBhA6kfrvou/AZOiAxlCnw7ztI/DWlWL8ODzkslSEUvX7kdC2q8CLsOdaur17Hkw
         XGL6OWRK43YmN48tyShWRZa+fj9S69CKoiJD1UUOFqys6lusqJtsJlGXmxs+ZY3Y5DkR
         pMJMLLCE6QFUR3Np10soe81j5OKxOtsLdDSrm8lhh2T0+GphpT+AUaQ1JFc5C6J1BAAb
         pG17rmsRLl2fvoTLo9DI/R8X7/OSx76d5uZWj1fXW1FhxlR6lVSIW0UmZ+Nk+RhFqNw0
         0dKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407325; x=1798012125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=FByZXmszijJt2JpPZ6bgD+dj6mNwBcH1XS6AaxJ86BAlJEPk0UHqEByJ6FrMX7xVck
         qZsDuRY7BGPjjQvTYWxeBZy2mTt8TEeMTrXB8WBjcVJQapr++ELJEgznKhlyrJT9hS6G
         7ldhad/J2HR/wXEL6tRTjF5s1dFfRhMePd+3jitcYqiR11s8BBlhRbv2YidZHoGL4Ojj
         8D7XhvVD6bEK2xJEUD0pXE7lEA+t2uf5ShG8en21uEAs+MXoPYlt0RmL4osvWnD02rGs
         7D4o20gASrnANQG7c3ln1DThUccJM255USg9PBDrQDDeHMpuspAUHaiRvhH1fzHgd4ao
         w4Fw==
X-Forwarded-Encrypted: i=1; AL+hErHX5rq1Nv0RjJpzDl9V4yKLkhV/lp3glY15Arv6vluFMy5y+5pR3HxkskNu1wc9UkEZqjc/Ibc+DE1R@vger.kernel.org
X-Gm-Message-State: AB4q+uEqK+H0P/fiwvP/8cg0TLnYXbRjCOPU0rJS+ectopWnzgjVwB8T
	iKKeJXgmLUhAXyW5CgAULzHsAg79b0aG2HdmrTGNiilX5p5j6S+dptGQRhoZosBFKvU898Lwatr
	Kaj4IKMxvZGkko367ReXHz68PCUCMWLpo60L27R03KC5UkKWrtP6Thb0tZhXSqOEQ
X-Gm-Gg: AZFdTZcfnPoTuHtF3lQ0xN3HC/EJ48+InISsdv58RN7e68mvp2xPj7LTrZt3woZXcSz
	FCjmw8ewrEvqjaGRBkuNvtysocZrbr/c3XuATSe2KObG599Y8Di37P526iWXIJcsHk82jwoRJQu
	hQJ3HDpquJfm1LAj4yZMWiLB2LPbmNMhVJjIJt1XprQqtgzOboUPlHEPPVj2hpCHy2EcRT2rzgP
	zyqKF53kzuJooa8iDW9hklh7JG9DLtmOEbh9pCtj0sSc8TrHdRI9cjQl4hbjj08iISJhCgNj4Nt
	BIC9k/aKjfAzATYbBXJW42JhG/fi1rezSnzAqYqvwl9yk7z6ieiAn10acRkUgpGR9LrQryFtljs
	jx32lk5AGzY68r5ErWJtp37mT+bKwmSpC7OO2bA31CVJs4MuwchVVapMPveqyhK6vicgX0gG5WY
	r0ZrKNvL1Nryo1sPkw9apXK//n792r+g5N69MjH2KMuXwu0gC4lE538Nn+LfIwaWdgGklytr189
	EId
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30417215ad.0.1797407325492;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30416945ad.0.1797407325012;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm39497245ad.13.2026.12.15.23.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:44 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:37 +0530
Message-Id: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX6qNSMnEg5PJR
 Nm3Yy4PLTjb2XDV7N2niFeAqaPr5GTf1+8FIFGysTKVkj4KTQZJ9vhPQfp42+MVTaDsKH3vVF46
 gI84zv/eSZxY+KEFMs8vaGwgbyyRJfCGl77IJr0A2w0GIaQhSRjQ8n4pSsld94apEGPZgbI5/gg
 0rskUiHgwGsa/c4sSM6eBZW8O7Eji8xe0E+klX6v5illEQ2hMo50RxL41fPLTMXwPS8KvMe58XW
 TDQk+xcvjzcm92Nymxe0LpN18LVjLaiBeV3aXzZj3J7lN3ngidDGaqvV9TbfRmW/SXf1GhH3tZ5
 Y6ESmcdKa4AiC/XgJojDqaJrZVYESUPb3GDwCERSbnuECLUky/XYLEQoQFwCZ/5GZrBAuy1timZ
 2rCnyRs4DhYo5BvePc3aIRpYzAZpjPRpn/ukL+wj69D90iB6yUi77r5alkLy3nHQ14cXMBJ+a1N
 QlWhQqrYkynB+VxGajA==
X-Proofpoint-ORIG-GUID: nyfQ19DoqFUCs86Zl4LdK_LNTqjb46Bt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8DKoU8HVv+sW
 +wn5AM6eW/pXdjvXkqc4WrsA65OQ3UMT0LfycDNANm4Vx1vWZ3FRGdiDMxAUqAe1S9R4PT3aqxb
 qYfT0lKrJyakjlIvmsPj9El2QeI16GQ=
X-Proofpoint-GUID: nyfQ19DoqFUCs86Zl4LdK_LNTqjb46Bt
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22425e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document SA7255P QUP GENI SPI controller, which is compatible with
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index af9ac24debe4..9a5b95bd4ebc 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-spi
       - items:
           - enum:
+              - qcom,sa7255p-geni-spi
               - qcom,sa8787p-geni-spi
               - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

