Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148511;
	b=wYRnCVpXgS6pV6nQ8aynM/kzMuRKIR9fBX13oKazGyegzo3BB9g/6rE1zZsqi3KbVup6
	 51XYh9mymZIFxuhvsu7pXDKq734uCztcEuN/budcFNZaSVh+rC4uPTKHtp7V5M3GLuwZ+
	 c9ctaHUVO5gTs75u6JwmAELhpmfAzC9d0ZnmfdJeTgwVB4KfBitCH2Wc1vouI3kJplIGq
	 //V3h/5mXdAdiEZ/IHGG2tyoqitJ4x3o7S9/kHs0cMCxrC9NZgCm2ePWfz8Dd9sb3NJdm
	 1PXl5SQ7el7FiFiYzqhhiJqgIjdf30Lyz2/8Kpp05N05rWWd4edzpBrbmkqb05R3EJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
	b=v8wYh614/ZC1I84WEg5a3iKRCkeo7Ha6bsNG4lNKjJeTnkd/nhW5TSWqIFqqJmWbkZoo
	 uOFxMkzt9C+u17vBprNV96zpwsjHRnpOi9pqI6/2RSxDXM57xdHE/gUkh3vzXAMEYMy9X
	 2JvEqVUTqyF2bEfDsdKvzJBK3gGJS4Dl/hGig37NwjGwlBxjGtw6lHoUnNz9q51UVmLSm
	 MgVc+XfFgvWzsxSBrcR4BLdZOx5gItxmo5vcPN+QAFvBLUVSm4ZUm6fDdGpbbhQz05Byt
	 rkYaV03E1Y7/gctRRxtMjvQsFHm+20YMNxe+ZaaKxgAbHSfPb+msHXQt2nYGnVPyZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EAF606A33A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EAF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbY3D2777538
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FAY41Ff6LUx
	LNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=; b=pw0XKcdgF5w9ZIiOd3KVNeAgwC/
	FPmNhU0tSCY/vH7FBEWooshj8OFuc7Xn4E5SUUtRr26B3Yjs+gdbTy53bOIGpSrr
	9Wh04L7DoanJ5wBusrgEGSyWKpyk8rWNKA35XqhDLv/YifjG2JmM2RYfqOQQA2om
	1wPnTiTLoY4RW+pbJM1OamLWl5wrhbG2oYi8tQqwkR0G3VtakPmqqa+l6HCuycud
	JTqi5DSTFX5r95RIqKLmtGIdX8J4quZz95Dja2rIG+atGQ2gqUZfqDmJeL4vNFhf
	CKG5zACULHe7gtphleSXXJ2dPgsLdPW+KfyMwskFkq8RYv5SdcXU06cmbPw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqt86y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so2683701eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148509; x=1797753309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=LTHFrqtuvRlYvXirs09hQ3FA5gcgFytKdUymZO4tNHsKL+z5ini+nqEUDZtebIWQtS
         5aqxgp96eJm2CnvIF9ZA3pNvXFajQ2scstrszaUWy33ZY8ICJIk9pGAsl1uwPoXDEuKc
         mcg6xdjWLTV+Hsv89ju8VngWcYgpGOW+p0jvxLaKpK3cgkbEkut9jJ0zuZVCgyG9Xb8l
         xKqSjGiPrdr2rUC6Zf1NUUVXxWBBJkVWrhOrrLFnae85q+cHCSPR7mGAyUH6VxV8VVch
         o59L5xT9pXLJ3y7sI8uK5PA7tmbHp86sQPM0ObCY8YZiUiDHmOHeHh1RfFE7hIfyYNwZ
         02MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148509; x=1797753309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=cZE3TKEqsR258ldN2EL76BFz9qblv5HKHacseOsJR0VVDfshVTLsKQCB53od5FmSl9
         B5+1TWcNP7YDObnW+sIYjmrvXO4sYVrPFRvAOj2JZQ3p72zYl/CMGNMRh7c/O73Jxfx5
         tmlJNmmv+iaiX5YyiRElTPtiIgjB1Ayv8RITLWIF+/G4vC0gw9b9RFNmHr0nmIMN5NKH
         9x4bYFFEP6UFyczo12VGBQWBgq5wsRnXP1GkLVSb2TS+znVPZh118r9XJy/mqELuhNc7
         YopSM/tSMqcgbxa1eONG3p6tBv1iCHwH2toU4k5O3PUjf7VinZghfUISo2jma9MejnHo
         lOPQ==
X-Forwarded-Encrypted: i=1; AL+hErE2XqNYKRFlVy2yqKoyIXpy5NL36svyhqSwkqqHadNBr8VaDkCrcz+7ABiEF+C1lZ/6Xn6H2R9e1dus@vger.kernel.org
X-Gm-Message-State: AB4q+uHEXdzOoOv8L65O79hDgRUyu4D/2O2MGVbgVJ5DVhmV5JBer2Ir
	q1HxNU/1EVfixXUrHnN7ZjvIzs2Je787Z7mT0PA5e8qHthsZnkqqkJ0J/2kGQ9jJYXaoYtQ3xRc
	xLqbdRHDsp+RQwpw3aHNzrCCy4vfMkE4DXChLDxiq7BtkdwUiDIoOulSVHasTwWfc
