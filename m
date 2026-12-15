Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354914;
	b=nVXqcPLYzdRGbt5EaVfCgUr/7rc0bM0e/wW0FcAH1vhaGnwDjzlQLe7sWLiNZKzxHUPh
	 bAj536nCdFKOIVmQawCfjMjeP+adOYX6kwCpkwH5z/TXPCfhjfgbFZpo0ev9bXdouXrzi
	 dc834o0JZEIItu02RJ/VQBNOnHQ5J7NGma/k4zZbGqGbR8HloiwzOKk4RGewk5Oqo7DJq
	 6Z5hM6y7v6g/UEkE3aklsjmQ99w421lmJpHpcMov1qSzULrfhLnPSgkd5teU+PW+mOLxg
	 vp3aymZXUo9wD8zhsR1O3WIMJv0J5N4ScBM7jVcc3P4N1KYwhkpNn63egUdJUhjppog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
	b=AEzwETM/CQiQeiLVis7vNIQBiTJthE41bg3wqxzHx4D7ppcdjorCSnbr7gn2ZKk/meXF
	 nAM3OdhQlaxPG+MfK2mYz6iB2MluaZwY8dx01kiKyH9XGdhZv1iTxwsoYNdJEcPicNsqL
	 J1LM7EW5B7B72/tfky1qW+o09K2xb8dfhfYEI4/G7REIPdcKEMvl+RfEvqx7invZ4S0B8
	 LD9V5C2kKN6wsCaLDUM3vbAhJgcRWajiP0ehC7IbLEfjndn8aHsT0Ufm/6rtWdtUKrG93
	 LFmrq98ATUkpAsQXLb4Cd1OSOhxskQCdnaSa1iUXfYL1DXPESKgjJrqPs3fjmgPIg/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFJbu6oO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHjDXQUd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A76606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFJbu6oO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHjDXQUd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwleO1802210
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=fFJbu6oOWffMoxDf
	NHC3pwrjGObRlirSEz23C8kIWKCuSxpvEBCQH/XZ7Hw0MvJxJYWdovU5HwIilRTt
	2bGon7gHPExSaY/E4VVJybdMv+vTJSn5ZhzzhCgXbxunZo7G1Zbgw7KT3BOozBJg
	PLoe1DKDvRQAMt/bKWnM3CSwTnoCHfPz3j8rYvmj+OO0+IH0GolqkLM6szrB5Zr8
	wbbKB75rFJQYEXgYiJlMoLMfPp7uNBNYdAQjdvrz5fcn5XP20q9OQRzP7ofw0sr+
	5MSQZ51rlkWVMPQAT6G8w9eHX2mdOnqhW8GKJ3z0G9DMUaslUah8bmQvjfkqMRQY
	+UyHaQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db2b6d1803so668315137.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354912; x=1797959712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=YHjDXQUd1shA/pmJk5y/CSEE4mXYc4XVNs6ZH6cQz32L+CbnRtMnH587bjy3vLICPh
         2Dwz0VLVabAWF19lXs6cMiPukzKjE81Cs4RtOoZi4j96Mo9Ly7K+LG71hNyWKBEW7c/8
         5wSFW9AS0fffJ9zic3OWYZcXrEHgCZ9B8xpjSTcbMhQz1wh+ueM+eMch7hLdaosWeBxV
         V8JEvbq3QzdLWXnFUzCcVcLPD0Sp/4L0A1ScrxEul0kmU7oyf6sjyUdq3sGJgzLYLDuN
         xt+OvTVreFXIO9xnVClwE7idiemAzgPduIZ8f93lYlQLJlbY+0rWVE7lFZlNFmfCsEaH
         OCdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354912; x=1797959712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=Lv6nAVBRniaKKOsS0EGpmWD+vnzg1d0db12ynhoSoqr7cw5AKul6uFRTmhmglMfnCw
         V65DHgDLXCJFEIrHltyBGwgZaGzok/5mBSsr5L42iLNSiUsGeZZRk7PlK8ztM1kDeX0D
         PnQsgCpq3nAfaEbbEwmGQ8N4fA6XF9WXBr/tupcmFABhWZ8Mh3xrSO7v5PS6t/gdgvsQ
         oWS1lUFoQz8YWwrKyqWkIwyPaFmiKrNf3txCPbuRHl2PvGVv9cIVpU/wK6BCE2VsE58m
         J3xnM8tpOXxukpqfHImG9QWHdprZZ0KIpc81zxfLZoHiFhKX1Q6p4nW6zm9Nps1ft5sk
         tCfw==
