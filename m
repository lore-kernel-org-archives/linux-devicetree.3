Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148554;
	b=OmPpT8hMhlvp7mK/5gt8LKAwaPXhrnK4Bf0Tm18cy++4u4y8uZRjmaLngmefkPouEvvu
	 3p5pSmlfzecDphXSEdiz//Nhyp37AxrSJK3k+1xmSgUAJIYyq1AVmCZC9WeVuEtb75ZWd
	 aNdRI0vhermo3XrqAUvkuLxZcCB6Mp7jay8r+mg3VKIwFNWDuOOZqiW5V2psvtRQA3zwI
	 eheM3UqTX73aEcmJWA/n3pEqbclLjl519KGvsoS//LmOehDjMJU9t0PCRSEkto0OKSZ71
	 w8eBg6rLMFpdwHzoNTxHJHc+yFwv3PbKD687z/czYkZ8ZQ5INT7WWSDR0Sd/tWLFaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
	b=aayKBGYHMOuILL1HorXDKB0gGGciPIbSxtSiIu0GRlh0iW/JmnaU0cMSx1MD/2Sy89gv
	 SeWgqCmh27CeUI8swf12qwRJWAGJBGtt4Q1lAT5HIyhtSTRdlMZ6FHZpOLFRoPbCAhhV7
	 8Ot0RLcQaCgQXIDkAc1qXOSMb0mgD8xsSheyYddX7iE/kycVsCIQm+2lqG4YaVCEydp09
	 /8x/delxrkqJNyXXEolFZsgbojQn2ricnd0gOx+kerrRif4Usi/eO9Hyba8GGU0j1+yEg
	 wtG5rqX1NY0fRfGSKzfXaOyS80mQMK/Uvs+ijDCsi9kwOG9GDrJ+2zozrrastQtQB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818AB606A680
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818AB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD5jJOu3782780
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G7IF6LF4ttL
	y0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=; b=ZiKw4z80L3PgtefK7JV/8MsVrKK
	TeW/AKCbmJ9fd7J4cDBPOoDKm71lLNIowNxtXq88B6Y1yXQsGeBbKL3rg7V3CG45
	o+M/C/P/+Z2s1bLY8fQW7a58dDvTz3jVqaXvYYZVSPlhAAqITyLcztBzMDI8RL3w
	Sp6tBX4Wb7lB1uV2z30d2N84iMOQ9leRXErpkyJlvvEevYk+O3getYBEN0gEB4me
	kUuqSaTjLakK/wSMaXI15gIWnksDJjSo0ZNZ2EFHA5z3sN9f6isSqNJi2pHC9YMw
	AimVxWcxt/p3oCTGtrmAtN40/0Cpn70pyUEf5NYxLDT420q0FSQmx6teyHQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrj9dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so4156249eec.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148551; x=1797753351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=GzE9qlae82p1l0qwog9HWdxobE0OPohgG1SHNsL3T3YhWuOmuXr+IGv3tYXfR4Onxt
         QKA/MmLgg7nTdDfK3/1zrZND3yehmtY6PEiRfYYiA1zwr8VzH3UTML4Y8a4l1bDOIIgv
         0gs63Vvrd7uU9GcgActVNQ+2oc9DLBUjWXyL6SUQssZTZQefFAgc8v2HNQwu+zSh4irb
         DhbcoVOkgs5wis3yEwcPtN1LS+ASGj7DfMPsko90l/8FYJVmiwLiqhH1ZzCZ1UAe4QGU
         cNeuZeUodq60QwXUK15/uuKEXkBQ+R1sbR83BPp0sK3PNO/AUrnRtvk6niytayxU/H4q
         3x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148551; x=1797753351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=i7Ndw0bhidEwxSIleCxG8JJeP/qCXf8tbR4qkQ0kK4n0DE5s9OwfhbjLAQnljW9B2E
         z2Voz/2lCkHh/6Xpss5H7tXtiBs/8vkBEO8SHulif9wkg+tgGiJdEax2ugvgA9HsLyMT
         SKejXFQ5+8sQunwjMAnO7LnkTAGSSQRf5FEhIMrLgWQlnpLL6LKaD17eRVyXtLKmJSIc
         GVx2j8Xkrb5yoolNLTz5rIgDnTBWLS1CdPly4BfBARAEu2sJsmTX+eUR0dN1DjBYQffK
         TN9B9NWvNYFIVXlkGxzx0a/tOVfZaO56NllHxk7y1O6kwOPM7VbulDy2Qhp/OfIzkwRn
         IxGw==
