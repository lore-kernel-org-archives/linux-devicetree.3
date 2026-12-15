Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341573;
	b=LULmcySpYCpdvuTBF+ieGiuiby7rNbVGetC7P+4Mzjr+vc2ppTlM1vMJ3J0L0N7Mbk8x
	 5REceX1cqNO44xI6Cw5Io/Czeb7o4/AEM9PYBoRkt2C/GxR7w2SO9nPttkb8DXylegbVw
	 UlyNN8Ua43KB2SDtJlkYJiodSCR/dGiGliDUjdxTuBHeydBqFV3JqOETPLpZGCZQ8A6HU
	 8beoh6uLTAEkB0J1U4oyA0FI27phZPXdAlyoiIHrlW9Lt9T6KEtwszB6oTOITzhS3GhQw
	 L/OVeOydWLxFEG0q3FQ5eJMhbAV0fWjXEwDQGK93M7NIkZM4WW1DHN5RJ5fo9dlzFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
	b=keNb4CN8feZ2q/8d6rHa8YZqD7duWvE4MzgnYzcp934AtPYaAILuwQtuD8qmPNHKia5k
	 LUBI5ONOrvCjpzylXiptbY0r0XKMtg2tn/OwR5cNwyKCzLjzQIRwhSwyjztbdHyswyKZm
	 DzLO0fLYXZv7up/M73Hhfr/psBsS4ptUgUUbdOJeC3yPvgQcugmdfZzBBohadA/OwP2Su
	 tdh5TjHtlbSegcsMyVy7wNWPgthDAgWIIjLTaZgzQiJAxPiPOqJmFDJdMi6t4/m1DFEaq
	 g/KIlyQBWnGaf07YqQr4wHQAifvfQTcPqUxiAkpx/CGSq81aGXc6hHewEsq6Wjux4fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K2PvLYwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPDdKKXZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EB6606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K2PvLYwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPDdKKXZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1a7Y867021
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=; b=K2PvLYwit6sZsqVu
	iDY4mZ28JXiWG6h8VV9loC37GqU0+fEWXJc6G8xH+WZoGII47gJsEsVTBx4aKEgc
	Zu7sUS6GfB6dmYlqOPjKoFIRL68HqrV7ktQJa6g1cUS2hsZ0pn8NwatP4HT2GwVd
	gzOVAh4d9+Pr3D5C9i0VUc6fjLYNisjPjih/KKEFH69MhlzEfON+aErUatzKL5Wz
	Yv80dK81gZn43NPRg45AqyBQV/6p2unCBpUzNTyVT4zY80uNSi7QETJLsJA8Q6dN
	AAPfFFjYf9iNsMqJCOPfdMPNFFzpimfdfo4PGQZ9tQvHGxPaBbCdgGI0eDidkbJg
	kNYJFA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2k8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso750847a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341571; x=1797946371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
        b=UPDdKKXZVcWH03WcLzNYAxgIOeqQsOLEleFt1SQZtsKtBJV8MiG6N47+80nBr6oNKS
         BXPv5qsQU3tHXHJQ/N2TiUFCq4IeU4iMztLbOzaZntXEHE0nWeV0ZBSH3QZAOaBfYzsI
         3usQ/U6qDsh2yWlzDv7R9Ef850shsrRwFV3kLT/Bg4/IbCMOVipNJKaUOj61Qfve5fWo
         pF5akKrRhC7qC0M2+YD5TJMGliz33P2Bko1xIu54WAk40d8icr6KHgTFF88qlzXK/UTC
         qFup6flZMuSHSUyFzpKRrG/u3l9awnmeK9XtbbA8wem8WioUqoB/i+PDpoOirlbVsjTD
         +oCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341571; x=1797946371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
        b=uaVuYfNCE7mp75VXKaKLGI9T58F3IyZDTMILY4QFg1KF718PHVXqbx+VBgBgQmYT69
         gaDzE+sWooAtiBXEbx7YYSkh7cgLHapZXSKV43A4fE4MbzN0TjkguqtBctOCDrtd0hCt
         jUVe8HM4Bz2WvnS1ZZHsVi+bNe8RmFsYQH27FrTznnijvv75xINsUdrbtCOXJe+SgLnK
         ObT1TRzo8N6KA+tIu7XoeI0Boqg32otqPPH8okogokXny+eM7Yh5iOKgFFj7U5Sr55mx
         fsHdnVrbJG63NWpCbAue/G3LrJXSCFyOJ4+ba1WpAgcQxKIAZBh+O1PRDTMCEmAg+WEk
         ntKw==
