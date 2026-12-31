Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711887;
	b=PhptgUm1poxpiVvzPbloya4d7QVPiu/J+eiibBQnV24jx0yeRHqyp5bJj1uuuzXlvcVS
	 g6ztkagdmsDze1YVjGjEbnvfpYcQTkHQbOnLPrDYIFTd+JhxgnsYhvjmIlG2z26wSQIzU
	 daITCsygrDjf/4VkiImBxLHyThhWET8Rx39Zo3gCYh+W8CYDprJD7HJFdwhffA35hPTjI
	 CdJlXl/UImSLEWyc5/3D0UbJiOMn8lIFtlFHsrnVRG5mjnggKa580KIUMhzJUzHFozjMZ
	 HAKEZj2sMDaLE8YeXqvxhzaqup8+XA0vDzb3Nu4dP11ChtYa8I91/+T2f/4AMEfoHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
	b=mgsuIqLVRrJsBjF1f7929qL8lCdqcpRvq2ckCHj/uC74U/rcpERsiBLgyvaQd+Rv01SO
	 4tzHSGXlPTeXJIqJhhtVqoJVJIwauOHoeu2pW03AIc+dE8loEne8M9f4Od9JOF2pKAVIZ
	 PF0vfLdEbOgvUJLyO78OhhKc0GBvN9NI2rGf673uErJyxa+5/NPOpMcDHhUcnrxii6LTM
	 emEvvSTJNVSzCcYCS94mB0JJyC9lNfR+fyvxXZYAn8i5i/b9x0wqu1j5DeaPop624LYH5
	 5vNCqJgAnvqbnSNUqz3NQUE0af6zqzlQVkoYbK6ohfsGlFDtQy/B6p1wu6Lj9hAWZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsPzY3nW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EFC606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EFC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsPzY3nW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VpoJ1358305
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=; b=cVikTWLObvQpeCtv
	Y/KCjN74qXcjKRXfzhx33NsD9Vi3J2BXlGBN1g3zbj3PH3WOlVI/Ds1LjQqBZMss
	nz6FcVIpNtzA/+h1dZqW1G6r34psmV3OJO3C0gRP2Qd0ngVQ2IHoZxwkBNoDekjE
	+sIoNlnlb+XtE4d6V3WVfOIJAk2NOszkaNX9CkStsKijqGiyzw783IGNBdCfOGuW
	tvyBxm8E40mSS72GgFfdqHh/ZC44zChtFwLTEtV29FuuLKShlQAYpjDS6y7sH0IA
	d99jZZ697KmtM+nH+g4XwFiQQnr4nuetw3xoU6XR0+CmnWGwwem/llVlpiGhWn8n
	g7G3rA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kknd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:25 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4852343a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711884; x=1799316684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=jsPzY3nW0c2GPaNpm9FZ2EhlTNojJgzZRCoVhcBNhX/xU2Q7VXHIW0OzaeeKljF9px
         857tmVz+hhYpHNWS/vqQzXq5YPQXL6LUM5tAAvnqx1IqRPLUde0O5V3WWCjSkk+HP00L
         TFvGY4LlHrAyVIiv0KvpB15SBar1Qjd0FvTapornKU5JouaCRgMli3m6zkLAtlm5kyKd
         1ibKpWISshJzHOHio8eolHotGPG5pkOO2iP7ucXrI4HtsJVKhwIzZPCP9xo7yDrqiAMD
         UEJedyjb9zz/1fc0ysIEbIbgtCvRaQNmmew/5H2soVjKiDwkex0yo2dsYAaFnU6yUbii
         Y5pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711884; x=1799316684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=17IKAkaQJoiHR9nJ0cVhqxCqCQq30wind2+lViKQ9wmLpf1EGxFzl+YjzgYlkIBD3m
         LFmD1jU9mivFy+x5SMFH6WGu7/xCoP1aICAp/sXJEk7Qp8I4ZViDCLRcVtx5YaOUo5rd
         bSVTRzRw8WyLlNgaMGtRpCxCo1w5aNiZ/rjP88yhOEs33m1/5YFhaQFf3But0TI36pjT
         Ti3bpHoLqp7Ju6aMxY8DaGgPc1lnxcXSBBMutUBLswI4kWsuwJFNPHt23fZJR+ldmJvw
         83H3vfJrrJFAi/5Y+1M0ciYCOqQBnOjf7h3Pv5m/LUHmoTyt4bgyvd2mf4rJiGI6DlWt
         gPrQ==
X-Forwarded-Encrypted: i=1; AL+hErFJPdORoHnwA7gTJ3l1K6Vl0piX+yYP5QPB+jXzOrpLAEn/8xBw1ddzrbaqdTTYFCCHcfdT4DXqgJOO@vger.kernel.org
X-Gm-Message-State: AB4q+uELj/V8GBal36E/boXFvj3mQ1iEkSUiUK5TMDKF2O4kgANUth2Y
	9wZJ3mMC+iJNCMKZ76oZ4ZM75xCmmgmh6PCxOhDnYoIkmhdwhSpJUxfA+0RtBfTbN+Gsu1aol9b
	/uSZ4IrAtG/ncLD3yAvaQP1EzG+gRyZH80l7XL9AX25m2YdMfcEs5YShhBaoe8g58
