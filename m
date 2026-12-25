Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216145;
	b=axr8JYJVQ33LZtin35jaDr8dNK9URTYLelWbe9YB3HlFe5zIEtaPdCqf3ISGs/OfChkp
	 wCxKdpbeQPUbcAtXul8Pt7xI66lmELjvZRIqnGVEVLAZdqxEVuEPa8a6jvbakTK1MWAsO
	 6geNWwSTKiyEzrtR/N2geXff0/wuuwuQcENQ6aambw1CsRbddtcXDdUfzOEfOcueUFO3D
	 dAbvnITgH9gocg9X2zqCeRtjjjKwB9pU4NKW1ZruEiQ8GVGxmy01ljs2MsC7eKo5tPamt
	 32U7e1vSnsXaNm4TTSdT/X7FwCzV0WPy7L1Lw5cGfXoPqXdRdeLI7OkQUyYjY4X55mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
	b=W7auzMDj/x4Dl/cDMZfqL0LlBZUe8CvOI5en86GyphugiuQnDqRr3d5gkHdSvn1lyrfA
	 6OR8NeiGPzL4EZ8LEeAWPbmz6k1JIN6AdFr18FsQ5EbuMLAzjjqgVAN7BS5u5mjbWk7/a
	 3YwTaBYeMM7bLe3iwZAYc+KWoUPwSmmUFTflrukZM4LtNbWnzHqss+bT2cBehw1V5/36v
	 qCp1nidt/bLf0M+CHclXutfPNFIF3R+I+p9lKm7GF49fzTKeiOMxvhLHdd8+jnetfEnyU
	 qRBxwCXoD8PGIXoIgCJka93oKzKYCO8Q/3Po4RHalR/X3cY8udLC3YAXn0sy9WOgXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a23hvIld;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOg5PlPC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645E2606A686
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645E2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a23hvIld;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOg5PlPC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1CD91736450
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=; b=a23hvIld44Sja0uS
	OVJ/B/jxVbEoUXClzjACq8mQ72gSUVFSheXrXsw3M7CFoVeU8sZ/Sh9Vke1Lhq0Q
	6SLfWm3w18z7ickfakH0sTN41Ns+GlRe0CC1goIcT5x/dmGsbTGMgxRdFNN7cU/W
	jVAE1f5J10Of/b5xvszZRlajRVa3GkLgP/jTbnd9UEk1g8TL3xSss7F+98b8mO5Y
	aV2gDVLeaiOfPs1yrRta0X4oKAD6De1oudAFoo4mlplgmO+M4Ny/79yUPvNO+TWN
	JvJyldZpwYv0qTLWt8uuLc8V0LDcb0r3fvjJcrFJy8PIciDPVoKF91hI3T477TtB
	rMGzIw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh45t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:03 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1d427c42a6cso404566c88.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216143; x=1798820943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
        b=HOg5PlPCS68JVi2Up4xbvIOPWbcptJ1PdMq9c2uS7P0QhtP6Y3d3pSiLcUoIMWNaZf
         3DbnLb0feBrW6CD3dbg0xFxnGJ82iN1SGqREq3zfpfYqdJlNK8qT8J/R5u9xcIWo6MzZ
         at8/P0ecWi6qkUdwVrn+Y3vsGyfywglga6laG42CNYQlla1sHPnQE/SNvJjuX+M6JDK2
         UVj96v4tCRuz9x5Nol24G5iCt/CapVDsqh3BCuQXX5wU7K/jFHfv2Wj935c/v4ahPFgA
         6MINCMqwOMXcQSKpiEu1kWaPR3AASJmX52ZV9946X02Nxm1v78lxEv2WxolzlZpwvT3u
         /W4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216143; x=1798820943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
        b=LvmAjeS4HZDVBa7RehcGdvqi+4khe5nIjuau+Yprv5vOJFfQMZlDSsCwjSHMsaTcyH
         RKDPORRC+VUYU0ZF4gPLRBcQjtIouRWotPrwcoAUuy2lP7kHzQoJDCy+itbDn8exSN8/
         19Skx29N2OdXVoTV3zl8XQYsgl02rb5JcpGmah5IcT32tRTmawWQGC8zpsT3Rc814zNf
         OmQ1Q5mZJaIKsj30tkaRuPMr93IupvTdJlzNR1Zh2tYrf+chHoXfWmlPHy+Mi9GwoFBB
         dv2cSpAdtRpJRlm5SsgssHmiqCX2dowYAOxSQxyzmSW+uzkeFjcmgnV2CJXnn+fAK68e
         o7HA==