X-Forwarded-Encrypted: i=1; AL+hErECq075OzfKUw80dQwed7NDx3rHXzuVyRyFe+3lXgehzZ7HrPl3TQZBlcq8K2dCGk6W7Jg1ZnU50ceC@vger.kernel.org
X-Gm-Message-State: AB4q+uHoBi2TpCV15BjrAH6uXwRO41KuIQ1dgOGxf4skwS2//4HDKOXJ
	FRwUFpdF9+zv/lZMcA88LKGq0ytpD+/Dh1Mdl+EJErxtm/VYq1BLavCdvRQANg0FSpR4qbQS8Aa
	93cjDIKL896mH6Y8jRk95azVpKN+hxLT4YT8XQn0TjcKgv690Wvtqq8ARH1TkwTxl
X-Gm-Gg: AZFdTZfZdLN3tnp8hACBZ/89+WloK2VZVJbUl+nD/k/HJuPUSxO4m8v9b8yTcVJ9wfe
	DRuzDCpg8lVDmLgQoJae4AZsUyjDaEJMeqtMy4gBY5DHRFjF5S8fPRF9unnthwDIf0VorxkVypz
	PNMDop6sAVIV2ZtUnJs11zdDBU4Q9GnLf4m7fzX8O0KLcVwYLIZDjiBITUi19sCaDKRcZLciMee
	s5xzS8jeSWGHl1HA/nesVzy8jehJplYmucvYEdMWNCCPW/mDsVUyk8KG4N0A1XIapHrwbo/oOQY
	R+MruWe6JlIb1Zp0mZmlbopWTnW46oIRtMCPxtbFNH7NSb2jyCI3xeFaQNzYfrQoxVc/sWXhA5s
	GqsQiMKhAg5v/kXtt8SnSe8tYf9601pS4KDuDkJl++0d2OPAX0LVX4p2/t8kbA/0LFpGn0kAB9w
	==
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ea0309b0mr7870538a91.49.1797341571065;
        Tue, 15 Dec 2026 05:32:51 -0800 (PST)
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ea0309b0mr7870469a91.49.1797341570409;
        Tue, 15 Dec 2026 05:32:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:50 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:27 +0530
Subject: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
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
Message-Id: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3119;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=oqrXMqq67fDjSu+McYk0M6aJ8XIblv70b9D/lLFy7CE=;
 b=up7InuyRdj5rMyBoEnjGuQzY61iVtrz7xvZGNhY1j1GzLfHAOrXAhO3gX+Tuvs+a9SLIQaHTV
 eLcIy7hKK5qAHDBs3Mlaf92VFx0mWrUw8+3a/ysH4eopbQW/ewwqD6R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8rF0bpuERP7U
 QkL2TjKoI63+N0GwMsTYaQLPQhJZzoGk3aWs4QRaFq4Nay7Ui2FBFG0CDfHW70txQfFw/nLiTwT
 tDdDNKXEauiuXAlyPowAjTcDwMYecnjxEbXy0YHaErRphdC1qQhDZ9Fi+IBK7i32X1CloPrFcUU
 JjM3axLR/ap23Jtm0NxI1xsVdsWCViSQkys6zCPrA/7DttxJY8CGTLhtzJR8/j3vvX6rKF3zukP
 gAaUnUNblQekMiP09LW0jloUJtvnXLPhB1Xv9dmyp6toqIiwbMH4ZG54wHjtrs4e+Qiov27xgn/
 DKaWyV07kou8hReuIqC+XwiLj+QVrC8gm70yuYe5TI3n66Kl4xcwDtPGtNz8V5JSzTHEgJhSotK
 uqWBtL1EmpW6Jn9CqEa3fq78PV8vspCj9R0uRyiZ/k/3u6Iqs4eGIuSZINTQgg9LCT6ea3uHGen
 fZ//1bQ7W/5MXp+tpGQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214183 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Z_f-BxDyRiPexvfdoBoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1BboRiFXBE1V
 x40zL4hz0lPF1wOvRp6/oQbvD8TR5TQzt8u0CpGKru6b7Wl4NQgu9PQpdFWNXnWDdTUS1K4drhr
 nFduOD2riG88fflYq2+um8CYhSuGAFM=