X-Gm-Gg: AZFdTZen3pYV5Xs6YVaSqaG6dhCGFQGUmUm+mXJt/BIey+M6QnCsVmEqAkmXI/qeWxr
	6sLlXLxiovOCVEFYVqWVqBVAUa8v4TM+IFTZBcNKGNGMRKDHK7f9F4wtqUC5By4Du1BKiYjX5vQ
	8Ju5XXX23BhCKi3bDpYk9I86eAXHusqTy3VTfnQoEaNLJvdVvJidcOPVT/37nBPE5Vb5Q3TA6xJ
	g4e+NlcvWZCJ795mx9QpJ4z4uImr/f+LV1h3Yn+f/mrmNzU0Q3o7KsYwS0NfHDe1sDzvYhIocb2
	cfP7f+vOhuAM4BtJ4RSDkD+1JoffgAGhnf6YEdv0ysGOFS6gMaachhw639Y1O1ZXxMzonfjipaz
	z0PwTlGC3w7oBYm4G52BtYR+KSkW6wwmFgiW84lgyWK7waLSLKjkylg4eJdzeo/BVIJ3TLcRL4M
	4SWHPAsSDgHgKqQEXY1C0TnMZnWGCx53rCZjDgnMjiNe6mFYPXzBiCee8MwIe2rIiASH6P31V3b
	5j8/H0=
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449569637.68.1798711884475;
        Thu, 31 Dec 2026 02:11:24 -0800 (PST)
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449548637.68.1798711883984;
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:14 +0530
Subject: [PATCH 2/2] pinctrl: qcom: seca: Add gp_mn mux function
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
Message-Id: <20261231-seca_gp_mn-v1-2-f180b71d9bf8@oss.qualcomm.com>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
In-Reply-To: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1959;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=pXl7Yl5Ig11J/Kvdf3Ya9MW4aLsfYgATjRqQsy6Bh8w=;
 b=GwKs2S8ZRDKuyNC7F1NZPO9ZgHmKw9vEGW7JtWfAyFzgR2xqRAiEApjyN3cmYzw0F+nbrleuZ
 R8zOP7qgw6nB/flYeC3eHPOmzUlgoJfbvOZtcCSBSMa+TgpHMyrzEvD
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: xXbjT0qvLXrejgf_zhT3goLP0H0E4Lv6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfXyeJgANQkcvMU
 frWC+88sydDqfO6cx2D9kWmiNPjIhD0oD3b8gsN91yPGgU3kCEfItq7WN/6TQO3IjIucYKnBlJ+
 VBazSwEOwiwouexJu6Sv0xhHO85i6eQ=
X-Proofpoint-ORIG-GUID: xXbjT0qvLXrejgf_zhT3goLP0H0E4Lv6
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b362a4d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=lqpqssICSlazahQHq3gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX+9qDNGEv9Bqn
 mN6BQhyhMsjKkKmrcodi+SC1FHE5gWgAXPsxzHD4Jj8iHh5Li2RnrUufm2lstnLFDvredwAYz+U
 0OitB7r7PkvhO3mBG+n47HgHa+xigTUSY4GDsZTgO86O3lCBQ/K5/YutGc+uOHPQdSppWBornnA
 B5vN4orOlzah98Q8kUBL8fhEusMDPm4Q4vRaFr8P1miej9LfctczYRKyFUeUpwhR55MbIuk1EpU
 QdoBSccodAiVQ5qJuqUF0+MaDhE1oIXdLaeoZIutNLAT0Fq5XQo1gPV/iLFJKwdC8THoIcxCvGw
 01Eqnb/DdIzz2lLmdGlQ0HBWwhcTeoeKTZqyCWbkVrRht/PLygO7n9mOnXTO4eURJ/BAMfrhKUq
 wnw4pd+ncNglDF3M7Tl7kubQpc94N6eBA9vFkWuCUVyyOimQZA3hVqA0ekOB36CxBlhkTRQ5zNi
 ht1qGTwPlKHXC4yEAOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function on gpio35 of Seca. This exposes the
GP M/N divider clock output on the dedicated GPIO pin.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-seca.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-seca.c b/drivers/pinctrl/qcom/pinctrl-seca.c
index 4520cb1d9f28..22e54bd9be63 100644
--- a/drivers/pinctrl/qcom/pinctrl-seca.c
+++ b/drivers/pinctrl/qcom/pinctrl-seca.c
@@ -535,6 +535,7 @@ enum seca_functions {
 	msm_mux_gcc_gp6_clk,
 	msm_mux_gcc_gp7_clk,
 	msm_mux_gcc_gp8_clk,
+	msm_mux_gp_mn,
 	msm_mux_jitter_bist,
 	msm_mux_lbist_pass,
 	msm_mux_mbist_pass,
@@ -989,6 +990,10 @@ static const char *const gcc_gp8_clk_groups[] = {
 	"gpio14",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio35",
+};
+
 static const char *const jitter_bist_groups[] = {
 	"gpio123",
 	"gpio138",
@@ -1370,6 +1375,7 @@ static const struct pinfunction seca_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp6_clk),
 	MSM_PIN_FUNCTION(gcc_gp7_clk),
 	MSM_PIN_FUNCTION(gcc_gp8_clk),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(jitter_bist),
 	MSM_PIN_FUNCTION(lbist_pass),
 	MSM_PIN_FUNCTION(mbist_pass),
@@ -1477,7 +1483,7 @@ static const struct msm_pingroup seca_groups[] = {
 	[32] = PINGROUP(32, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[33] = PINGROUP(33, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[34] = PINGROUP(34, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
-	[35] = PINGROUP(35, dp_rx0_mute, _, _, _, _, _, _, _, _, _, _),
+	[35] = PINGROUP(35, dp_rx0_mute, gp_mn, _, _, _, _, _, _, _, _, _),
 	[36] = PINGROUP(36, ddr_bist_start, tsense_clm, _, _, _, _, _, _, _, _, _),
 	[37] = PINGROUP(37, emac1_ptp, ddr_bist_complete, tsense_clm, _, _, _, _, _, _, _, _),
 	[38] = PINGROUP(38, emac1_ptp, ddr_bist_stop, tsense_clm, _, _, _, _, _, _, _, _),

-- 
2.34.1

