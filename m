Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720605;
	b=UiZvYByWLviLB/luYBfy7H21p+N6Lne0sYOxkpKwQzSsB7XRYmgKenAgNU4/61Lw+Ip2
	 SMcHyJYPh+hBcRsUTAPEOaqJ/0rp/c27C94ye+M++Z8JN3N/xZKqasEDVCrtNGKL0VNDW
	 oJZsKWxbyAnZbhfOED6IdpfqDdRZPIrFkLY4w5CN+WmolyR/T+MIC1dOIj6xmUqdlQMBz
	 IH/n2661Vz83s8L1HABV5X55kBu4eAAGal6TQvos+BlR5bKawBUbp3r/Ubl6KQZNtgSTw
	 bCX3nAggstZVYcRrAHjmD5gui35ISRBJju5I6/Gl2YRPWWcgcz64/rEEGxHengmpsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
	b=m3IwMF4TgWPe+Q7JRo01ih0ZiMuD7MdESOHza+pUti64v1bpnCUgcFVutTXcPXvMAqfZ
	 jdBQbFI6gqVKuH3V+17gqQzICBSGS/fzYfO92oDE6nj8XDgDOMsY++qgCjFqjg4Y6RXtL
	 avKb0J0manuTAfar3rXMbsLV6/JgIXMGrBH0cbTwdLlTUIGUrHGuQk+u+VeWaIUMTfPqZ
	 ZdfVmKG6nEqPlT953rdaGIN8Zb3D8TRXPJvm0GADBJ8qa/OnJcHoSd+Raan3Lk1NYNwNY
	 kOO7P4kH/2YeGMfxLxqT27X8JLj7Z+VWCsgPc+v2TB0K7s0MezwqYrbHwPTSu0/9zeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ADE606A680
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ADE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0do2100394
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=; b=Puw8JWdZtG3FxTG4
	1Ls2xTgFmKR0YGP4YUbi+2zXguqrfZjW/1DDxRwQZLPSr7TzCPvM0BUdhTvE0QPC
	60Z04xXZdIwfIKFjbGlWmYgPDLtyuPasF8Rm6EfrAPMtQ5wsUaMdsYrV+kctzMbE
	GaLsSmN416SMOEB32Z0OJ5DRSjo4XyRHf0cojoBB/UIpOuq12rKB+XEHUsx752Wd
	yzR38XEI7WwXwDAAlKGiu8Z7kOJIA82/mABNa8TNMJktltgNLXyGtKhHlb9FomuY
	jsR8HgbkxvpRiRSTS6slh1+G06e4lrufYLTjJxHNQrHmCJ+/6ejwkmux/ZaTM1zR
	a78myg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4g4k3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:03:23 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4518776b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720603; x=1797325403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=kRnX6BOga5q0nYnxZGc16SRQ+u5viLOtQVOdwGFQ29JCu2zTaM1UJ+AowvFvynov8C
         0gGAjSvJuulXwTxGRC7GpjzGJahdh4UokaztK3+L5OlpEpfVi8P71ko9kSadOkC0rWXO
         P9L7KwPS+RFy4yMLntiwkfoLbCFLe8xEBlvARahK6F8LpRHp9BSDiKc8cpW3laIlhu8O
         r8vFWWqcDorBgACXYIss/qzL5eKE5K+oZO8lSmup4ZLXr5iNiJtUZhiirYrKXuwPWdPG
         wj70laaKmF6/FsGhS9oLtIYGthuOQ2IXuj4Pk0I+eWwUujKNDieVURpm4PHOmWiYbqMy
         A+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720603; x=1797325403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=LTOR3BqhC0VwmoUuIdfDENAJd4DbZRGBSuu/g7LDMLpZn+WA29LU+f5bWQr/xGb5yr
         ihY/WHkJGvg3SFZ9i93xKY9oUs0oWfk/wiXMcDgiqNTRSfUw4I/1/o773ZW0tDGSclvJ
         M9mt1JTh85bRK6cCuxTltQ6S/9QfDIM4UmPnFLE4ZYq491KMVIHERGjVBUIT8qvvAozX
         gLrU1oBRJfUQDYatL0qyAd0LlDToPJ0grBR5li2S2sMsurolBAgoI6AphVW4PH/u9hOG
         JB1A5/Xt2R4usz32XCQcO363i5MVOjVBdordAG1WBf4lSwaPLx01TBG8gFiMGWSQqeqx
         VPtw==
