Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116698;
	b=PijEDHild5++wJNP1mCa7FnPPFfDNfgqJr/Ni+2/o5IR0/cRHBAfNOvlXZuOtu0x0X1X
	 /CND0WYtqfj2wYNJWOFupGKa42YrblFRFmKDcDp29UCvq1XjzEHjCEY3gejFfRTSPtgR+
	 IEAgvu7KB1tidNj7z2vscOw5ehfxA+A7ZELZ67Kes7Li80OLzr7D0o2SnKO4GLtN/HIH2
	 K2m1+v16zDRqwwSlmdlOFzxdseKt2bJIBcivqAyKE/RiodYDhVpvU62hP6rOfIIw8LMq9
	 UdL9bTnLbqUpDN2iL1O5wBqRdgdTb4gdg5rYKeVKwkToPgsFaYr6ak6trBMJyyX17MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
	b=Bh5Yxm706sIDFPjXjo8BB5rq15nS6FN8zsAb+sul/NaYs31tVhxHdNoFrY89o6JQIBDi
	 K3efi86WVG6NSHA5gz948ihWww/8SaRCoXCwZfZOrhteq/ImgJcmcvD+qQupUiglilDMa
	 MJaarytDvrZhUWV5PYsLrv9O3wgF8n0n8wRsaedDciavtgwUwCxkKXl0PctmG8LjgAY3W
	 Egcta5nhg0QWF2juSF9msr4RkyZvvcUSAssbBBoEQFRiE3b23rowaRPjF+2iwtn/LUCdh
	 2xGr2OYD1daIeLhms4FKY4qzG4/ayJCqf8T1laqnqZwpjsnSOoPvJiE9l52ZZcyzvqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BD1606A692
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BD1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B182gim1044286
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:18:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hCdkHLdsV+c
	maaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=; b=QdYSj45A5IOvKX29zP0Rc0VWuH+
	qTjJDduZwq9Cc52/GcC0yW7Ij6JPO4uexnBpRyI0mRCeSH6jOZM+ndJ25JrtvO3H
	UFaWW4C3ID9brF8NH9Tc1f9hysDVqb1Ssqx4BkILTM0/4yUoC5IyE4hTrc6EguCH
	nVOvO/rDchHkb3qVPxk+2s/iWmEadYZXOTQqSm7yOKb3HNudfkFIYPS+vxYapbQf
	T1ChMunXR1WUXIlmpC1l+mlnD8DSkfqEKrj+3QcWnt4OnFUOeiL2BAGg0REpVqUo
	PJssLYKhVUKbRzVKRoesJgwNak5dey508MU7cxgI4pTfwhER5dMLv/FcH7Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:18:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a064f294cbso9024515b3a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116696; x=1796721496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=Zn210D0TkEWjYH39zeeYws27TpoKHwsitblksGKt3595DeE6V5gh3DTdl5dD5ooYlA
         o2lVYgfQGxIBIFImyU9w6ICULlSGIP3FAKeBX0bRWshyvCmRKqpe+xigilU2+NaKZYHo
         QMEgJovh915ajtynETaDd4Xig5TfgfDZBcz62yk6U1menalIurwMY0REr70TQEqVk3po
         3k/KV6frttuXY+BBOmDheS6I0zeV9x/o2g8BKrC8GU4A8HkGzzsIX7SexjSp0w3uz/JB
         H3cqHkX5cwlUWKRg5tqdpgh26xZ3MomgFKNekh99ikH72eM5NvEUPlm5AwWXPMjqSMBB
         YzDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116696; x=1796721496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=SwmERux23UJBkZd1FAk9tSKsy8Ql9EGERtvQZnpK+FjxYmnMI4vbFtOxsmSAH/98Ie
         EvUCcGoND7Haq3PaDibMmB7r2bnpqgBfZY/SNjA/2ncUUzbokLE/u3H5Iet/n5v26Jtj
         VhEJ1Q1mUwSMQmAtExtjAxePLt36aD7dbTf0boSvJJn2Lb56g2v3PQoXlCLFDCVYjiwB
         q09VYANRkPRO7iPK2He+4RWccUM6TX8fpF19iIf05LTb+2jCS1AMxejTmqR57sEC2Uvt
         keRt5a9zDiOEhSrvsNWNip2mKSu08J7z116Yok8zZmQysXUO9pAr1Fcs5IKVVe/zQa/S
         R/DQ==
