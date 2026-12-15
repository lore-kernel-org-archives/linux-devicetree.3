Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336560;
	b=NLpaCM0vBPC0CZtzdw4V8DFjDM6MLFGjeo72GVkbQA4KPPesW3i3AgFKXg4EEeQfhJge
	 hZSYSvep48DDB8wsAiiLxH8k87MvSRDs7zcNLMHc50zVBqAmcZPpPVHTYFLriQc99Wpuv
	 428HKqHZBxkvjoh5a/1eju+7feHO7BWza2Z/Y279lJ5ljqLyEk24nEpEa/BkP7c6+xKBf
	 foWarNjBmdDYrhZ/HWPQnBPHGhEukb1WTg6iJKW0RV/HnC4MIZMmks5JzdyBzH6Jqyy/T
	 ETfTh76Kl8PLbMtT9WvHaW8FPGlswm4XKbbv3BKeM49cSLDNQiC6xFAxzDuCvi15u/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
	b=lA1i180JAEUhI0s+95aA/2efAollN4gjn6HyqLX6SP5GPABqS/LxexUF+h2nFP4S7r47
	 VH28+JuvpX9DAlw57HN/5gqmbkk//8lcIGx7k2OyN4FNsKeR8j1KRA4F+KgBMCELw+sOy
	 xqMl6KtnTAYJU0N+ZaEZrBZSkYS/jEiEAmETxwagvSmSdY9zCW1WS7XU1XF+IA0h1BC9a
	 +dC4yR9vwMI53iw2mvdmhekgSsZDosG2x5yssU31cRXgFYiWf+VJZg+g0eKmQ/qBr9C5B
	 4YLNnQUM4hujyNKq2mvr6Jj6QvAaspxNS12mBc3kmnLnxQKBFo83xD4cYGq8Q3+WnUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D9XWFN4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ec8fyXnX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B677A606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B677A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D9XWFN4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ec8fyXnX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Hmkv726367
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=; b=D9XWFN4pieBq8JOU
	Dehqdna3ltGT39ZmIz4FDTsU1437RZdwfgo33LQDG7y5na5hTqRDVnsd1B4RAZyo
	afTkyNWD4ODeWXS7MhkXXP/3nJEBJGffVIxdgFPEJYm9qmRLwL7HRz4IaBp2RhOj
	FvYCQTSdGHm7r30/c0NK9+n7VCYR5BQFklgSz312oZ74OBf6UNNcKMUOwxBsPs7i
	K1ITwVo3dHCrTWxych2Zhe53UaN/8kQBgNf1aiEyTtvmCPqlmCmGL9Dq3DfRqdlH
	Tew7Dup8xohqrqKQxSkxoNm49zvl1l3FX814K0LR8gbPhelkNGCx60p57G/u10HF
	G9ktig==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtny9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so853253a91.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336558; x=1797941358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
        b=Ec8fyXnXdGovGo3GalptTBWHNP4BZjge/9g/v6KT9YRo9A7ogVB54E54DULYpmAVNf
         wvdI3d02jtaiCZpl61Ckr9q+YZbBPnqryJoNayIqgn/g7wG8KRRI/IRU52vwPZXkSqBy
         tFJWqgiiPcKAkO32OYgo3zMyq2N6g0OeOnjfqcm/vLtq+wDb41BtulghNLEgzIvrHiYt
         /VBm7hoAS4/c7LFw48xDqA+GKmT+qx/sf1dB+kkyMGvfLJT0huDMC+PPtbSBRyYYcPy6
         0wy3DFMWsO+8MOrDZsEaJPkUHz7wf3+IJgKTXfNo8eFffnk147Rqq+I90SVtt8A/PqRA
         Wq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336558; x=1797941358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
        b=pZOJ5qWrd7MDjXUbVyLVCMpmPua6RmN13K0iyKp80vW1ndjnXCb8iCadzTxY2azZEr
         9L/VPmY4KPMyfmGNhUEA2XaR2Idz7vSEgQTDLK0gisjdgnqAy2Ox6uPJLSaI6CiaIXdX
         MlzytiiRfscmU6fAOcc9UyLHcNdWa9OkIIGMOmftmjSEDY6Ski6WAwzqU2CcbQKurwxm
         rdLTfPQokZRH6YsULgtGCkE+8wn5gJSm46d6qzzzwsv3ysyI+fYUtN7nMZe4m+tMD+bY
         V8KdDaQzk7+ycDCVAPPcSIkX2wAr1IYPgIAi2XqkeHgCzPKbqWX9zL7/WybtfkAJPR7t
         rB+Q==
