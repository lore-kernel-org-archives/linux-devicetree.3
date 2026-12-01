Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145831;
	b=kn7aRNlzpbuxS6k74whNzbJJD1LVzZpTD+fF7o20BNBm2kqepPAXZTtZ5Bjj1sAOPyEJ
	 25t89GKf7xEHUvwfStRYSwubJdrseC6gbtTYxaWN31uUJmug19VS2gJryQyhq4wcKGRZa
	 D/Gf36Xlg1Q4QPspVrkpmFyEtodp+6tfSsWhYHwMmGi6BgninCRTlJ5yrJpL5Xze5y6uZ
	 18PCocCEcORLNHKaazxAuLBU3HiYeH9WAPRVhTqli8CZ7/qebVgtc/1ZsKf3eyLQ4H+jX
	 xSd5w6htd+Qzu2qSYPxJiRvwY+CFO6P2eU1FnJAKtoSDE9G3P2uS6a0iI0jMT0sLL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
	b=E9ssu9F6G2uH+HQoxT20eobio/W5Et5XHimi4j5gYOY9Skk95t3BuIadoc+/0GXMM/Ft
	 MqsBFVBPvdS0pSknNOkx06fs8mBTgwqsnQGUytVW07QSUmVGW6I1j3bnDa0Hpa1eRnbYe
	 nzBhr3nvqteavf6u3CRRrQS2x+QmdvqUSq/MpFuf6o/u+fWflg3PIe297gwsg1x/+zZnq
	 PimiwAJT4OpUOYLuYbUK+fhkWK8OI1sotTtjf4oNLMvzNog6MtbR7q+DmPt2QZ16TFrk1
	 L7WWzKwsUcHt9U7PNRNLBKPRZfOrVzpoNpAY6UrZODCNCXCXjsBDzTefEOFcT754V5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtFEOL80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qhn1Z0VF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD64606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD64606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtFEOL80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qhn1Z0VF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Mho3650092
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:23:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=; b=YtFEOL80myc1yswJ
	rjdUP701h6cjJlyoYSp18goJu6uKXeo8A3ZJJpgamP3/r4lmU3SZlklrMHB3Pa4g
	lf23axtAXfjczwglYjsZOJX5fBgpn/bXkWrZ7dbEKG572G4tmDW0l2Ei/aKtuRQI
	DIqyOf8c1IR5IAGIfwL4PVAzWxZAlBdRxVRqnJaTBdI0SezqJhBSrjAMBbYUpVCW
	A6NPfJ6lEsXnZwLkRKKHYELIuRMJmhOXeir+ivDH197d7v4edWt4DlY58O6Zqzr6
	rSUDzT17EvTNLeW0I+R1nJCiAri0etw78swbfs974EQ1eOtZ0BxKpexuJwneIqWz
	QaNTug==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1jd1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:23:49 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso14043540eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145828; x=1796750628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
        b=Qhn1Z0VFsMpCKuZqPxCzrOcMgPJELRUFkYGc1x33nEulQJBAKtHZsnK17O474Rtu5J
         hH+XnnQQb4QHUryEnpgfD0USQNaLA5Mge9yuwpSp3HpfqNbnXuWO26LU/Pyga6P5IQPy
         aK+1/g8O7awIGGUuPwKnL/GMAQH9oCTZwc/iOCaKOX7LHnEwjjXnWzv6piZtYm7MeEX7
         WADjwPlQ+G13L5JYTOfJMhDdzmxE9XFQPYe0/qnpkiw95OotoxUXWeO3SHRREob4mGIq
         0xu2q2FdZYxRFcMu25R5ut+VSSUJCRaeS73cTdX2P1jO2ttm2/BxpsPa/s88b6YyRAhQ
         5VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145828; x=1796750628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
        b=wxovXUK3orxoZwYogDNUEuthE0XTrRmGvar3//ktzWy0cSiUv0JdjiBCl5uva+m9Qv
         jqMjfSaeiw11axSuLM2eDrerQjbY1tZh/Ktz0XquLFVfBTnw8CBuRLprO63yd1AeLpbn
         Q+HHtPEEepbQ5stzR7I4gkXLYv/rG9hvgF6RDrPbkPdroEoErMm0hfWC9o0jSwZrpze7
         stHjBFiWJmh6AgyI4I2lJGFmGemr+1RhcBTDJUcDA4+mGV73tpRF2rBmYrm74f2DY6Vz
         GvTlnO8CkoWgXpFG1P7KkL5cZCyxHvHk5VQeCh9dkT+UhO8RRGLVNjgxnO4Qx5GcsJ5m
         nC8g==
X-Forwarded-Encrypted: i=1; AL+hErErtj6HD9QJwoADIX1wcC/6+pqPfBFNdyXFnNeXS1bpFMa5oCNvXOgQC4Tz647rg0DcEUi2EcZxCJWT@vger.kernel.org
X-Gm-Message-State: APuU4Z/wLmObzrMRCTB8S4Nt8nBuok77jo/sgGpXATeODc854iWLIqpA
	JlwKVuH0ShsT4kLnX96ZPZ9PQ/4sWstufUnM+PRRrQ6TwID/ce1T2RRaWdaGZSIyXH8TKnaCBoi
	jaEADFw6+pjwuh+gKXPxelJpipbrkru4n+iTVQ610iS5HHFA3XI4eI/m7EQMpfdTA