X-Forwarded-Encrypted: i=1; AL+hErHBvIidvTEsu5LGO/zaSff9PMuZMEk4RnWykJ91T6oKJNPIWqSMgCepxpMSLvHg2xuFieugzvuYpW4b@vger.kernel.org
X-Gm-Message-State: APuU4Z/Eu2nuHsirOIc79B/0HIlidJo7evveFNE0Kfq3zbxCvJBXuhZl
	iqQNf5qLZp6jATGDYlTp1HDZ0pDM6G+RZNfMmFG/xLiTQafd2TXRPgDBpCXT6AnP6VIBz35BUwb
	JVsDI3vY2SFYaf/pcoKF44iKSHUYAF1oEKKuYHD4C9BKD6j78i4/lMjbQ+ihChjaJ
X-Gm-Gg: AZFdTZdp/WY3lqqjr7OIdBvMOlCKnWcjGAn8ShyQYNd/7/HsOWWVsbkYML3pRjhijK5
	qjJ49llBK32p5xC42r081vuzYUDAjAKa7v6r8KGj77+SsTc6+9pQ2Xt0Eh5V5SRPnxIld69jE1O
	8vo9Wla9FoX+y+qb66xuomrvPbDe13IyPuhmef4e6m6Cu06pJPeZNIlHoRIEj3rRGLne6nz5Eyu
	kVM20/j0MiMElfJcgavi//m0wIN5jbKhTUoLjnjZPq7ogAJFy85+QQDbLx96azHT1SAeHviDSHi
	eRDi4zFoD5sWvrK2g0OghFW99PhSsdipBbLI1h5pT5nPt1uXDy2ebbnFO93zsodR/bwjV+b+V/s
	GxWnTKmzH79d/v/DAxCASIO2f0AIoT9JGiMlndQGbnAHt36t6xKQESonYSnpjdsSmRYkBnNbmmC
	UJO5RBmgJMIEEFcbVoh0UEZ+Wddu1rlray
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706844b3a.23.1796116696147;
        Tue, 01 Dec 2026 01:18:16 -0800 (PST)
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706817b3a.23.1796116695644;
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:26 +0800
Message-ID: <20261201091727.415871-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DhKPeBkycE_RsqMgexX2V44FMHnU0X8w
X-Proofpoint-GUID: DhKPeBkycE_RsqMgexX2V44FMHnU0X8w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX9sGglEZsKNq3
 j6Rcr5bLRr82MYGCXayCBT1N7qYHn2IJIh8b4yDVXa9pw02+VvbHVDb79zXi1SeNDfHGMNnfp1n
 phQD39YNm/bzcHKgV1uClflc6a9vtllCWeDJrhLBlSemVClA5dI1CZrIudyMdHS5GIpovchuDUk
 88LuA+MGzOyXF5TbZeb9Qv5NJXf3B5YGm9A+TijUD207vbTALhT+t7EGMMS9HiJgJRea0b7WGOg
 FrKSm2Vd7Y1UlIvQr+zpjERDgCcUq3dXN/YqZvyxwRPk9ofN4WsbVWw4K+VRLe7oQBmkxDxJ9T8
 NqzpGACfP3rhn/CaKYKmLguVmvWwVTGlMsxJBpkKruqSBEXElFI9WO5B3nhapEPkKIj/+N91AC1
 vq5gknUabMVRwk7AO5uAFmH3SaSAjrbe/DSwmICfN+BCOrWyVXiiL5h31wvbfD1wxwYKsFQG0qQ
 DHyq9mceckz3Ir8pFZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX69THJSgNZv06
 U2gT9DZVJ2wjw3pMkXdbTXR6++4QA2Oi04lLR6mvMjWJ7jhwWnW/m3aqkRVF+8FvXHuEQZ2mwQO
 JVKZ3FG9kE7H+9Z3DUNR11d+kXw7ubQ=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e90d9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=zgm1Kg8FUmBngLn9JoIA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a238..06bb9e7c2c57 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -564,6 +564,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