X-Forwarded-Encrypted: i=1; AL+hErFaKhjqYAS2/8AK3IaB4Xdpf1IEAYimmIKYUB0H5QccpeCZLGxHSvH2XQ0o5RPsz1VRYQ7PIHOuTyQm@vger.kernel.org
X-Gm-Message-State: AB4q+uH+7Qzz/muuhQ1DFBhyAr9X24oSPtvo93iW52bel1G/SXXPe+PW
	HwEDCZsgpYV/sbIUEDlVvuCI6Vic+XEQtL4mYP0u7g7hc1BaITE6QEdMnrdm5sAWM9AI4eGbb+n
	WTDsxrRd01GHg7aue8dRiSnZxbv59tjWQDXkCs80uT+1TO6g3APwG7v0r01J83SD0
X-Gm-Gg: AZFdTZfzsCSTlGXYBmas8A3gV2/bJx+wHc39WcKZnE3QuZFp2r1MJTGkiTeSwtn07gi
	S0RYK65A7D2NPkG20mH/AhbnPWqiEXi/TnetvgNZQapKrznkHOHZVE83gALQiNF8zVy+q+1u1TW
	CCBTsHsMPU9XOOCSpADFy3qinktotN9sENrkEfV6p3fcDIx+pNT9ISbwSLm+YNBuRcZFExByEsg
	EAoiOSHsGefQzaXqmmXik/vZoTDB+o2ksOwX+by1Y2TMb3ny0UzcoDxYBXCyou6tBBpmqBAKwWZ
	XsIywIIfABQT1FJ8QtI+N9ZbfRrcOa002jGBnpYSKoWPg9amWzpg0g+ZwU3zz/QFZ2jAhben3c5
	q9m3ZD8gu0m2dUiRBMLbOJiKweoNzS5ziJhIcUsejPcdksNS4R9SIP2voR3UaFF4xbvwfYzvhZe
	4y5Y8tyjnVIfP6QD8=
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr10667183c88.10.1798216142815;
        Fri, 25 Dec 2026 08:29:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr10667137c88.10.1798216142219;
        Fri, 25 Dec 2026 08:29:02 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:01 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:45 +0530
Subject: [PATCH v2 09/11] clk: qcom: dispcc-sm8750: Add support to control
 MDP clocks using CESTA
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-9-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: A3jplqcifsQLtFgDwlRmBHS-v-b1sKeS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9rmtpy6GNlJ8
 lQmaqijQ374WMd61m46UwFBUyKUNahls/DDueSd2vVUvFzITphPgbnOr+ZaCHpUZJkrZ5WzcJ8f
 r3A++ebpnqne4bykhMV8xf9pAUdiUfDCe9TRNrEuZ7Up69B53YzHMm+hZ3G2h/xasJ9NiP5jBV0
 xofxnUaDuXH9aYresK5+kUKAQObYSC3kx1zfiU531Mw1IFksXTmFRYAIYrylzph0qTaDON1dT+F
 qE7J7bBXmE2bTow71KDRkJjkL0EPuGXbzZUXLoCxocFZWQowlFNM4ESA+O3REY1mZqLQG5o3mr/
 YHMkoYkhsfeiRJAYWv4RbjmbcGBJOtM5ZSQBRec61vRAxHQKWeBWPOrtimSXQ2kWE0v+GM/Eyn7
 kYyqmPD1d0OD40nP5VLVfnW9xmlhJQhjt1m3XxFWirVQPsrdkGrLDb4DnIfDv4Wa35Nt7dQKwvD
 1lmhOzEHXSjwsms0Tpg==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99cf cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XjfBnMjlHn5Gu7V44uUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: A3jplqcifsQLtFgDwlRmBHS-v-b1sKeS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXzKrjoyR/hmof
 i32l1nHe6hnLL9ZWLyorCWwoEwInL7okwQXjKrzBb8tFI63Q9iHEETeyF+2q16q5+CcAonYZBzU
 PdpAUkWi5sFbIgku5FkFASilJptveZI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add support to control the DISPCC MDSS MDP RCG and its associated