X-Proofpoint-ORIG-GUID: t1tnvf2kALpnFpytqY3bOoV6kB9lxHfp
X-Proofpoint-GUID: t1tnvf2kALpnFpytqY3bOoV6kB9lxHfp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has an additional GX Malu power domain at a different
register offset from the Kaanapali controller. Select the Hawi-specific
descriptor for its compatible and register both of its power domains so
consumers can control GX and GX Malu independently.

Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 47 +++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd..5a66d2161ea6 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -44,6 +44,33 @@ static const struct regmap_config gx_clkctl_regmap_config = {
 	.fast_io = true,
 };
 
+static struct gdsc gx_clkctl_gx_malu_gdsc = {
+	.gdscr = 0x4238,
+	.en_rest_wait_val = 0x2,
+	.en_few_wait_val = 0x2,
+	.clk_dis_wait_val = 0xf,
+	.pd = {
+		.name = "gx_clkctl_gx_malu_gdsc",
+		.power_on = gdsc_gx_do_nothing_enable,
+		.power_off = gdsc_gx_disable,
+	},
+	.pwrsts = PWRSTS_OFF_ON,
+	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+};
+
+static struct gdsc *gx_hawi_clkctl_gdscs[] = {
+	[GX_CLKCTL_GX_GDSC] = &gx_clkctl_gx_gdsc,
+	[GX_CLKCTL_GX_MALU_GDSC] = &gx_clkctl_gx_malu_gdsc,
+};
+
+static const struct regmap_config gx_hawi_clkctl_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0x4258,
+	.fast_io = true,
+};
+
 static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.config = &gx_clkctl_regmap_config,
 	.gdscs = gx_clkctl_gdscs,
@@ -51,20 +78,30 @@ static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.use_rpm = true,
 };
 
+static const struct qcom_cc_desc gx_clkctl_hawi_desc = {
+	.config = &gx_hawi_clkctl_regmap_config,
+	.gdscs = gx_hawi_clkctl_gdscs,
+	.num_gdscs = ARRAY_SIZE(gx_hawi_clkctl_gdscs),
+	.use_rpm = true,
+};
+
 static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
-	{ .compatible = "qcom,glymur-gxclkctl" },
-	{ .compatible = "qcom,kaanapali-gxclkctl" },
-	{ .compatible = "qcom,milos-gxclkctl" },
-	{ .compatible = "qcom,sm8750-gxclkctl" },
+	{ .compatible = "qcom,glymur-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,hawi-gxclkctl", .data = &gx_clkctl_hawi_desc },
+	{ .compatible = "qcom,kaanapali-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,milos-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,sm8750-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gx_clkctl_kaanapali_match_table);
 
 static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
 {
+	const struct qcom_cc_desc *desc;
 	int ret;
 
-	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
+	desc = of_device_get_match_data(&pdev->dev);
+	ret = qcom_cc_probe(pdev, desc);
 	if (ret)
 		return ret;
 

-- 
2.55.0