X-Gm-Gg: AZFdTZdJNI5s/cehkwNCcaCXyTvM9Kz4Kgq0LuEvVQ6D4O33KIAR75oN4qw3vVhyHsS
	NeXOAMtMcRo8hOVTqfxEoYlcOCnoNQoO14FR3ZQv6QR0xooB2HnU+zqznTiZjXryHDOIr1W/gST
	Df+SHD7iDVrY5qmYFKQ9rx5iBC7gULT9RKE2nK8bVt78cqWiwz7pwmqcM371orN/MhVLRD5iD+v
	s6x4VgmBAwelBBBJWs8w5keuFjL8wFRIUu3r3Ol/HkjEuhbubu39sTaBV2o8HTwyempXNBTusiK
	bZwdX8NR8kko02XIjK54XEdiGAWFPwgv+xzpLRAQ5xebEZGpDN9MB57rXyYnHAISlQ5LH9CxEYL
	EzPY4W8G33z6fPR/lROBsd+UAj9OZdBoqnY/1E1cblMz035N023cps0UmY3F04I1fSu5EKl7Y1D
	lUgUBdtIpouMUqyTViM2Ni95mXvIWlftp8++BLuU0aYj4=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335455eec.9.1797148509113;
        Sat, 12 Dec 2026 23:55:09 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335426eec.9.1797148508582;
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb nodes for cdsp
Date: Sun, 13 Dec 2026 15:54:28 +0800
Message-ID: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: glLgPtedw03iKe9st9l3unWXo4JW5soX
X-Proofpoint-ORIG-GUID: glLgPtedw03iKe9st9l3unWXo4JW5soX
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1e4f5d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CEVaGsWyL2Os9Q1K5KUA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX91TvrVu9vTKd
 XhXW/yUM8+v3aWzTNJ7HmaiwTmBJ8R8LvjduNuJCx4SlODXI9w9hh3qic+q9diswdt9xuLs+zc+
 iliYAz6/4B1ahSZLkdzSHdw5boxYrs0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+4wO6Ba7Av/o
 BKp7pa5MoG7J3wtFrP94+68uTO6MdQ+bEGAGOhb2EcwwSkgHXO4F90P38eQlxvctJ4qvuZTdjsT
 wH41BV20f4En+xI4jenh1rsN8EoFDEMnL9g7Dc/YIzPoZJoJF4318WlrV6NNJjQSc5KspKyH6n0
 ie9v1NZegRGtVIQ5UfVfXm6m9IlFhnYea+wJYMUNAaQs/edlbDnlYq6x7k0p8rXX7a7JSG9Adh6
 UqdPwRqk0uQQLw+JC+56Gv5pjMP6xUuVH/XZ2CCLivEWfAXPtJROm9tIztMOF2hpWt+49xnFgmr
 IecehPjK5W9UddOgVIjPqNIURva87jmwP4wibM5WcWoe36RvuJeNlfHUOdD4ThWn8cG1YJE45yG
 /l/rm4htIrjNFKUqddVpv5fugAVrlqJUsHhJbbZMWDp0b4VbZvw0fYaVf8zoKMXgMhcfsnnYsS6
 Lssf8FOVxl17SUMg2VQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
1 to 8 are application streams, 9 is content protection, 0xa does not
exist, and 0xb to 0xf are protected application streams owned by HLOS.

The cdsp fastrpc node instead describes compute-cb@9 with stream ID
0x318b, a duplicate of the next node's, and compute-cb@10 to
compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
0x318f, so each session SID is off by one from its context bank.

On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
sessions held open, to move it up through the context banks, shows the
breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
stream IDs 0x31ab and 0x31ae, following their reg values rather than
their iommus, and crash the CDSP:

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
  qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
  remoteproc remoteproc1: crash detected in cdsp: type fatal error

Remove compute-cb@9, as the content protection context bank is not for
HLOS use, and fix the reg values of the remaining nodes to match their
context banks 0xb to 0xf, renaming the nodes accordingly. With this
change, the same test passes on context banks 4 to 8 and 0xb to 0xf
without SMMU faults or CDSP crashes.

Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 29 +++++++++++---------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..cb196b016add 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -7410,44 +7410,39 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@9 {
+					/* note: compute-cb@9 is secure */
+
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x318b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
-						iommus = <&apps_smmu 0x318b 0x0420>;
-						dma-coherent;
-					};
-
-					compute-cb@11 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x318c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x318d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x318e 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x318f 0x0420>;
 						dma-coherent;
 					};
-- 
2.43.0