display PLL0 through CESTA hardware on SM8750. When display CRM is
enabled, the common code updates the clock ops before registration to
use CRM-specific ops, allowing these clocks to be controlled through
display CRM hardware.

Also add CLK_GET_RATE_NOCACHE for display PLL0, as CESTA can change its
rate outside the PLL callbacks when the RCG requests a performance level
through CRM. This ensures that PLL rate queries reflect the rate
configured by CESTA.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/dispcc-sm8750.c | 79 +++++++++++++++++++++++-----------------
 1 file changed, 46 insertions(+), 33 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8750.c b/drivers/clk/qcom/dispcc-sm8750.c
index 3205ce5c1ad9e00c2aa92f1c54866254cd777541..14ead1422e6666e615de4fe55ac4a0dab0d0892d 100644
--- a/drivers/clk/qcom/dispcc-sm8750.c
+++ b/drivers/clk/qcom/dispcc-sm8750.c
@@ -70,6 +70,10 @@ enum {
 	P_SLEEP_CLK,
 };
 
+static struct clk_crm disp_crm = {
+	.max_perf_ol = 10,
+};
+
 static const struct pll_vco pongo_elu_vco[] = {
 	{ 38400000, 38400000, 0 },
 };
@@ -88,21 +92,22 @@ static struct alpha_pll_config disp_cc_pll0_config = {
 	.user_ctl_hi_val = 0x00000002,
 };
 
