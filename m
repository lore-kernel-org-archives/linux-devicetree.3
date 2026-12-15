Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341713;
	b=1IQpzHhIW6eVdUk9cjzWAKVD6LD0Rn8CsYV6V4XdhGRZrtEnUrBlKhce3lnQqRwXf27O
	 vm05lU+oRrTzagbCQ7wWLakPmTnFJd9IOAz0t7cnv+ZNNZnI/SE6Y7mpwkNMi9r3PvOP4
	 3r7FyU+xn1tJoN8cQGrADlA8CCTh1q0myUoOJ97GEk9D1X2Q4SrsKBHeRZyvnjmIdob8s
	 UbAvPa44oGBn+6PowJC2CYUhJkjtH+XWvb+s/9Fyw+s401ndX2rtoaysabPO7EOE/MgEM
	 Az/QRoRkeuWWb2OgZsIM5990r/CEMbtdpnc8zzNuiS8mxzWf1/X6je+ER5ws+R8mZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
	b=Wc4mwzSGHpeFftIjKaudrReAqPVoYXcc0gADQ9kv5mFAIT+R8vNytxhZqGMdEDEOBJKz
	 hZC9n7XiYMO5yLx7rvlBZAWpbUrSU0JqPnKaQftZX3GbBgwuLHuT1F7k8d77mYb8IkpLF
	 f+zwjD9XENkGROvCpJbdLevAvbIH1Ucguk4rUaLIrNLQV9yIAjDSlY6AEi5m7hSqjti2U
	 o4IlpfNQugglf1o/xiBeMEkyrIp3ct9Rgvt7lc7oTE3EQXwtSFKSND3JIG6NGoo30RmQc
	 tOqipP5lGsNuM1aXTCpr5ggNXG5HmNGslvA9M9crDE1Jw9g53GqqXwLeATquPhJwYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="izD/SSgh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2560606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2560606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=izD/SSgh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZD51263495
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=; b=gVNIUfySpWLJd3Xu
	Daxp3cIsN9kiMzx+XRTf5/bfKqxBXy+0z/bhh0BT0wovIZ/CBw4q6Fcabi8+NT5E
	t17Ylne2ti3cKNiTIWyTIuHBf+sAiTLpA3KR9VGApDrwmF3wzIGu03nXUcbp//8X
	eG4micm9Nl6okO3GgjkTIof+46YmF3yZsIMwxNpRqwZwIi3qiy87NAMHhn27A+tU
	eC+dOtkt0RXvrS18pVt7MWuRbQgD7M5pwXAT3y4rhqFiqt4GtG9O6e91aLKm35TG
	sPX14CNt0ONhMrp9NA+Z99FFvAU/wYAx3lAL9r+knz/cUMepjaCblDrz/f+HyG67
	Tn6q1g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31uu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:35:11 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso695963b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341711; x=1797946511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=izD/SSghPUcBKzzCkLRuO52UcmSFJfvy7GkaeEJOokAG4dAuOKYcGjJoahpl71i+Ee
         cufrjEloUeM9qjigBCgHwtMaXmMTk7rRAou7hAS62W6aRwfiuhOTvjXkmBhQLtm2yFnA
         n6x17oJPwXG8J1jzvCDt6TAMGpaRZmCyrbownlwUGhjnbH/d1PvgudrytesnZF/QjTWy
         Oc9DeKlzitWVYWaslOkJAyzCWCQhzjc3cwM5WuSPVglfLWCfwJBWC9fsU1sBeOojsFw8
         Ku3LDGuGjKJnLzKOQ7m4sbFbfj7HgbvM1zYgOeX6mScnH5IuKoZCs/oiL6K6nVAjgV32
         lhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341711; x=1797946511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=qUtGBhA/mG6wtZOmDSeQAHpMTTgVWkr1Y+90CnAXxw11a/K1O7MGfalj+mgVznwZcr
         9hYif4tDf71SQrUOMrPsJq76JUP9JZIPmVNz42fDbjYokBhpfn5ieNaRwKCQhJogjgb+
         rZMA16a1JiehMykowyR+z8CvqhIsvYn35HdGT517sZyfKmkq1vKbByisGSLSqqyW2tYB
         jRGDC6O1wkx6sLTwixI/DfJokKnmydFeWLkltLUUGYuYD7YRhhG+xTw9EyQ1YMf8LYz1
         KFGjG0lQVgZRSRdJO6K2VJ7oPxwSmqt5H2mWizTgELtVestJO71n5HWzJ7lrmEsXfTBm
         wtgg==