X-Forwarded-Encrypted: i=1; AL+hErEaATmGA0X7lGA5+Gmx76ErbDY5kuCwrr/uRpY5X175QTO7KDGMw+n/Jo6al1iVKw2US7vspF1oX8GP@vger.kernel.org
X-Gm-Message-State: AB4q+uGIt2Nmkxa7c0LAx/S5N+woL+WdtrgikULLVAz1jzBuCoDkTr2e
	6k/GCTIZO7iWG0OFLVTOpd50TAtPGZ3IHTp+vuEgizybpsdyMexKcBGk6yJx44InYtDF0UtGiBd
	yh5iT4/aS8Q8O04b7A+UnxZfOaJ+/90V4JRLA/QqkLY2EMGw6am/5K7txmPgsKVtQ
X-Gm-Gg: AZFdTZdv2GPQw8a7cN7EjUq8MBpGk4UthSZwRZrIvROtTv1X5uxkl4Wq/ibyveyCJ/T
	zQVyzEYYYHH51np+po9+1hZ8/+3uaopbn6LY9/0kAsXBzj795mV+2mHRRK9xTekP7+hMYvorA7E
	XmqOP8aD9183JCbxB2X2WsEz1/26+O/eQmCb8i9nLAyeEPRnjq6MvmzDehRG6qBHAdFOSipUTZc
	WZwGuTWkSTXot0KpdFOz3LLIbMCf6eWepeWAAl2RqQUyicu5r7s1F127GrBcQ0T8Ov6l6++l5/s
	4ySqhXJE67UTmDYBRtrIb5lsfWs7srOwP+KDpvPxYIOB/idxaFjW8bzCEL2hiVZ2FSIPsFneIqF
	aNfIYWS5GWwawXHHls3dmQC/9He8yaAHb4XauxlhyT+LXw043TlluQhaYTXZxDuHgzPaAXVmrCw
	JPx/w=
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2240784a91.22.1797336557702;
        Tue, 15 Dec 2026 04:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2240753a91.22.1797336557215;
        Tue, 15 Dec 2026 04:09:17 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:16 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:50 +0530
Subject: [PATCH 3/9] arm64: dts: qcom: hawi: Add camera MCLK pinctrl for
 Hawi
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-3-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2017;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=idOq45cx/3l7clg/lKNbGWg5k+THMo8wfJ3lc7GIlP8=;
 b=zqFouD5kEZc7by5oPYy28A2ZWB1c+CceXXly1Yq2KpxJz5mbCKv6HaTjIBWaipk3gZfx14DK7
 1T3yEuBfiTYAa91RWxJCjlmAvIZjHmwNBLXT/P7AsVd8KAmTo3YNm/5
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX13WZR30Hsl3F
 07MffFrQfkZ/1etAzApZGnWMwoEHx2hNfvpEomZWHjgXbLl4JJ/eAbuA7hvFKzmXj2ou0i9bthB
 xQXuE1XgKttxs0pXI+HCweX66hSdO+0w0HVW4AS/PoXlO1SPuWY7/Bkk3D7kue2PTjHtHFk7Q5G
 Z4OAbAs4iOOeSnxhUqmk0AoVEupjMZC+e/tv9f9MaxF+oOw7Ccw8CkFJ5eyeLU38z7uad/NjzbC
 ay81rHZhweK3W9W6iw+2TvCrjbk+AdOCk3ghpP4NXgfk+518qxYjYwLZbcMZ71HSxV0N2XtK6kS
 q9w7EPL7lou6PTr5VUKzUQdKAzHCsDSbMF8jUoWozLwQJKD6rla4X6/yA+QnWoyPM8nCDhEDI77
 n+iE50/hxooj2Th6mlFREFd149+Yj54osPCTFpN4pOFLnYZbTU0pMRs5Ee5fwiH3dlmaFUapL+k
 iyMhq+6yAYt8oUg4goA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212dee cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=LoLYTzTP-NOuDkKnZLgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: GSMDox1wbEt_9eNYEZpZFH-dJDyrgjZI
X-Proofpoint-GUID: GSMDox1wbEt_9eNYEZpZFH-dJDyrgjZI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX5WymK7CNKF6K
 +QMPbdW0nXbsVaUTXsxdcW72zDt9JxaIezpEUW83T0kSxk/AmoDVDbWZBTtdmcwCjeZ4R1qSN9s
 L2Jz/15lszgHe+pWNFlwJlNArKYuNr0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Define pinctrl definitions to enable camera master clocks on Hawi.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 56 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index e5ab183316a5c037236a29d0a8cd6f40b9ee978a..ed6c7e52ccd43ac3b9d12eb1f9aadbc2f9301c40 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -5416,6 +5416,62 @@ qup_uart0_default: qup-uart0-default-state {
 				bias-pull-up;
 			};
 
+			cam0_default: cam0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam1_default: cam1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam2_default: cam2-default-state {
+				pins = "gpio91";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam3_default: cam3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam4_default: cam4-default-state {
+				pins = "gpio93";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam5_default: cam5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam6_default: cam6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam7_default: cam7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				pins = "gpio109", "gpio110";
 				function = "cci_i2c0";

-- 
2.34.1

