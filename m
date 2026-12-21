Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841774;
	b=bn3K9ezMWntlM2LM92w9/kG4kPlyE/zdQDJBcNMxgkaGzHc3ZtFP/wWxBYgzqiueu4vr
	 sBbi+oIVtDzpObSzIdeP5jY8WXlDTJr+UPqOpUF7zGD9bAVLiogCEkagKCZvXSTlCC4JP
	 /+1NQ4nyzoQ4M6XPue6pHR0R7CF3EBumsv/Koch56PChc+7Fe1PqxUlobpiAgCQ7jx+rf
	 cFeQk7MT37hM2AdOqxk8iofkyRd7RS54JmHrh2cMmqCQJZ/8qmW8luKYzlRrip5RJh6NX
	 QqPR8i99PXQKOqsYLECTVldrMidD7wQnIZ6oS4revbrEkVxThN8xy74OzhK6DFGQHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
	b=QY3712hYIeFbf7oGNdxDrhr/SnzxlaYoRdcwIJW1OF1Ni2vreWI+V85oEuh7qJ6FR/Jv
	 pYtD3oce7eJEmocmcqfVWvtpXh0A3Yj/l55AIFgfNw4hwkwM25kngx9IxMb0gVFHbp3da
	 ozhAWImSvLpM1Lkmdy5CJKA9kgmncUMMqlX0SRX8/VVkJibod+HfcKFs3zlPTXrjA3qOc
	 Pg7Rzx10GU2fyJ9HF1M1by4WMh6Qsnuq0EeN1xwNheetsXOjMIWj8QzrV6PDCDrN5Xt0I
	 9ye0o93ho9fMXrQCPqlKDR4vDYc3u2fDKcxeAvlacFZ3JOH1PiY7SlH1LZfbox0D7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC90606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pRLR1847024
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cn
	qrOz1bGM=; b=kbSDSirrcRanoF9c5/BOw3zd9TBLRGRegapOl4Dki8Oloc9+dFe
	J6D4mb/AFHOgq40Nyu86CFJ2FaFUFljN4ugTHsJPdsRwYqvV9Ljkss6Bw9nlqR7I
	/C9Zt32sc1l4ZepwmNr0adQtLpKKHJESMaKbvx6RATttOGYQec4R9fPoE9qk+nKq
	uRHbVgT9C1zq+r38izv+TpbGoxmKbBIBzWu4kEmGsJ6qIzFgYfrbVMnhtWufwcEq
	RrnDCDPunBAsEwUh/ywcdtXSEzN0blufWLFSas9Gyrf+CyvfQNmjFkXrYGi75kJT
	BBOdXiphGKUQR2pEiscBkkik4b31EUV3l+A==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8bvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:29:32 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso5412184c88.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841772; x=1798446572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=DL+KM2xicjYEnmtPG8ujgHjwis/9Kfr7NiTC+EWkuZY6DlsuURfjtU3qQwGOZPfZY0
         Gt11sIfMjFc8MjmT6FGyl3Eu1iZK1RyYe77At4QPF7LmhsLOAYDsvo2Jt2YgRmxh2dIf
         lAhXDT0w8UbkcOyFZD2QLECeDqmi2uZWIKXWV+U0xpCuw35W+qfcKZ/bCjmLGgzhjID/
         fj/EJacmh8iLNGcq3hE7cOFq+vQLT8BzRSTB62DfGaS7smFQheNxLO+QxIADEa3gv+hJ
         tifl37VxiFGM7Hnm3p5A2+Lq4HGO2BKXyMjz+6JtcuEWQ+YGJuMUiUU9zNSgg1FI5D0+
         /ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841772; x=1798446572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=cn15rqxTOF1UI5QRuYpwv44EiQta4y3wP5enZDp9LVR7wpK9iakx/e5kvbHkvgkIv9
         hqOxm1uVPm+wOBDSkSJnRs044EOh5Yfxh1UxErYOIa4nOZGGyMYOdqBZWIEx1aF56v85
         RvBVhuW+nOhGrAI7ITx7VA5vjxG3zMwWb76XwyWxGujVzN2ERLJLS68LtCrmPnfS1cVU
         QTWcvcE9rIWCmebXqOVmKPKPvXgmnHaCX0NZrSEGAixYArEy6KapNr8nqRLgkHsXdNvG
         0qpGQecIvJ29M11xulylc0jbARDn9NmQqMt3e8NJ6Tg5r+2A6U8c0smUPyMD1u02/rCN
         8s+g==
X-Forwarded-Encrypted: i=1; AL+hErGdm5K1fhmgzxa486mBtvJxfa1ZLZ61fhV6fVKrNXZWjAcFZ8FOsQJfHQYPl0d+ULJR/Zq5HM1er4Ib@vger.kernel.org
X-Gm-Message-State: AB4q+uHM/smx1ztIi5w6OcSe/mA3WmAHmJt7rs1AApe1580UkGeoEMCd
	lRZTVJA8pDjwPpd9AgassiHfJA3bNTwpBfw5p0UEBsqd0mLQDKCVXfQFzApjxi92noYp/U+p1B4
	nYxvc4QqQe6fKeMC1SL2yWUnZK5oHaZ/3b429u9oF+cVjZQzFKnVHpWja7GSZosPZktFbHNbD