X-Forwarded-Encrypted: i=1; AL+hErG/QBY3FlsgGfTQM4j7Tj/hrV1Gx6NtZG7wd+XgJXsGbhSJcduNGncLtPfaSgZY0CH2BpLuKtEItUcd@vger.kernel.org
X-Gm-Message-State: AB4q+uEiasrDrGg6M8eUteyO1hb74FqJD17kZ/paG16Khm9WW/UPie+x
	U0blpXr/2HlyOjNPOt+tdspJ2bxjR29V1qsZthKq922Dodwp4ZICtWZ4c/BlpqZdhCYb2D4p/yZ
	/W3GcVsIz1+Ze5Z+wEc9aolnD3X9i5eCKgFGHX1KDoMDQ/yT34v95eAPxnCD/Q97l
X-Gm-Gg: AZFdTZcykm4L2rU5fggpYqFzsPRQQMFpZe83zMNnZzdS/V29ei77VjDAVkXaLyHJbfy
	UtDUTcklWIMj053zur7I3NYcETD/Nky7baS6cEB8oDuHFwAS1tpZr/i1wHo+5dWBIPiNQMOijv9
	vX+w57lcJhjfxFbcisA180fz9z3npBOxCeTPHhuG53kAYhJyBrZPBAzpdcQc3zFhxcnOXWdkbhI
	I3pg4AmBrK/tVw7PNVx6HWgkabXgKVDKQiamf2iJBHIRb/DnNFu6BWmCRKE8+AE/pR1/Z/NtchH
	KIZtjsRQIWA1OhIPob+TedU7CH9GWczubLIbslkXiXh098UxENw3ZpjJBYd8KVfP1MzIeigerhR
	Bgzy6BgUvgs/59ru4zZoxy//6C9bcG6+UVyJ+vXdf1sUbPfG9ZvbByl6tfAniycZKUcPBMkwVXw
	==
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722038b3a.30.1797341711281;
        Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722019b3a.30.1797341710829;
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:42 +0530
Subject: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=755;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=DqoqClNEm1hXXElUAcz3ciRakq0kWX/3CTRWLMvr7c8=;
 b=uIfQ9mTkLpf5Iw2gbOOBdqGk24ZcWlEjm/7fW6LQdf6Mm2M5XoCIYpyaJ39cB3tr6hViSfNUy
 2iMG4+lUOuoBWH+mUsM/LmihnIJFxViqhraj1817Jj0zZgIXG7RXG7R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=bOBbJXBpTyr2JeYZIkIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: vDGvElPrMxs3RG3il-2foC6c56T0PLIL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX26uNteCfNyL1
 7JL4oYTRbTZDJWRkvw8ZX6D6RhFTMBp3P93nb806VFRCaU4TOZ4TGcLEuMiFaWBUSh9PnDoz/Hj
 h+GS9uF9rif8B0Qm74kuEBGi+ZAntm0A9b2qCjtaVq0kd9yX+0hKeBT6XxDHpzCaeBLlcP8xQrk
 7KVopTHACTuhlUqrUlFopefiJoQfTjwPtpD7jajiq1JATwFOeu4izels9Bf7sB/pUbLSk2ky/uu
 4KvU+ZA3pIDNDbNFiTh3HGahshDlnQsvChbgIvPQQkkVdaCi0vHqvXZewSTvLcGkq90o8o8tszM
 YyfMhJdRrhuRDDjnw19aRaw3kEfeQ/fZbKmbxihriG7kDBFZ6Ob39EyxsPZtoJjDF1cl7Tcdn2s
 OYxie1VAzZqJ/smfol6FopfpC6o9DzwDDRGp48JCRLH6GniRHqvpu4ZnyvF/a3Cb35H98XY6Dq1
 e97MN/pnv2entj/W3Jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/dlAjekFKzVQ
 sXx2hpNa2FL3JU+j3k/z+WeQJkU6yuL3hyz+RlTBdV+RFH+RQPEIVihrtycQo1XWWjm9DxGJRfR
 uq7pNZFNHbOp09+iYQstQ0yiLhGf8c0=
X-Proofpoint-ORIG-GUID: vDGvElPrMxs3RG3il-2foC6c56T0PLIL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Add the secure firmware name property and enable GPU support on
Maili MTP device.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..411873efdb53 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -805,6 +805,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/maili/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