+static struct clk_init_data disp_cc_pll0_init = {
+	.name = "disp_cc_pll0",
+	.parent_data = &(const struct clk_parent_data) {
+		.index = DT_BI_TCXO,
+	},
+	.num_parents = 1,
+	.flags = CLK_GET_RATE_NOCACHE,
+	.ops = &clk_alpha_pll_taycan_elu_ops,
+};
+
 static struct clk_alpha_pll disp_cc_pll0 = {
 	.offset = 0x0,
 	.vco_table = taycan_elu_vco,
 	.num_vco = ARRAY_SIZE(taycan_elu_vco),
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_TAYCAN_ELU],
-	.clkr = {
-		.hw.init = &(const struct clk_init_data) {
-			.name = "disp_cc_pll0",
-			.parent_data = &(const struct clk_parent_data) {
-				.index = DT_BI_TCXO,
-			},
-			.num_parents = 1,
-			.ops = &clk_alpha_pll_taycan_elu_ops,
-		},
-	},
+	.clkr.hw.init = &disp_cc_pll0_init,
 };
 
 static struct alpha_pll_config disp_cc_pll1_config = {
@@ -680,25 +685,25 @@ static const struct freq_tbl ftbl_disp_cc_mdss_mdp_clk_src[] = {
 	{ }
 };
 
-static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
-	.cmd_rcgr = 0x8150,
-	.mnd_width = 0,
-	.hid_width = 5,
-	.parent_map = disp_cc_parent_map_9,
-	.freq_tbl = ftbl_disp_cc_mdss_mdp_clk_src,
-	.clkr.hw.init = &(const struct clk_init_data) {
-		.name = "disp_cc_mdss_mdp_clk_src",
-		.parent_data = disp_cc_parent_data_9,
-		.num_parents = ARRAY_SIZE(disp_cc_parent_data_9),
-		.flags = CLK_SET_RATE_PARENT,
-		/*
-		 * TODO: Downstream does not manage the clock directly, but
-		 * places votes via new hardware block called "cesta".
-		 * It is not clear whether such approach should be taken instead
-		 * of manual control.
-		 */
-		.ops = &clk_rcg2_shared_ops,
+static struct clk_init_data disp_cc_mdss_mdp_clk_src_init = {
+	.name = "disp_cc_mdss_mdp_clk_src",
+	.parent_data = disp_cc_parent_data_9,
+	.num_parents = ARRAY_SIZE(disp_cc_parent_data_9),
+	.flags = CLK_SET_RATE_PARENT,
+	.ops = &clk_rcg2_shared_ops,
+};
+
+static struct clk_rcg2_crm disp_cc_mdss_mdp_clk_src = {
+	.rcg = {
+		.cmd_rcgr = 0x8150,
+		.mnd_width = 0,
+		.hid_width = 5,
+		.parent_map = disp_cc_parent_map_9,
+		.freq_tbl = ftbl_disp_cc_mdss_mdp_clk_src,
+		.clkr.hw.init = &disp_cc_mdss_mdp_clk_src_init,
 	},
+	.crm_vcd = 1,
+	.crm = &disp_crm,
 };
 
 static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
@@ -1561,7 +1566,7 @@ static struct clk_branch disp_cc_mdss_mdp1_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp1_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1579,7 +1584,7 @@ static struct clk_branch disp_cc_mdss_mdp_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1597,7 +1602,7 @@ static struct clk_branch disp_cc_mdss_mdp_lut1_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_lut1_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1615,7 +1620,7 @@ static struct clk_branch disp_cc_mdss_mdp_lut_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_lut_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1843,7 +1848,7 @@ static struct clk_regmap *disp_cc_sm8750_clocks[] = {
 	[DISP_CC_MDSS_ESC1_CLK_SRC] = &disp_cc_mdss_esc1_clk_src.clkr,
 	[DISP_CC_MDSS_MDP1_CLK] = &disp_cc_mdss_mdp1_clk.clkr,
 	[DISP_CC_MDSS_MDP_CLK] = &disp_cc_mdss_mdp_clk.clkr,
-	[DISP_CC_MDSS_MDP_CLK_SRC] = &disp_cc_mdss_mdp_clk_src.clkr,
+	[DISP_CC_MDSS_MDP_CLK_SRC] = &disp_cc_mdss_mdp_clk_src.rcg.clkr,
 	[DISP_CC_MDSS_MDP_LUT1_CLK] = &disp_cc_mdss_mdp_lut1_clk.clkr,
 	[DISP_CC_MDSS_MDP_LUT_CLK] = &disp_cc_mdss_mdp_lut_clk.clkr,
 	[DISP_CC_MDSS_NON_GDSC_AHB_CLK] = &disp_cc_mdss_non_gdsc_ahb_clk.clkr,
@@ -1865,6 +1870,11 @@ static struct clk_regmap *disp_cc_sm8750_clocks[] = {
 	[DISP_CC_XO_CLK_SRC] = &disp_cc_xo_clk_src.clkr,
 };
 
+static const struct crm_clk_data disp_cc_sm8750_crm_clks[] = {
+	CRM_CLK_PLL(disp_cc_pll0),
+	CRM_CLK_RCG_CRMB(disp_cc_mdss_mdp_clk_src),
+};
+
 static const struct qcom_reset_map disp_cc_sm8750_resets[] = {
 	[DISP_CC_MDSS_CORE_BCR] = { 0x8000 },
 	[DISP_CC_MDSS_CORE_INT2_BCR] = { 0xa000 },
@@ -1892,6 +1902,9 @@ static const u32 disp_cc_sm8750_critical_cbcrs[] = {
 };
 
 static const struct qcom_cc_driver_data disp_cc_sm8750_driver_data = {
+	.crm = &disp_crm,
+	.crm_clks = disp_cc_sm8750_crm_clks,
+	.num_crm_clks = ARRAY_SIZE(disp_cc_sm8750_crm_clks),
 	.clk_cbcrs = disp_cc_sm8750_critical_cbcrs,
 	.num_clk_cbcrs = ARRAY_SIZE(disp_cc_sm8750_critical_cbcrs),
 };

-- 
2.56.1

