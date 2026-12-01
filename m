Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145842;
	b=OIT4HOEXgG2NSc2bTdHbps5q/fG9Jo9KDlnakw/zdgvvt1ZI3uiqLO/Vein5RBf0o4Yw
	 nr992h+sGDWwGHhn18dVhrokzFnM+p6KK5LlLcb9RrrOT0xASkKgRj/0a/mwRrpRue0Za
	 WiKvQBsCXJpfwGVL+5zuD9LXQztBAlw8lpWy+s3v30THgu50fib4USFcBsoXRfYqHecVS
	 NyMJWWa8Lm3aAwcUS8ybaKhVhwWHUjAsaxuGAOGJtAvJgNuxPPzj0/1adLwb6L6FCm6QX
	 pFeHCHAQZjTc6lSAXSm9yJbHEf5pXSDqI7n5oRnnOF7XXEH/LTAx5kPnrYIulGqKX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
	b=H2cVvYKkTBpJZptaTQ80kZSthLDJ9r46nhgWKibRKI6Eru74q3TdQ33/FQXhrB8gmE8J
	 GW5vG80AVAEXJ4BMk4I1RHGl8WaKiTL3aYF4MG8d0PZQWhcjBf9Qk+Z6pMI0Te3BzEX/P
	 B9J6C+OZbLXuKIwQsC2YRcH+QcklbEnaTEuMURRy6E56CNk8+A0SH+KgVs0Ogmmj90/3V
	 zdW1GdzFWTrTtkgOjEbS99wdXIJwIG3i/ra7vRnikumYTsr1MPYLlaJC59/1GlL++fTXP
	 9+oBn/rRiAr6L0Q9KSwqyV5Y2oWkGcnFlgbY0xTIJZhVuADNdJWLwcpTxdTS+mbm6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA3D606A687
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA3D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7A422749755
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:24:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=; b=RXH2c8o7/09o1MCL
	Z6EiHH3DMq7v+P9yOHa3fMWszXGZx6+frC2TMbTzYZAM61zW/8THrPfdaY2zEM4f
	+Wpr+5dEn2BqM18YHFIrycL3uErft/P9sS/ZVZOUildfPhxKcUj/ZugMvm2qz+aJ
	P6thgXYZTEUNs8/JoDD9Axk+eBc9azYKY2vQISGqrwGzBhj7slIrujZAjstuOdEE
	8cJ2qpHNIrnuWI4Car83Mfg/XUL/V9xLHueQ2RbHGZerXBk8v4XaEsdvkur/gBdJ
	KZYZf0F5xgl8KtnhX4i+50OlqCV/aOmZ0i20Qbqc/1rUMRVcCxinjGSVsU1REYnc
	P+RJgA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke340xb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:24:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so9604551eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145840; x=1796750640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=c6to7sEdZHK5G9essWnljgTsqfB4HVK96X9FMhOyriwriUoMi9CbyF2BAu4DysVPYn
         EPaNqGRGimLyl0SNa9tNrwWNtb635CKvFospvuaZz/NjeSHbchyri+H4+vwV5xWGCNzA
         8x3l9TolYJFHaD5aOul4hSqILNRMFWdfpeOnNGuK4VgsreAjpWqSGPJqhVvygzG8WuB6
         5m8JRcnj3qg7G0vSDNM9YiWQqQbZSNNceGRwLgG174kjLYW0cKbTFNx+yQ2awxr8yElK
         dx81LqJVfk7wTNRBf1h2WwCnJBS1pb+Lny/AR1/IpzS0rYFpEoqT9fAnytqWxNrOsWY4
         XqxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145840; x=1796750640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=eCR3ky/GJH9asvCcFX+Z9vQLjfRE8hHMgymsuv3sxQ5lpIc32n5bQ6kAtndG8VGpoy
         +lHNqvVwdUtczQa4C6H9UB7zL9WXgCLVekK3ypvDIvKW6T47ZFyXzatN/9MS2C6VQRiW
         cRun5wxgxvdGpraqQ92ghJabINJmAnslMXivEQbwqya8zXQ9I9+S384jCoCT052n+/D7
         wL7ufw/Ipe6CI+R5LO++A1rfmIeJyo9BILJBT9VusKEjTVHr4Xeu4ujVuE6e/biUTeCT
         h0LF8Bm6d/rBKKPyoEuZPseKvbDdDhI6RruQm66QNO98agM6+m1hkeavo2+t+wsEEaIA
         z/wA==