X-Forwarded-Encrypted: i=1; AL+hErG1BhQn73I6QvMc0lnsYLnw3MiyQRFBOfVReDb/h7Y1jRkOfscj7XNFm2ADbXdQlV4tuogxpYPIXxph@vger.kernel.org
X-Gm-Message-State: AB4q+uHRv5JQGKexCmB8t9EmusyYFOgU1eBAZMwVwPShn0WMJRXLDct8
	U60RiDCRIKXHZoZoNkRL4tZyWDGz+JSpvgFpZh/h1QvEFjkbMVEvRPdBA6R7zOiz4l9A1dlZBOw
	OPiPcLLV6IdoOL/BCiTZ7f+RqX6zt+yhEWexrOlwvWvIYTyma5j90RCjVpdktEIQb
X-Gm-Gg: AZFdTZeQjpbTdauha6C6B/+9x/WMxU1cVlyb7l4dvUwcErPSpPSeB+KWXx+S5vIb2/E
	XPMJGYWkHiNntqs1b935vIhAa01zZQSKAUeHI71LW4T+vCyhogXiyVxX2LoJRy6sMlGEzyFsACc
	1Dow7Ta3ZV0odKxNO1mqeefTrKMtVh53mDVft46nn+4qekY2ALukF9OuTUcWRJaEcJa7FPtTG8T
	S/58FsyYSp8v4OiCJ54kEMK7wGTGoKn6xEoTpXizsiAXWFg4TdfUvPj9vbA8QX1VpBEq5T/4PX2
	DgVVvvY9jd6+VTK9lwu+hfWGE1Tb1ZUQZUhv9akwXXlxyaaoJPq/8gBdTHQXkSz2BZmpLGjRxJa
	gsCS/QQkeSRxquxlBSZxFuIh4cfkfj0ynJqiH2YCyDiQu/zCmfb01ur5Hsa++RWzwfWavsEMWm9
	kaV4U57Kb3QfSS5NtYwIZ8X2txvLki+xQmXTme8ItHYJmYOubYOH3+4ijRHgB8Y0F0W/R0UjYK
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr89048137.8.1797354912096;
        Tue, 15 Dec 2026 09:15:12 -0800 (PST)
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr88983137.8.1797354911559;
        Tue, 15 Dec 2026 09:15:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:48 +0200
Subject: [PATCH v2 10/14] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261215-msm8974-usb3-v2-10-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHaonWE+E/XdX45I83QNaCV3Foo4gqDzm1d
 PRgxAfZaKqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1aTKCACLMyZO4gRAPTIkznKj5tUkrmwXTprcyFUS0s7bzWYkvbSKu+hRci9kOEo+ZSAhEs/7Ga1
 WYxnyT2yjGAeSGZI9IM53iCvWL8M9EvtTwMEiG82hPtw6tAWisGBVJ/XFH8zwqN2Yg+ZL/ggoG8
 FrJkVQQcrYl+YeTBqAEUH2CPrGR/yRSh9MdBTklwj6EeJvpvafDUyK8fgz1oCYWxhPUgXmyIO7J
 vyV3wazv6tnwt5jA2OAgksAqFXcRISFsVx4MzsguHW4dJNNNejppX5jS7JBJ3E2cJ06RwfuFXJZ
 pfyC6GtXal7jXz9Q2OG9+Bw0eZUfMN0BOamUeJGIe1smpzSU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2175a1 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: POXp2TV9-wRR1oIhj313jJUzOSi0tS6y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXwewz5DtPl0QF
 6LBk5j1Qv7YxznLbsHKq8fzWiYnLtFTzi4OUvc5AQMQjgOhmV2eOb2iLCqEkMVgMpPn7Le0ikfG
 /oBEzCCEUoU1/cAMW+G/m7T8zbmEXsfbHOU+YNFaeGsQCSHApV46tJ7PXgQNFP7+RvJAJusUTcW
 s9E+OG41wvlMHqPyG3S2sggJUkLWzrdsCisPJ4jmtTe+UJd3EcJWVCw7H0M7aylX8IFYbR0uZIY
 H3GTVs965MblHb91gDwJRJGzY4+j/H/f73FuvXrlQixZ94c37fi00gyHQmWHe8NzpBruBjTDj3o
 qpOvadllCw7oEosVhP3AG6o50NMkHfL3eG6YlYAPLOB7Epy1WiBdNuIANYUd90wGL4tAXs5bPYs
 v+swjDr3lDxl05rR7LiITW4C2iJtHfPLDrcbsGKJ+mudle4zP3yS5wdY448ac/c9oQsOjEjwHE6
 jxyN9e/h8RaS8ax4A8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXy3VrdnF+++WR
 dD/cWf9NFn81FtJ38G6d/W9h491ivdSOsP6L+xx5/scKDFJVoih90bfSm0f8UDaiufHKr1VOoh4
 rpLPbkVA8COihuFfHl3nIQ5OPH4U2uM=
X-Proofpoint-ORIG-GUID: POXp2TV9-wRR1oIhj313jJUzOSi0tS6y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

