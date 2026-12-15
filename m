Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341619;
	b=vIkrMOX/OA6VrSLaSf2jA+gJQq8gtQSlDIaJ83EOmsmlvmPjeRnPbK2+rn7JpVda34VC
	 cZKECkz0rc95Ocpa/jS+vD9GX5G0wMWU5r3yn8wNrffjq4srgii0/5RbF2afg/nhzTI2d
	 qYOctwQfc3Ou6SfY+v4T8DKmd9NK9HhRdtmPUXorEqXh4ZKZrvnLu0LrfkekX8Q6r85/S
	 xRuEK3ricvJKAIEnrK1+aNZI3MKNr5kO6SD8SefB5g488OmJc9ConpxFkE9JP2uEu44P7
	 eMx8tQYTQ7r6pOawz7C1AdOyBCl1P97Iu0/Wb5Nf2IxCFb0/2gkrekLm27Xiz/maPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
	b=s1aPDgfUwfd9ruhUjzwlazH9BTZlv7tccT9m8UhvzAoh93iacIcgovrEmFK4GorkU19v
	 IdObeXsz2lop8ZVYbLJ555HEVfIure3UCzpJEU8/3JRNDw7HqJuDp0XPMRNxM6r6RCHSN
	 0xuu6LL+tOh6BOelZNTH19LZeQHODyzDgrPhxRtxe8DWEO7rngMo2XMk2aC/is9FS/80R
	 ny6As4j2YKicIqpEOGYVEb8+DnabRTPIFAR/LVjkvF4i9xQA7miWm3Z9N5G0cLD5p33lp
	 qYMcYiHh7ReX0I6ZwSwfrAt/apTwviABnyqwMvWfgvzLzu6SjWCzMgPy4I7G+xETx3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA308606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA308606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2cni2052228
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=; b=S7fLHc+SJdm2w8d4
	Hy/Q1BoA9d//XU90vOop/AnYg50HqA7GOT9fG3sQs8QGNIcO0uWGF60dV8NysaVq
	tYX+kBHgCxVC3NtGzOZg3djZNaIKAaFwaNpHrPDvwYLMXkdUmNtR6mpfb4r2r1Sb
	EQKWjZQb21mIwf350SWusiahsZtk5MY5NDK15exP4hX5EJQd0gA3w7yWQ7bMXhpY
	6/hTNUAQ3O8dZyjTgtaBB6EKvnuJ7X01rRenjkkNJAlxlBxOLxum+m4hRcKOeO25
	F27Cl6WDnukhZulKKiyXN3hFXQLrlYmAjiouU0ojFSR2S8UzTcb795yN8efRbTCq
	DVX4KA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtytj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1168059a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341616; x=1797946416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=kps+CWRsHp0Nzq4cU/hmzT+K5iVYViRGbQAJfuSr+NwxS+oygJ2asbdP8N2+csr/t9
         9AsUw0sKinRZow/dcSzpK/J5iBmDqHlm1RCE9LhV9QA7dkp95oIxHeQOyu1EGr/PiQpj
         kkSiiPM6o/tz0iemUUqW7CEJM6/rElK5cWAcv/dok4jd077cYN4aziZhJlK6BjbBSp5G
         13xVT4fT5G1dTm/Zos7kJh4ZbXaGs7ORy6TTSMe1a5I+VbX2X0T9Y9MheT2DTrzd8XSL
         5wfQEKe/GhVJNPJcPgX2HXiKJEYbQOfCQDbo8II7J229Gd4OC2BNhrACaIcEfOI6+9DE
         k+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341616; x=1797946416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=aAwbC4JPg7rUQGzVjndpDVvT/bNh+YZAyUCXFMZK+KmcXySjSBPtpBnyH3y4nCb6fB
         7vLeaob3MFKLdJWiGB8TqQ3utci6P8WR4fwJDGuR7FCuT0yNlekzvk35H+n6jPkZKdkr
         KptYljDquseiMlrAYxk11me9GoclL1ztHrXslnBbWypp/+b+rZ/UhBzkqElEzTNQRwWw
         wTCKTPJPBN85rtR2EQFhOdIuV5X4439pLrwDmj1q4C7CDGjpz4yUVMk2ixV57FRpIilS
         JobFOgk95WNZ5h4hRrPUnumgJZVLamYgjqIeDsP/rBPXki8lbLUwgnRdrUSMygJJS6GS
         vhxA==
X-Forwarded-Encrypted: i=1; AL+hErHjm542bRkNMDoxiZ8SqtOfupomyyiliV+wo9g6pwYo59nBguGxB286KKLkBEFWD+AgNU6Cu3joygKb@vger.kernel.org
X-Gm-Message-State: AB4q+uF5MX6ExLoLusUp0cByEnxoBkdlT/w365Zc5xkbxljYK5tjU622
	SSey8CYxn7Y00UYgoOgBVlwhO4uj2dOYTxWzJTjkKsb7iepBkmNa2DA/nWcbjjbMh5W8Ask6yeG
	jOUcS5tvVzN2NvnE48ilpUMWDpOn+oDLtAym/U2wK011UCTwdk+jtyB8mXXoP0w4Z
