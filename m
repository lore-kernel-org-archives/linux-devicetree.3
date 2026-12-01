Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145866;
	b=eaSP7KVrseNqgCSEdvxxldfQPDwbYzgFTmLUoLeEQaO/VrLLr2KGemjwqFAwg/CzQace
	 fbW79GkEJTk3WFhhEMKxH/hhQxzoUa5wt5CFMH/t/acnbUSRHrU7xqG+dClbrnGiFcg0u
	 T3kuhTrM7dIYm38SvGfw44N3Oxo5D92PYk7O3YDaSeLRa8gjtSy5kca5lIxFKzpTejBxt
	 hleFJBIW1o5jNC5TwQHHiyfAWXWuGXxaojGzPOt3728ytKFW2ofYZkT/vpBozpH8d+OQo
	 9YdTBsPDZ6SIESQzEb7d3zHCiTjOLbOufAmZSMgU/6wb5GRThxGouvwxMszr8yVDK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
	b=5cIEGDesudpxRAtz45luEMZfVVCh7cXm9/h3gLlhP/Rm9b/GxV3ICA75IWgFyvamjIIi
	 QZlQRvm3snU34d0FUvIMEwlIKUPbqbJ0gbCTqCszG94oP8YVrveXNT7F7oXUhnYDuvYok
	 Uc000Op+aD0AizRV96wwLI6qamRAQOvVWu42JC+ZXa5S6hlNhBGr6L08biY+z+nlHhWf1
	 GOaKjWep00mlWRnGW2CUTta6Z+VMPV7AVrdzMF2nBU+32b2CXIt76zoJzabu48fUF1WNt
	 WrwYd1fxpA1unSQXW/2OYVmBmJ6idbFFqnY/SKg1yLf2CbLW/ZhzJys0x598eOe5bAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5wJNMJv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D360606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D360606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5wJNMJv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ere2347298
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=; b=fq3pMhCFirApSrOT
	0DZz6DCNfbv+ZpDu/60kKoZgFB6irKDFHShPKYkA1qsVhxHmhNZWmxmjwEw/TABP
	5pMW+BFDo1lxV2R7qALSpjrVjehe4ddHwIXDCjoeJK+Oafi6DAZVnN4jtB339upg
	DBpNGyBxJu0F4hGjYxNcSiUyXGuUuGt0WNthdN42nv8bT3r7Zp0KHYBcm/ArgV03
	stlFH7RYKyd26gLCy+8yrUwTWtue5uPYg3etFWnbBM/PtBevJbVWqV0ROPICjEKr
	3Imv9wv3TzRrSKbdtHCKOUGMIevhRwxPP5VtgWmiyHx1usiNM4s8oSHNvkvGOYCf
	QfcRrQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjq0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:24:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so13330573eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145864; x=1796750664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=L5wJNMJvXSE0LfqSOHvq1RdOKT4dEzUj3+AQlw35IHZYu1uGHywBSdzwINeuQPPuhG
         Am/6kD1UKChFD36sZFthyLOxLUpnIXge0KssWAaBTyNkTbiIiervJwto+hZA0HJ5dmPh
         a2wn1O3Q6d9q5zTr1WkyJfF1oNuC/rYQ4gFmIEPwtBpBGIA4E6QZVo0kEVMNSm4TAyDR
         B7ZXJsuFX/4LhoIMFb1UfG/wd0AIjHw5L8lsW4zftf4mXrBkWU8Y84fTv1Q62zRnz/IS
         sj2h/KnowOqoLGWHQG1KnEKCv7beqkGUbZov6ZGNRROLWpRgeB/XSqM20GpTzcqAqnt1
         jbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145864; x=1796750664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=x70LEO4keJfNGmgidhWW/NQCR2a0ulcgUKJSzb7typTyHsi7GJSPSJ71vG4ym16fPk
         EKCyOQc5uK20ybH4e1hNYKXneb0wD1o5Cp+mv9XOhvoyJ20g0B9X8zko5ci4SaRkahTe
         Wg5iMY4pFRu7TmbEEMyOji8FGGNShwn+1P/vUrvOKfQm08/LSsTSDpxT4CavuKDAGIck
         wCiX6QEVCR9OoIcR0ZvBfjOo3UJ3xw7WMeW4YFuoQ6uVdaHoMJ9nk3uVyEIKlSHPu6Lw
         ewAERWUmFl3ESW0wUMQDT0nDshGyPPO7AWk5bl66PjAwAOeQEc4TmDuntWGy21skqc5k
         jlgQ==
X-Forwarded-Encrypted: i=1; AL+hErHyRiMOtb1gD/oEEcZxJh9OlcG8p9x93QR6/B2i5nhVJCtSakthZgCBgsoopgeP9aksArDEk2UpB1UO@vger.kernel.org
X-Gm-Message-State: APuU4Z9k9UB6wahqkIYJiKElDHePEAfPHpb2a/hlnaKExyDRaBtZ1Q6U
	4NxwK2spY7m0li1ewC+9N46DgGr3/d7wk7HHJlu3OTJC52etNtfUL27h9kwyvbbCqd4yWYzJ040
	5kcPvygnlhSZQSRCw82yg9Yme9VifNGkfjE78FMFQXip5YLeehUavqmtXfDoszHpXu3B63kPu
