Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815730;
	b=BLetk5uyt2pZkdadSd2bwKcjGjd7esrPMiC6XKzju516/BIwsbW1T50/RMgo+lBPod19
	 usULW/At5yqeaAxF6MvjRcisCFSgGAFqJb5b67xIl994xL6bODX6ChPj/lLIAdplh113o
	 2t6vNnEMgd7BE+TDqYqpx8XK885zZpeUIJEQZI883asCSHQfNvlgYuXs5uM0GmCMR1unl
	 1xyES2OFSM572045mVfrH7OpufYEQbJ1K16/FRZbtCRcyCbt/EFLQ65gxN1S951yGnBGx
	 CsPPZ5eiYKXF+HhY53L65CLXhp0zBqBDuO6SWo2uIYxN9ZYDErHi/1Q4iYacavtVo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
	b=5nRienZazXKjzZIcY2HazRPnY9yvEMi1MVEB65C1and+XyDo64yEMK2aTR3pdD6pEFR9
	 p9P3CmL2Eq3wCePnTHL9d9yvAdZXQ/eABuT/8dBuYprcxjZ/GGTrq8TVhnOz73HeazQuM
	 g0dNkymEMRlPVGSxu2jZd/SIu1ERAfOBoTuooI+YzXBkPfkwrnsYNMT+TCCBGNpxl0lcJ
	 RW8aEsV5NwupkJYKoefpcJbFeKeTtaCJP9+0DwRQLK8wIXQddT1gDEDvFji6NAklvOeHV
	 g8+vEpUp39UfnujLO5pQmJQzCCC7l0DfIRuXsMFzr8vpT5yBm1MSbbkiftXZJax8xmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F226C606A6AE
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F226C606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWHE1407189
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 11:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=; b=MqpPycLm6goFl75Q
	623G+2KAbul33jh3xgvPIaSwt4JQ291DCGXCufEIYOZzo7iA5H9fzp64FhwzvrYZ
	8JQKm1639bOl0GtN4LMmsPavkq2C+W7csDHwhpcxwFg02NA6zt5SEr/UQS6gsgKv
	AEAllgM3gEEh9FgVDZhggO6yGTl5kuERygMWewvunLgoyM1ggOLW0ZAUDn2pyQSS
	XmIXbhVeu0sO1l2C6Fw8NDSxXxIhqrIUrWyRSoqS5TiKEOR8vIAKCvANkKXWeyGd
	zJXHk739WsyaAsCf9aykqbpo1oCPeLcCsWP5+93fz0JJeyPnfdNDNMwhN4DE4JsH
	AJv2/w==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb6m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:28:49 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c7f887ac6bso1356806b6e.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 03:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815728; x=1797420528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=abOrIk3575dKdpRDLRpnj2/sqZ0wGiBOMk2VcHFmKJVY9zHr9Op9A8Yo/fbHqIPd03
         twoHuSBvYMxPWK0ySOWOljIDwQkBklUMLlr/4arlyzikCwTcfAxPBAL0QCD12vGM76h9
         AZuBdNMNSPm9XIW+J/pcRUqikN5avxdhHFKntwVLuFmrYYSCfuFPxMy0CRjW5POStxWO
         bejBmlh9fas7wVLfonXO/bLDWTjlDApBGFK9ytpxXJv9u+m5dkQaDXQ1cmV1I2rNWORy
         Dim9Fpq6LryeThdAjdZIcfb3v2ftlEljywt81FXv3tRd+0axjn0d1xV4Ypf1tOZJdR6j
         LhRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815728; x=1797420528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=kntj6dSd7CrItv7mCd3E52AX1QVLGlxiOtDkBjJMR2XoZuOxU2fWPA6uWoLsMKZT8X
         e+tIdMYjs+2vw2RHwcon0kLPkUuZPw877NjUyWf9+pWz3LoQVEy8n5jokvOkiIHiMY4x
         v6Mr0kE2m62Hp4BylVVFF1N2DmZccQoO1Qc7Jje9MWuRWbymEy8V6UyDZie2bWFpMb3+
         AjQfr6i8dlZql8r7nRXLzLx/6+ApImi6hWqV8194d9WS/0mHEPZjC5jZAONYTI0IfNWg
         tKESyY5L5EqewHgDr/yffP/7qnUnwEMQZgfub+n4gPgcMLgbN70BqZmBBUVx6iRvYj4G
         V4tg==
X-Forwarded-Encrypted: i=1; AL+hErFGZyx631lXeYff78eou/cKeg02b3VEk55T3KjDEbkQu3oXGHwEJuc5RRKFRUCCmu5IYUM7oYcWqorE@vger.kernel.org
X-Gm-Message-State: APuU4Z8vkHk9Z9S2ZLeM2fywOvMEKw66l8Hud0o8/m/6cEsBfxVBkXrZ
	HDyIE7J+pro2qYIdMwvlFBX97gt8TJcVBvQKD344tmjJknQFHmUv0yKOcdGgMGST6SlBorsLtBZ
	KaYEn/Q3XtKlM43q6DvLCv/fL+LpR1/uzrmu0idxp6yELjZU2Bt1zIYJuCdLexN31