X-Gm-Gg: AZFdTZe9nlW8MiNxeqnPlhmJOriKHYhL0hL/30l3Fn4N2kkWVPwGMkNUAiw7qmHV3iF
	WagWwZS/wfST+HxiIypDxVGz8Q2zFpOX5bkwIcCWzHG3l589fEAk9Pu5v7iMXbckimNX8IYzNob
	tkXGLfreMdXp9U+gG5k46w5HaE/8QIemh60HFnSw6fMCY+mhDbUwC6rRM7znzycrd1jQT8GK8XN
	lC8L6QP7dkvlgYts6CGpZ7H1ihULiqRyRUAocsXFtdaHoq22Nw3lVSLpXXojaVvMWGDEYrYvmx8
	0hEzs7bnDwlkU/lGlyVh11fgRDdv9PHbb8qQLSoQEekOnGSYO5uKXR58fWn6TdNR/VPicz0NemW
	pSrFX+YwUZtcADXDPLeeYXOIIy0SJIeNkg92Ji3QrVKqq7bTL8A2MIu/RA2xrgw0PuMwSaz/MRw
	==
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39786261eec.23.1796145827903;
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39786248eec.23.1796145827402;
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:22 +0530
Subject: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: BStaLlZJTtDhtr_vIDU3O5qrzYTacRx2
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0f02a5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XL1tvqusURyBXG26BBYA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX6Um+ET96Lx5x
 ktrXrVxeFaDQQ4NEjAsBVqNcSDVjgR+Y6++hFgjVkJb6oaIhUhlh2S+0qBYa9a+WRrbyFcmM16D
 6isbdZDvom3Qr4Pe4GAiIUU6QUPrUR4=
X-Proofpoint-GUID: BStaLlZJTtDhtr_vIDU3O5qrzYTacRx2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX4qF2kfS+gYLi
 79MpYsTEZtT+Dj5ww+DtW1TKu/Ma5v5rgZrQRehd09aiVSU/9yguLyfkYhG7Y8o6UVpL1SPkrLS
 NvFDZQzqVIJrKOnc5YSk30fkkFcdVHMNoHj83gT2xr8osPyHdXHO48gtHMbEA0NsJ0yAZX09Pxn
 OdN6V23WusFGvUCpkngMd1CsR5yHQgQIs+4rBLFUw3C56ax/4U9sjUkuJ7ytIAH/T9B+92ovp7Z
 KFWkXw8DSagoS6gVVxYtTjzufeB+4T+EqA7BCW9ZWJWx0T8Iw1O36YG80G3YonE8PJ8sR7kpj0+
 zpNMHHM1gHnFMDMvyTbcNaqvK0oAVbmZm0gUTGe1HdCUQJ8milFCBxImywAKNfXFP0tDexiVRa4
 Yji6OezLfYl9XN8rHIZE1XzCLDVXgSVePuE9Nm8kAOEYrybBCxxfy3SuXIqRF8UlDSoGWDqHBhA
 JvpBwJRETDUFL54454A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-x1e80100.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-x1e80100.c b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
index bfe122fc7e7942a2893c8777afd33b1c81cb0843..c701cf92b4ceda96233f06fa47bf737fd914d202 100644
--- a/drivers/pinctrl/qcom/pinctrl-x1e80100.c
+++ b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
@@ -641,6 +641,7 @@ enum x1e80100_functions {
 	msm_mux_gcc_gp1,
 	msm_mux_gcc_gp2,
 	msm_mux_gcc_gp3,
+	msm_mux_gp_mn,
 	msm_mux_i2s0_data0,
 	msm_mux_i2s0_data1,
 	msm_mux_i2s0_sck,
@@ -983,6 +984,10 @@ static const char * const gcc_gp3_groups[] = {
 	"gpio74", "gpio82",
 };
 
+static const char * const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char * const i2s0_data0_groups[] = {
 	"gpio136",
 };
@@ -1453,6 +1458,7 @@ static const struct pinfunction x1e80100_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(i2s0_data0),
 	MSM_PIN_FUNCTION(i2s0_data1),
 	MSM_PIN_FUNCTION(i2s0_sck),
@@ -1617,7 +1623,7 @@ static const struct msm_pingroup x1e80100_groups[] = {
 	[50] = PINGROUP(50, qup1_se4, qup1_se2, _, atest_usb, ddr_pxi6, _, _, _, _),
 	[51] = PINGROUP(51, qup1_se4, qup1_se2, dbg_out, atest_usb, ddr_pxi6, _, _, _, _),
 	[52] = PINGROUP(52, qup1_se5, qup1_se7, atest_usb, ddr_pxi7, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, qup1_se7, _, atest_usb, ddr_pxi7, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, qup1_se7, gp_mn, atest_usb, ddr_pxi7, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, qup1_se7, ddr_bist, atest_usb, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, qup1_se7, ddr_bist, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, ddr_bist, _, _, _, _, _, _, _),

-- 
2.34.1