X-Gm-Gg: AZFdTZfloh8KSQ/1v0efl4PjnWhGkHx5iP8CSPrPUaZoYixAQh1Am5sDtw53JL+7uB/
	vtovHtEWi01cllljF7t5tyqbyFopYx6ehPs43QXAKBe4poeHmEF4QVgBUoQ+ReYCiNELoW9jloZ
	71/DV5O+QUDpNDkIgI4GCn9n5LGLBY9Y2a50gyQoYk07YTuhseW/2mRioatFXC/8f9Pe28P00jw
	Fm9no0Y1IUnMCVYL2Vs5An8lzxQxpU4lZL80PrnJEjtw2tvPhrYImiHNnJ6kR7XytCeafXjAwSq
	zZ/f0bew4l9g+STI1FMNlYlaPg6E17Z9uirzY4SMAiRfuXSuu6gCn3fqwrM4oMoaabVpkKr5qM4
	P4k442h7RVi2SjV0nSsWBoBXH6WQ18H8fi5uUX2R+Ey/LaFmxRtLI3af114Hi1XAP/qpHMZ8XLB
	s9pG/m9SrI8un3ykOa9P21mvCWLEGEn44h3Cn4e7+HeAI=
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699924c88.8.1797841771901;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699899c88.8.1797841771368;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm22520562c88.1.2026.12.21.00.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Sashiko AI review <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated reserved-memory nodes
Date: Mon, 21 Dec 2026 16:29:18 +0800
Message-ID: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX5Im4aePdwlU5
 GfbABonXNEQrB9nX3FhZeqGH7dbo1XkYEBJRv8s7ELns46gyC8VcUmiQ4JPPm4e72hJG2e373wL
 aLL96BOgoGzEFS/nFLwZYjX799mDj64=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX8u5h/l0IKUaV
 oRSwUIYZmSUyCGSAgNCFgtl1n2WUIhbSq0EKIkObrZAQ+iGAD2zjgY77cbbIMP4c5oPK+ta/zkT
 fZhiaa/rDcbMKcm8w7DrjuZq0ZI9fP+s5rJt3LO1LW8PBwvixPKhIhb+NWpOGCKvSoVpWMrc/te
 a/gDbiN+3gdXhns2a8wRvrEpxywKIrIvxTGaNWkhQBX3dOjFVHY6wdzAPYwksIJZQxAal5QBHqf
 LRSCU0N1nUWlBRplFrNmeuVUlXviQ2IbeTz6prRSjWThXH4ixMaI5gIIoZWf8TOu2oZ+9tEBj0j
 MI6z/FtmnDslFycZ7LhQWQddOto10BhKRtb6hAwv+tjARju0YsfIJklLcHLmnyP5hh90UkQzSWB
 EhdfieNN7+20dqCJU7ATG4eBBliYEV7aWcrfIa39oiYyMWViRmABjD+TN/yhOAm8CUZNeVhH1te
 5nAaQy2vHMYSjbTTdEA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e36c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=rUCRJp1dR4LrH1ovfQ4A:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: -ISWhSlZbUqM5zfJiHnoy_wVbUMi_Tdf
X-Proofpoint-GUID: -ISWhSlZbUqM5zfJiHnoy_wVbUMi_Tdf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
label, but redefines nine child nodes with exactly the same definitions.
Drop the duplications.

No change to the resulting DTB.

Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi | 45 ---------------------
 1 file changed, 45 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index aaa8d96dfa61..796cf687b317 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -2460,11 +2460,6 @@ audio_mdf_mem: audio-mdf-region@ad000000 {
 		no-map;
 	};
 
-	firmware_mem: firmware-region@b0000000 {
-		reg = <0x0 0xb0000000 0x0 0x800000>;
-		no-map;
-	};
-
 	hyptz_reserved_mem: hyptz-reserved@beb00000 {
 		reg = <0x0 0xbeb00000 0x0 0x11500000>;
 		no-map;
@@ -2854,16 +2849,6 @@ shmem63: scmi-mem@d003f000 {
 		no-map;
 	};
 
-	firmware_logs_mem: firmware-logs@d0040000 {
-		reg = <0x0 0xd0040000 0x0 0x10000>;
-		no-map;
-	};
-
-	firmware_audio_mem: firmware-audio@d0050000 {
-		reg = <0x0 0xd0050000 0x0 0x4000>;
-		no-map;
-	};
-
 	firmware_camera_mem: firmware-camera@d0054000 {
 		no-map;
 		reg = <0x0 0xd0054000 0x0 0x2000>;
@@ -2874,40 +2859,10 @@ firmware_reserved_mem: firmware-reserved@d0056000 {
 		no-map;
 	};
 
-	firmware_quantum_test_mem: firmware-quantum-test@d00f0000 {
-		reg = <0x0 0xd00f0000 0x0 0x10000>;
-		no-map;
-	};
-
-	tags_mem: tags@d0100000 {
-		reg = <0x0 0xd0100000 0x0 0x1200000>;
-		no-map;
-	};
-
-	qtee_mem: qtee@d1300000 {
-		reg = <0x0 0xd1300000 0x0 0x500000>;
-		no-map;
-	};
-
-	deepsleep_backup_mem: deepsleep-backup@d1800000 {
-		reg = <0x0 0xd1800000 0x0 0x100000>;
-		no-map;
-	};
-
 	trusted_apps_mem: trusted-apps@d1900000 {
 		reg = <0x0 0xd1900000 0x0 0x3800000>;
 		no-map;
 	};
-
-	tz_stat_mem: tz-stat@db100000 {
-		reg = <0x0 0xdb100000 0x0 0x100000>;
-		no-map;
-	};
-
-	cpucp_fw_mem: cpucp-fw@db200000 {
-		reg = <0x0 0xdb200000 0x0 0x100000>;
-		no-map;
-	};
 };
 
 &scm {
-- 
2.43.0