X-Gm-Gg: AZFdTZeB0GvqKofGCdQDqWh6njL8MiohGfR1zUi1xlRqptjS4gGjBGYMzDBDaelPVft
	YJeV2FQdSxOgTiRJioEtxTFig3oED0DGksE631ANIV8+XQmf8wxx56o/eioV34d7zwQZV54JbQp
	b8OpavyVEM7JcPUy51TnR6uXMOCU3uRT+J3X74hn/ngQqdRfU22BKgTV29c3BIDmnAlnfFablm3
	V9z8PygVZwmx0RbvQ39qIAN3pXreQGb4P5AG2xL0a7Q1nS/D5SVhYBb5One4QK8NHH7HdEbHKEW
	s7DDp7CmiuLWjJE9OlhCNIQzJ6z4hM+Wvamx19IFfTALxl24F2hmkHBpmrxeqzDrwENI8oUqojZ
	fglmp8ANGetD+53s4Zz7Zvx5/ZZfLlvqvE9tsaPnXvqCLmX9vtJFEViMHvAXltVvJZQFTQqp3Og
	==
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989368a91.32.1797341616188;
        Tue, 15 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989318a91.32.1797341615732;
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:32 +0530
Subject: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
Message-Id: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2844;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=GYUoBSNWMtxc4Yzaz4HS0TLJJ07zvTth2s55ke5lT70=;
 b=G77IJqFLrrShWFyVQe83z6H7rDO38CQFW9IQLnMwRlNhdT47TaNdNID75xIL5U4NFO7WVwVJI
 G5MmkU3y7YXBtKtY/8TbC7vf8rY5+BvbSz1Fs9vUqRjh2EoD3DmMRWM
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/oCtzdSQ0hXx
 wTwP0pIlwU2xDnAvzeRjAqVMXSGBfzZFmI24HV9DIJylLgN/BwDo/3wZ2iyAJFJsjbsrz0mc/w2
 1E/lFaNJKfCtBzfSfOwVmQqQp3tHTzj4B3Az7+xvuCnXDqx5+bvtQDLM3QNKrcWCxXP1a4yBuTv
 3UXNkfKZK8EORnuGpLmfPRncgUkJUY7iNzzpWYn0/1JPGS8QnVR1VUM3pUYIHGl4pACZT5V9BbA
 Gn/fMYfhKvdbuPyKzL+PAVcqszWFXamBQRbbw0+y171l/t5W/NGCxmGc3u+Eu2T6fwbuPbXkBAX
 m2vGTDxmu14bI8eqa3Oo4bqIpWPZBJUiOWW/iatG0VFFAMnggq0aiI+GTyK78R3KUG2KOvte6Dw
 NzNpI3dvjxGDhZ9iQGkmTpHUcAbu4KKIUHPDrrwAM+iuVnpn9vQnuGVTGEMCr0O73GyeG/ruDUA
 In2CC/n3kz+SSWekAvg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141b1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=f3gVV5N0Pm5UnAVODiYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: GNa2PKElEpArcWLvSjShp2LyMbhRMUiN
X-Proofpoint-GUID: GNa2PKElEpArcWLvSjShp2LyMbhRMUiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1XKSsbN9prp0
 wkFb0atNG5rQjGBG0JRVoV0cO9rPAcpiG7dzdH27smjs2gp5nV4kBjQ4o22UFOjU2HBvneiK+P0
 ETfi0zug9c6/eBWZXFJNSn5ckHNltCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Add the A850 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 850.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..12013311ef88 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1401,6 +1401,91 @@ static const struct adreno_reglist_pipe a850_dyn_pwrup_reglist_regs[] = {
 };
 DECLARE_ADRENO_REGLIST_PIPE_LIST(a850_dyn_pwrup_reglist);
 
+/* Gen8_11_1 (A850) CLX/PLX/IFF configuration, ported from KGSL */
+static const struct a6xx_hfi_clx_table_v2_cmd a850_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 5, 0, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(30, 1, 1, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0xC,
+			.mit_time = 5,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x12,
+			.mit_time = 2000,
+			.curr_limit = 5000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 0,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 5000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1732,6 +1817,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.gbif_cx = a850_gbif,
 			.max_slices = 3,
 			.gmu_chipid = 0x80b0100,
+			.clx_tbl = &a850_clx_tbl,
+			.limits_tbl = &a850_limits,
 			.thinmem_config = 14,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },

-- 
2.55.0