X-Gm-Gg: AZFdTZcz4eXtwCGeoTaeLtItYvzZKQMOoCCqiaTRgrzhU7PKL3McfIcPX9xNINIkhJ6
	JmwZXd5+SELHYf5BZvtsSyz14tiMZadQPsdh3ttTS4Jn9NDC4w5vtJr8Xz0MFiHB2bPQAz4hDYZ
	+AdUeQtU1aB9g0sEhlSc2wwSlbbFRTZhUgKREjLHg9HrlklxhQPVb1l1UxR0QMiFUZQxERZum9a
	OMKkWle5/sj09eNgBgGGCtyZ45zth0UY4HXrMFXpxzY4H3bn4Du7emT2lTFILZOPgZHJ9CxEqIh
	YOwVi6jf6aCYe07cWbmQcxro8oluK4W1KIcM77AQO2sElFnihmieaoBH3k4XFqvPeRuzu5vyMpD
	hFkWihiqQuDYkTLDdh7jjX3DLHibxOt8QvvEi3w8dCiRNC4zO8OczBPcsXl/uSKfS/V1vciJFgn
	SlLZmIPynR135Oo7x2U6K5
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972659b6e.18.1796815728409;
        Wed, 09 Dec 2026 03:28:48 -0800 (PST)
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972630b6e.18.1796815727936;
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:36 -0800
Subject: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=1304;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=2q2ypTLym4EqTruYtagojTf2mMgo/PF4IYuvkO5LqgU=;
 b=PRMNbsOE8/CBbvKrsm3w62IQNkANHSqYAS9oDDA2piuBhY0CnWo8NeZhXamWxqxgjSF4OY4vb
 fpD5phB3il/Bw2nhJOAeRrUrtuXKbbG4DuCo5Vc7wc0w3AlCxN5Awbw
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX36ve1tT5EyYO
 FVteJyklyqpvmsCQpd3arw3R23WVwPczQa6sEZvVQyfwHFUvA1H9vKnMWqWRUn+WzyA+XmGHRjZ
 6Ox1Jm5NNBt/a7hQ6bCbYLmlj/DHDIs=
X-Proofpoint-ORIG-GUID: htwurKZ4jQGyZFRzoWTg2ZH2orA0rBZO
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193b71 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=rLVSsyQljGi54ROInG0A:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX9Qb1LKZHCO8u
 LI11kJf51yHYM4kA8oacuCirhY7TH7rJbvxs/gUACjIQtnqebG8uAjM3E45N+R2qC7j+imoHWCx
 DeC6G2W1IdCeV02CS+9a2bAI50595e8LgbX9OQdRl1DAT+DHYJ6tyr82iFowOR+SOlxfqxKtjcO
 J0LYprBsV5qdfOXlHSsr646crFsJpNN6cpIGyQ0TnRYhZ3O5HOOGVCpEbOWTXCky920CgjD76w3
 j84YZLEh6TAHeby7HD/9pUcDUgI5HUXEETLbLM+7VSSIJsfvg1TQ6PihO2yjzDzEkiybElyRfFW
 Lod71YYwjVIqX60FnHbfwCICFcJRNRgl8btoWhtZIg+ePVpHS1mJ0v+XZrsaCiz4Nl/nzw0mpCE
 O9El4deob4u55U1cfo4AfemQM1NL9eAhv7nqU/vkRgefTwtlpYnxqUnQo2evSOPHMWDR9AZjUK0
 6LE0clbNTiMs8T0p4iA==
X-Proofpoint-GUID: htwurKZ4jQGyZFRzoWTg2ZH2orA0rBZO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

On Monaco, both QREF and the PCIe PHYs are documented to be supplied by
REFGEN2, but QREF is in fact supplied by REFGEN3. Because of this
hardware issue, REFGEN3 has to be voted for explicitly, otherwise PCIe
PHY init fails.

Describe the refgen supply for both PCIe PHYs so that the PHY driver can
vote for REFGEN3. refgen is an on-chip regulator shared across boards,
so describe it in the SoC DTSI rather than in the board files.

Fixes: 46a7c01e7e9d ("arm64: dts: qcom: qcs8300: enable pcie0")
Fixes: 7565ec017020 ("arm64: dts: qcom: qcs8300: enable pcie1")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 7b5955809866..4b5e31d5a6bf 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2542,6 +2542,8 @@ pcie0_phy: phy@1c04000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 
@@ -2785,6 +2787,8 @@ pcie1_phy: phy@1c14000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 

-- 
2.34.1