X-Forwarded-Encrypted: i=1; AL+hErFvM3SfuRROCyZNHvAx7bOZvTm/u0Id1pSvun1eer8qk08yR/5rui1+sxDhyP116c5Gdsmo2ooZhY0P@vger.kernel.org
X-Gm-Message-State: APuU4Z+XH9R7O27St52wBOYgW6b5HDOcZ2Bw/2k+HrJMPoSugfZi2/kh
	WOHOHkA+hFcXn7hMctSlw0Z5ZVM0/uXL/48OY6tbBgzIsXTlLrkrUJQeNTcMn11kh6VZEU5szxB
	rt91EH5cht1rEngOsMwd4UJgiyFtBNzjSmcJsQ9hx2uVS2Iq8v9h7fT3PJbwQMGOV
X-Gm-Gg: AZFdTZfXb9R7iKcRavCwPLF7otNzgoQMJZ54x8vlYHYPgAk8Lpn4d/6HGEFbqyrLhhT
	t0tlr/rkKA4JsREbqVjVx77IHMWtZ8Td9Xa8aoBRgr/Eh+lEyfLmWgT4IKvidlPxAlH+6uKwh2m
	TWiTmO6BXMPmBnJyOPZvHRfYTzSKAtAtP1Pgq2hlDdK1oo6WRe1ZZHgMzqphZw9PvkVPrs33uv4
	EkrOKiHTKyQukSEJY5QUL5ziWvfKQkIHV4d68VwmHpxV/1dqHXWvRRoPng6jwqgsaTWmRJ/s/G1
	N/YtqUquefKQAAZBXJZwv7hQL7wH2kK+NIALEkoL3woXyZqzGLPuP/R57vLxCbrOxPhOht+dBkz
	1UDttlOeja70StTQ669PtTWfh14KvCCiLPDVn1CwRnJw1OmkR3vWAj1h6KWqn6KE/EH83OHCYD0
	oTHxil
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901952b3a.40.1796720602969;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901917b3a.40.1796720602494;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:01 +0530
Subject: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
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
Message-Id: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=1495;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=qg9xhNp2b3VvCij50tXb1pHSZNJewac3KbIaE8+Y5DQ=;
 b=aG1SeesrC1h3nPIJYrWWt4cTA93ItCuT1N/nmeZH7cKph2Yr7To9RqVmKL1H/blJa2IBsqPdh
 ln7a/kgbcwUCL71k3Pk9yyr0JufRpVxjmPg4vclr87PbrZg2W5eRNAP
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6USkxQg3LSgL
 Lk+DYb5sMUbOqeNHoO01gxRd1uhSQ1Svy+zjb0UU3equq2C6YQInQHon5/QJl8iCZShOGDEBx6P
 UHPBU5/qqRP+3UbycNq/mJdaKnQJKio=
X-Proofpoint-ORIG-GUID: dn0erJvGpZeLt5RCqv5PdTBZOJJJWoA9
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17c7db cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=2qnOfyfvaCOp9XAszgMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: dn0erJvGpZeLt5RCqv5PdTBZOJJJWoA9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX70vTKhiOSkgI
 uRjF8ZVxZv8IQ+1x9Km4BJThdUH+PbozWSyl+9g5uoN2IU+tAZjSYuB1QtIWGBLl0oIjo3Wg+jJ
 CoYuBmOnom7smYN1L2EXYLw907HHLWnkVxoBOXWZZibobXa48/HkyqzfFN4ROKObDfdrlRtye7H
 wfv2DSUCbkAVJMHjLbLZvreb8oDM7OTakaWkh1XXyzW7hzPA98i++0xx4gKLnkLi27DvnW+5sRz
 Vyx45UfPqu3kzNbyP3XVfRa2bWSr+vI9g77VJhR/0KuLPNZzF629G9U1pG+vQxgBzhP/IW7ftSD
 Rh9vA/tBSEaNhhwyALP+79Iwcj9PxpZUukr7iUwbm07DksiQxKp+BxAxvEXs8flDEuT5fk0vd8y
 pdm93HBPA1nV3MwV2OP5EXARTQkxLQRRwR8KqKZfB6NZF93tqinj/rgGUQu6Nj6I5CaigtZo5u0
 84DSg/boat19cw/jpHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Add pinctrl definitions for camera master clock pins on Glymur.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index d6284ac778460aaac837c89db22f366b93a4aa9d..2e97478a994812bb74fd62a8b6c353f2906fc4b2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7367,6 +7367,41 @@ rx-pins {
 				};
 			};
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_asc_mclk4";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio101";

-- 
2.34.1