X-Forwarded-Encrypted: i=1; AL+hErHTNBkDDCqez/9Z0KQ9tksEuTz1AHtvpxU5R3w2XuZ8MewJp+tRa0xbicKa/N0YushglAnHy5sSTaiz@vger.kernel.org
X-Gm-Message-State: AB4q+uHtR3zVbrCLabHeiZjt50sQa3PJUNeNONlUOkBkHO/vJTl6Gcgs
	phIP+tYoE8nEz9HCQXxDGrOUNyKjxhb5ufH+yAPdGLC6AtIyO02QG7WeEXY1nmv+P8yQ3ybdCwN
	U2wDH+mWZhf/m2Zmf8NNtUwDOhWXVhHnwVeQ2yJ9/EDHt09XZnBCQpgJ5zXZWWlqJ
X-Gm-Gg: AZFdTZdotUXZ6WPcjTk/qosbfMhS/oW5Ksi8T5hD0i4YRYvWaVZZp/jaKjOa8teOm/g
	oZ4BUhf4tkUwmWLHImm0vMuvjwSGyCx//2Goy0psWdeykI0RHWnMkP3bV2ao024cOuscW9wcymP
	pIquXO/9/GGbolv/Q6eCFZei6eDh60vMM0/VHL2TO6cO4kY+BiXkJOQJd6PTRDOJkCwk+82WVd2
	O7DjnFmhne8Vw30YKTstSX95iINhIukSVokhY2UQY1EhrCQVWfbS345hdZ29fPIZeGE6dgv5sRv
	3SyAKxGcDikP/QHkWuN8QlgSvFQWiecj31NZmWdWyMXzcVBv17Vl3aSpx80fkRi0dxiJkIvimh0
	zg916a2qmA4VYaDt0biBm0ezID8xYEokJ9uLVx7lBR2NCWmZi4RIdyYGMAK2ZXOQt1nByr0d5k1
	ux227mIUIqzKEhEHoOUjtCV3ug1WdqieMY/uuTMFIwqRI=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047210eec.4.1797148551366;
        Sat, 12 Dec 2026 23:55:51 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047191eec.4.1797148550899;
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:40 +0800
Message-ID: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6fU/rmkiQohd
 vkYBBptOmhOa1n3VP4jumi2iI1ecEnpcT9ZIjJqsE+L7kmwq8Eag96rghEu29f2abU3Ljd99LRh
 e6ZG5xOsYM28ja9ccvCsZrsmKC0kWfCiwytqDzu3/R7pBsUuRZGpNkyAEgmun4XGA9Z2RFFpct6
 liDGI46MbLxQtm4iHD2EH2qau9JrVvlHFubxFk3m2+m09XAx03x+BGst6t2wmkkokQ2K/fdTEiS
 27rMhTJnBpckBs66jhYqXNTfVMPW7y7af2nqbV438dBECpW0HMQoPmzyo315998FQnwjFwXy/hy
 zgiCv8SIPS59mduX+Jkn+fOLsw728T0icCrPW3Pjlt4Wqx1d62GSDEdp3k5kG5ThVFCEamFCABC
 LXROjlfs5sT2io4bnOfeik3tJsz9heCrIcnzwUXre8mVrdB1iSWfr//TgMRi1q/kpZxeahtUxsO
 kKAdjZQdrc7QCEtY3KA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e4f88 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: dUKl7uqRg9-Ce6Ru-JH7QeuikD7zs8hB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8cg4EBbpH1bE
 VOAgo/6VpmjyLdsVCQW8+2/4j5auP/YLNiwHLoGzHEPjqYBk2bVLUCMmf0kWKZi3FFdotref85/
 ptLCfQb/Dyj7SI1/KhoPpzTQD/5DtyA=
X-Proofpoint-ORIG-GUID: dUKl7uqRg9-Ce6Ru-JH7QeuikD7zs8hB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index ee2f4659be2f..cbcaef586ad8 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6503,9 +6503,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x0>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -6513,9 +6513,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
 							 <&apps_smmu 0x0c2e 0x0>,
@@ -6524,9 +6524,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x40>,
 							 <&apps_smmu 0x19ce 0x0>;
-- 
2.43.0