X-Forwarded-Encrypted: i=1; AL+hErG1BQjmUKvSTzPAfVhgy/u24CzJlVBCvWr50aPTnlilTr7aW6XFEtbUxE0KWcbILPjWsG7kEcV2QNs3@vger.kernel.org
X-Gm-Message-State: APuU4Z8DP2bikiKfntJWkg7gOdwslJwWD7IzhsoqvZ1fOJnMRqBmf2ce
	YFmxguASvNdc6V/XzuKUKXKw0Mf6AJYREBM8+xDTa8gAkuX1pTy0bd87D2rb28ga81akQuDNh4n
	fjR8b+i2+ALghSi9q178U6WC6nH5rnHmcDq9Sk5eDrJtJTnG49neeV58XDfAKPZDNHWdKcEki
X-Gm-Gg: AZFdTZfX6C5OWhnN2/aGmoRLDq/9GUJ3htCC//vnenzBtOhzgDV9oflkcD9yz870cSx
	jSddO+nMXLSRmcX5bpzLq6oBy7wxbgpy9XQ7WxDmxBN27W1FTuCSrNu7APKpenz9yyQLk0pehB8
	ja7JWhrhQmI9kw/FqYgwv4ofKKzilAberJnXVlEojHTUIrDdvIgl7oUKj2s5YeoSpN1vIhr2j/M
	7Tp7Z0M+RlOwg+dVPEm4W/12l4I+rdL7uyNcizEp0u5o6Q1SCOEGxxen/LPd352YvEMT1Q0opaf
	sUwb3JLV1JGuMSClgRnJhc8U4cxzyBoBioEJyCTT9koZjt+mWx6ssjwE9nj4KJaq685iqri6chL
	s5lXnmaDANV+2WlXJD1PixUpM1Rvvetps+6U/GunUCs+wDtHxPYbOxpTlhMhjLhjuVLMcdWs0gA
	==
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253439eec.29.1796145840047;
        Tue, 01 Dec 2026 09:24:00 -0800 (PST)
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253419eec.29.1796145839552;
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:24 +0530
Subject: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: 0Q2NX7350noukqVPOjLkuC226QNEXjme
X-Proofpoint-GUID: 0Q2NX7350noukqVPOjLkuC226QNEXjme
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX1zY8/Hy1L313
 sVkdmYtI/03RYZODQoVkMrXw/4mLQrX7DCXk8qs7cb91aW4CvpqKsPu6QGLIF0NHFIVEeQtx0Fr
 7R+QSFbF89oCWsrNxTmoXqH8LRCdLJQzWOvSUoRK3J0OKiqE+Z7aeZJmdVOaqRCNfER0dsQ3BEb
 UvIIitAEdIXZdIwhrPjgqvk7X+xoQ0DX/S99u53Q7I6h8dFPBwsd5evDsOOfoWFdrOetl8gvKYC
 vFDVwblezRnTd+kXUhW2BJVCnJrjHFsqk2VKJLTTpIfwR4Dm8hbPndX3696mpKHt26tpJU8GB8r
 oBSa3/grTlBWDsD9FJRNB24YaaUU4q6fVz2mVIF+K884bexDCMS4lfxIxbA9PHRoKLr89xwaCQh
 UFPcMKAIfz1d7Rb7JfADVoOR3qVWuZ6A46P0Q2v6GgtfT52H/Dd/b9em+vn743QJUa9Y6xlWClD
 +44YfNH1XcCV0BMAqpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX9nS6/EKyRin3
 7Piy1kePmY8mYs/gDvaBT/xKckQD+40LRfVQOB8+IiUKMQwVn0FCuIC5OLZAe0RYIJtlneDl9uO
 4QMv0+0Ro1mfSSqUFyUTxvQiPmVJMR8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f02b1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=_c2Bm0XkFOVG2cxwqIAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-hawi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 6856ace6db1b2253da1bd168a0919e72bb131c5b..91a17a1cc198e340a741216fe43528b34aea79c0 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -598,6 +598,7 @@ enum hawi_functions {
 	msm_mux_egpio,
 	msm_mux_gcc_gp,
 	msm_mux_gnss_adc,
+	msm_mux_gp_mn,
 	msm_mux_host_rst,
 	msm_mux_i2chub0_se0,
 	msm_mux_i2chub0_se1,
@@ -836,6 +837,10 @@ static const char *const gnss_adc_groups[] = {
 	"gpio40", "gpio41", "gpio42", "gpio77",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char *const host_rst_groups[] = {
 	"gpio106",
 };
@@ -1214,6 +1219,7 @@ static const struct pinfunction hawi_functions[] = {
 	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(host_rst),
 	MSM_PIN_FUNCTION(i2chub0_se0),
 	MSM_PIN_FUNCTION(i2chub0_se1),
@@ -1361,7 +1367,7 @@ static const struct msm_pingroup hawi_groups[] = {
 	[50] = PINGROUP(50, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[51] = PINGROUP(51, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[52] = PINGROUP(52, qup1_se5, ddr_pxi, _, _, _, _, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, _, ddr_pxi, _, _, _, _, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, gp_mn, ddr_pxi, _, _, _, _, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, uim1, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