X-Gm-Gg: AZFdTZe/bbsVifyUNmO2N9UCoKdqBlMgiqZVABgqLevQAqNkzCESDp11/5zMIzYh0Kv
	J0K1y7nGDXodenXBqr1gc+dyx3e+9t1KafY9/UWmjsx/0lYCfkBfFvcfwwAQ9sAU29JjrT3vMdF
	ARxybqScqmMJBPkNfQDWSl4x5muiSd0WcW6jXThwBtGPHA8PU/eJNmGXSfaDqCoJ/3R93acLO3a
	ImQvzvTf+OGqWRUwtr8Xvq6sdxb0x5IQlihhsG6DINNRtfMOgciti+JZXrNGGp1yqyCp0wfk6ic
	I6UdHFifEGnPXhtjtvIdZGiZLy+uMJcQAQfJs08vu2agNs2k80mH3Lji1zX4XTO87lOrJdwlPcn
	NmdRvC9VIzhkG+KxsPx9a+TUeRlCfW9tXUSfnk7lGDSk5ub+Bog7a/D1PLufyLKLS10bx+4MFEw
	==
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709315eec.18.1796145864496;
        Tue, 01 Dec 2026 09:24:24 -0800 (PST)
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709287eec.18.1796145863857;
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:28 +0530
Subject: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-GUID: 8YMha0C2OfDSfdvlFPtcrg9Tjoyj_JPr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX0YfL2pgKzuE0
 a4NDm+k2pnHXvhI0Guk7me6PxAi3aIOl1Kd0oN/pmgEE1uWrXqhQjXLcXW/xj+Szk6SM7AsQjmv
 Z6iWqG348vGfyelVjQyKpJaCVxzJqWuDetVRbaTpRdpq7U1TL/1luEKRu8OvrTXHbhiPJDftBch
 c5p7VeVhGistaP/OxVCnWviFQ4XlrjxNOiKK3YUdcxgKDyqKnGzC8lOdQcCTbjtsW7zvDHkLxnb
 OurZpC7/khukwxMcNrByyVgU8YAW+fUMzIiyjn4iF50ck0UaiEcR1qAqhoSZgZIC/NbOLX2i4mL
 5l9DCBSIk/8B3dIL0+h+ozKAAmiYlSrhvrF75ZjrdnHdNt9VPQfk08EpXJiku9G/992NNCP+DTH
 uFaFrDck249fIfFv9UPfpIExPb6/p8GxOgAvydP2AolZIYnEwtNGXEY7I0c9pKTgcLC9FsCWF9O
 XZFmX6EYmH1BH0M47pg==
X-Proofpoint-ORIG-GUID: 8YMha0C2OfDSfdvlFPtcrg9Tjoyj_JPr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX9c59FCYs062M
 2VFW1QBUooNpMWSXmJlcH7QDDRP1NnW1tRULZuh72loVOfs5EAcUBFRoEZJ0E5TDhCSVio6zVlP
 hF0fsf1U0so4sKJFjW/RFVqLBFmNEnU=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f02c9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=G9FeCTx9c07n9kJhWoAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-eliza.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-eliza.c b/drivers/pinctrl/qcom/pinctrl-eliza.c
index 8e1f67864872996786613de5d42d5b6ef308b2e7..51e93b7b9534061836f947c7dec7364d28d9e1b1 100644
--- a/drivers/pinctrl/qcom/pinctrl-eliza.c
+++ b/drivers/pinctrl/qcom/pinctrl-eliza.c
@@ -487,6 +487,7 @@ enum eliza_functions {
 	msm_mux_gcc_gp3,
 	msm_mux_gnss_adc0,
 	msm_mux_gnss_adc1,
+	msm_mux_gp_mn,
 	msm_mux_hdmi_ddc_scl,
 	msm_mux_hdmi_ddc_sda,
 	msm_mux_hdmi_dtest0,
@@ -754,6 +755,10 @@ static const char *const gnss_adc1_groups[] = {
 	"gpio40", "gpio54",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio18",
+};
+
 static const char *const hdmi_ddc_scl_groups[] = {
 	"gpio6",
 };
@@ -1245,6 +1250,7 @@ static const struct pinfunction eliza_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp3),
 	MSM_PIN_FUNCTION(gnss_adc0),
 	MSM_PIN_FUNCTION(gnss_adc1),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(hdmi_ddc_scl),
 	MSM_PIN_FUNCTION(hdmi_ddc_sda),
 	MSM_PIN_FUNCTION(hdmi_dtest0),
@@ -1382,7 +1388,7 @@ static const struct msm_pingroup eliza_groups[] = {
 	[15] = PINGROUP(15, _, _, _, _, _, _, _, _, _, _, _),
 	[16] = PINGROUP(16, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync2_out, mdp_vsync3_out, _, _, _, _, _, _),
 	[17] = PINGROUP(17, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync0_out, mdp_vsync1_out, _, _, _, _, _, _),
-	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, _, qdss_cti, _, _, _, _, _, _),
+	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, gp_mn, qdss_cti, _, _, _, _, _, _),
 	[19] = PINGROUP(19, qup2_se5, hdmi_rcv_det, _, qdss_cti, _, _, _, _, _, _, _),
 	[20] = PINGROUP(20, qup2_se6, _, _, _, _, _, _, _, _, _, _),
 	[21] = PINGROUP(21, qup2_se6, _, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

