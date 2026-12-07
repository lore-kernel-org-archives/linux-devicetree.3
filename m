Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619641;
	b=k15Vv52sQ4Sq1BkDPIwIq3JQ/YPtAii0Sn37reJBbFoqeUPymC8wc5ayYRdA3EsAnmgX
	 ArVwLoj5gfo14ykFBZZl3Aas4WVVnMX73t3h6lR0imMMc3/gQvHMKtrlaAMS6+omiGHic
	 T3RBeYdwEp6So1Qf6SdP2qJLDmslOUTJQkAgplkxsH2NRV7HYm0zVSjlrWDufFNEIrbfR
	 e3bp4CQ4KAsjPmd6Qhzy7N4Ax56ZziugPw+qM/yX79bURfjGt0xBs64k/Vih6tG59Mbxm
	 58IqJdt3CzyPJ2kIne2qfeA6h1eJ/ZyAf45/awN8IoQ+a7SxhIKGpUTQuaTwVvEzFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OUVg9vrFugGs+v9yLd78sDQiMiRQvwaD8+A3G6PgU7o=;
	b=QjnfzSOpfW0tgTbHnClIWGAdQCefSrnTeyV/flKX946nZAC1rCPUWXeNtITYZmEniMCh
	 oUZexJMCIZIDW+RAlOxLs62YumWpCfij3jR+EVMnIIf8rfoZiOFSwN2JkH75HWnqnzCyV
	 Q31u+1PxJuJSleDME7htWDLyFzi0K4pcepPFTBR5/9zj5Zi+VhUrC/TyQ4hhCO1M/Yphd
	 ioCH/qUICwq56l/Ij/1M0v3JjORfcxJLBvU7tcHYelkskkT3rxwxDjlegxy9tP8wNu9FH
	 SNIokfI/VfKx6DFcGCEpfcYFeqU4zBxtHLdgn09cvbTOeCWEL4bqTq3HXZw7p2TrSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQ8AbZd5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRtBGvXB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5D9606A69C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5D9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQ8AbZd5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRtBGvXB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746CsO2016661
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OUVg9vrFugGs+v9yLd78sDQiMiRQvwaD8+A3G6PgU7o=; b=oQ8AbZd5m97lCZbo
	e5MlgkZeuahNYhWWp1KFax8Ko1oQqCvvOD6zjgXdDwVQ0nTGhLc2Y8SV6n0AxlYg
	CHs8LgBkV4jIOECKjPb9y9wJ/4X7cnOIHXHSOcglS52tdErLWMmKYD9nscQPLCsZ
	vgtpDBNCJOMR90ifN9kesHrrKwCQWEJtiebGQUqReSIr6fM6CN4IR+t1a4XiHr6w
	s19x25294XZzB6Myq4TGstQQJ3O2HcEDAYlvhSadLdAXPSgu0kJyLP89wDsuiM9G
	igF465dLk5uOEr7po70RyI2K494+T+OkixnqfA13J3AnfhIUFB6q+aBrdgCYPLiH
	X7ULGg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj5h1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so25210265ad.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619639; x=1797224439; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUVg9vrFugGs+v9yLd78sDQiMiRQvwaD8+A3G6PgU7o=;
        b=iRtBGvXBKsdmK6SkaPt/5nZTRCtcvOF4au64dG2nta06OC3gV+sLREFW62Iqaltx1v
         gvFsj1F4xShJQ3xKCnrovV2tiW71nNknLPmuQTahLlv5fA4OQRUxGVaR0U/wip/kjju3
         1baKRDAe0X5yJOnkurTT5oVND5Go3PfolLoLIgGAjcqpXk5+jXDbDlcMGdNfCAkm8nQ6
         7uMUHjdGO1hjIHB4SWh8+f3nfd1njzK/J0SfB1aEdJgwBzgOmGhomgCAUc0Q46SSdZAJ
         pBYpUeY1ruoAAwR4qV2mlO9hLtzq5z3an669MXYP10XagehdXs1pdduyw32w85r6tu/Q
         2RVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619639; x=1797224439;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUVg9vrFugGs+v9yLd78sDQiMiRQvwaD8+A3G6PgU7o=;
        b=dU8vHVX7FVCJekniM9Fer6uW0UqhNTEUgIR4Z87iiH5tHLr/7qU7iWhzubfEtVdJ8z
         lmd2vzop7zUiwNjkVtCIHicCrNFvqv2rc+dVkIyb+p6lfePSsaZD80JkRA4nP9v3asv/
         svtyo2rTbnGMLqwrLqNzmH+GvuqJ3prKxoVL+rpyN6F44sfhUDEJQhnEEwb4OcQPqjb4
         hfJLabwHmC5mDFgWOjAUddhwieBQc3PUDnx9OonxxMRwRH6sOkLL7lCvaHR5MFs7xhF4
         CyWF/0fLKHFSA+7IGJEZC6cSYO7rx6CgfX4vzotGI9Njt7whRaxU7DPrxlim2XaCQYmL
         t1fA==
X-Forwarded-Encrypted: i=1; AL+hErFc92HKYgaRbssoOs21tyECU0fiyBw70CrEbSGzzaJCe6x2l3ZrtwrrmhIXCxiD4O/0M7F4ByKwZNwe@vger.kernel.org
X-Gm-Message-State: AB4q+uGIj0XupFtXrx1Dce5csPF5WmUi3Z3QKj/JhT+rAzIW4ii2dRah
	jIRBsVJQ+OHZeS1ZW3Ua0FfLR+/zVun9c0qSxAoLoKVjzoPIVkuPSTkCwT5BaiwgQ7ugPw9vxY1
	sfBiUFXKCUxbnSzQ5yg/dk0tGKwE1VmkHmqlyUInyFsWgH+cukmZ6NzTfZ76TURdr
X-Gm-Gg: AZFdTZdPffGcLhyAlTrLNCH3/HnDfALftrSQoNng0lKF1LbVtQZ8C2WyY1lLYmxtWs4
	zQFC10SfQ3+xPmrH11MIXu1cFvWld14hC5X3LSlF/Fj2cM35ifcSzIj1iThMKMY5GHbuZFnwI1K
	Vc/NNIiAmsId0EA3ojJWwxRZBVsGdRio6ot4dEFbrwDCxlDgcFb7LSczW+xQqZ0COwIbbIyJd8X
	5xPTBZGuV7OdWdylyAdMs3U4WiBca2htXYAl720pqWPlcQj8Af9Ch6E2020pU7Zewsb/O/pSXVQ
	Qm2YzhQCUtvs3p+mU3to+8BPQLUESqVVdaxoVlxbUbpYJFYDIU2U3rWtaXEavw/JBBVWg5s0qmw
	ofElFhp9UuRW3Kw+AJfkdSBAvfGHB0f7ZW5Cr0zIDyi1Z6+o1fduiSUbP4Op/BA07/gxQV6V4az
	sO2TUIiIkqfBhheZUSI0Zu2dWnmBpx
X-Received: by 2002:a17:90b:2ccb:b0:3ab:1481:69e5 with SMTP id 98e67ed59e1d1-3b5e0659504mr9119511a91.11.1796619637836;
        Sun, 06 Dec 2026 21:00:37 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3ab:1481:69e5 with SMTP id 98e67ed59e1d1-3b5e0659504mr9119479a91.11.1796619637281;
        Sun, 06 Dec 2026 21:00:37 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5518esm324415b3a.5.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:22 +0100
Subject: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11288;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=EJfPCE+CftED+vWu4lnlnCEOesmMYDFuOIddTntoCDA=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1tRauQpzRif49IBsJ70TtiCDsavqxd8gnJ1
 tdbY6Y/1VKJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bQAKCRDBN2bmhouD
 164RD/9x1n5At1RIKtZXznTFvBKeBwxcX5khef85UOGXOdS/XtC+q56ag45beIdxYQb3AiO0gZ8
 qFDnVnLTkbUe8gYPNmUu+xvvPsOgNSpYe1M5mK//DzXW1qlkVuv27R6AHUdA+thsB41BYOlGoq/
 BQGLaZfaRyiV45rUpbnsM7cU0Nia65ip5CNSCCfWadu2mKCK69hBpEEcMMauG6PWvAoSTUdUKoj
 uwqbX5iQOtZlsNumU9vBVUSH4UbXOEzZFDK8nFkIOPpX2f9gmwlH3YV8oEgXe5ujWzfPiNaJUcn
 2uUqx9WmELsfe9o+StlB/KiVMP5/NYpnR9knDBww4qY7pxqcWSLcsS6LcXxL+UHteJAX8vpmmMR
 rSf4uRrL0TwnUazQj6P6YNL21tsSA/+8az+9fUl7mqaxzZvsSms9YfF09dktCQS6WphD0SQ0ppJ
 MkUgrSlK2o0smDDxrPo49udYvJaQwfEvPU/hVGXKcUc10CUs3dXPmiNRsNWTh0Xsj3hHcETIY/E
 SsIHD1pyZ6NtvMndPcTGSdpnJcN2IWIIstXU2hbER8NM8cuakjmRripRKtb3sNi1G+/efNL4Kv0
 nXgQF5nxlM1IeKixKbkWPNCTWvwFg58TVDjLGBbpV5eVEC1WzeE9n0Q6iT/i3edzXAFgDDIYgbq
 INAnq2xXvHiSQ7g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXziNGxDl9EGun
 k4PKvtGtyaPa5Y+bw8rJt8SxdHL+b3lHtoKOFhJ5c8gO+/UL5DpPrjlhxSlcyGTk1+tGSGf4dn3
 2K8dupOlzGiF1aRjuKuo9e95c3A+6T4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX5ExSlsg4vaoX
 NtB+B0rwSQa+lwayjRz15av5wnmTKldmQLh6OxG1gJnEpieDLGsbwuHdzCQYXJyrCnUdJjUAgfE
 mdmYhPOG+oWgMWNSVwsf9DMacOPWWERC3h2Ey8xNgRxXfZ5BMuLOLb1FruuvwQAvSkt1PyqBPEZ
 U6FIYvv600Llg0Ou69WBpv6UnaVXdiMvdPsr7dBkdKylnmxSyjaCiwfRoLjqpC/k0cbK1bp/xoX
 tMEMlkzA8nscHTWbnzsnARDAvHnVVis2T/TbaB34BHASS9r1RRDdysk7J2fHkTA2a25/1TfnDh+
 7dvhZqqCeKiR8MixVP66PYUvypEbShN97kHaLt/HJKaXeWb0Rf4tjV1VMn2ZaVqavfXUcK6b80N
 qIyf1VZ51t3GRb69H/ZSXAzCCkBIWA9DE2+6JOrqDWlMvL+GrrHgZH99lwJzQkWvt092WzQKnJW
 uaBTOjZ1/vqWiGT7yEA==
X-Proofpoint-ORIG-GUID: ZizxU3xecAydi-qk7PNqVXFvvxjUsfCB
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b163d77 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-Q3z08osohDi-if3-OoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: ZizxU3xecAydi-qk7PNqVXFvvxjUsfCB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
additional INTR registers.  The device clocks look different comparing
to last variant of HDMI from MSM8998.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  8 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  | 15 ++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |  3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |  3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    | 32 ++++++++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  4 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 91 +++++++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h                      |  5 ++
 8 files changed, 152 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
index b93d32888972..c95cf4e38c12 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
@@ -294,6 +294,14 @@ static const struct dpu_intf_cfg eliza_intf[] = {
 		.prog_fetch_lines_worst_case = 24,
 		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 30),
 		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 31),
+	}, {
+		.name = "intf_11", .id = INTF_11,
+		.base = 0x3f000, .len = 0x4bc,
+		.type = INTF_HDMI,
+		.controller_id = MSM_HDMI_CONTROLLER_0,
+		.prog_fetch_lines_worst_case = 24,
+		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 14),
+		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 15),
 	}
 };
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..f6d1f944f4ba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
+	[MDP_INTF11_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
+		MDP_INTF_REV_7xxx_INTR_EN(11),
+		MDP_INTF_REV_7xxx_INTR_STATUS(11)
+	},
 };
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..231809607be1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,9 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
+	MDP_INTF11_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..bdcc0caa4e4f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,9 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
+	INTF_11,
 	INTF_MAX
 };
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index ca3966b17a53..2bf25e7ea29e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -234,6 +234,16 @@ static const struct hdmi_platform_config hdmi_tx_8974_config = {
 	.pwr_clk_cnt = ARRAY_SIZE(pwr_clk_names_8x74),
 };
 
+static const char * const pwr_reg_names_eliza[] = {"core-vdda", "core-vcc", "vddio"};
+static const char * const pwr_clk_names_eliza[] = {"iface", "core"};
+
+static const struct hdmi_platform_config hdmi_tx_eliza_config = {
+	.pwr_reg_names = pwr_reg_names_eliza,
+	.pwr_reg_cnt = ARRAY_SIZE(pwr_reg_names_eliza),
+	.pwr_clk_names = pwr_clk_names_eliza,
+	.pwr_clk_cnt = ARRAY_SIZE(pwr_clk_names_eliza),
+};
+
 static int msm_hdmi_bind(struct device *dev, struct device *master, void *data)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
@@ -358,6 +368,27 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	hdmi->phy_iface_clk = devm_clk_get_optional(dev, "phy_iface");
+	if (IS_ERR(hdmi->phy_iface_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->phy_iface_clk),
+				    "failed to get phy iface clock\n");
+		goto err_put_bridge;
+	}
+
+	hdmi->pixel_src_clk = devm_clk_get_optional(dev, "pixel_src");
+	if (IS_ERR(hdmi->pixel_src_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->pixel_src_clk),
+				    "failed to get pixel src clock\n");
+		goto err_put_bridge;
+	}
+
+	hdmi->pll_clk = devm_clk_get_optional(dev, "pll");
+	if (IS_ERR(hdmi->pll_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->pll_clk),
+				    "failed to get pll clock\n");
+		goto err_put_bridge;
+	}
+
 	hdmi->hpd_gpiod = devm_gpiod_get_optional(dev, "hpd", GPIOD_IN);
 	/* This will catch e.g. -EPROBE_DEFER */
 	if (IS_ERR(hdmi->hpd_gpiod)) {
@@ -460,6 +491,7 @@ static int msm_hdmi_runtime_resume(struct device *dev)
 static DEFINE_RUNTIME_DEV_PM_OPS(msm_hdmi_pm_ops, msm_hdmi_runtime_suspend, msm_hdmi_runtime_resume, NULL);
 
 static const struct of_device_id msm_hdmi_dt_match[] = {
+	{ .compatible = "qcom,eliza-hdmi-tx", .data = &hdmi_tx_eliza_config },
 	{ .compatible = "qcom,hdmi-tx-8998", .data = &hdmi_tx_8974_config },
 	{ .compatible = "qcom,hdmi-tx-8996", .data = &hdmi_tx_8974_config },
 	{ .compatible = "qcom,hdmi-tx-8994", .data = &hdmi_tx_8974_config },
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 306b988bca72..2fa9bec455b4 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -52,6 +52,9 @@ struct hdmi {
 	struct regulator_bulk_data *pwr_regs;
 	struct clk_bulk_data *pwr_clks;
 	struct clk *extp_clk;
+	struct clk *phy_iface_clk;
+	struct clk *pixel_src_clk;
+	struct clk *pll_clk;
 
 	struct gpio_desc *hpd_gpiod;
 
@@ -171,6 +174,7 @@ struct hdmi_phy {
 	struct platform_device *pdev;
 	void __iomem *mmio;
 	struct hdmi_phy_cfg *cfg;
+	void *pll;
 	const struct hdmi_phy_funcs *funcs;
 	struct regulator_bulk_data *regs;
 	struct clk **clks;
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 655ca0598eea..e3dae928b955 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,6 +14,18 @@
 #include "msm_kms.h"
 #include "hdmi.h"
 
+static void msm_hdmi_clk_reparent(struct hdmi *hdmi)
+{
+	int ret;
+
+	if (hdmi->pixel_src_clk && hdmi->pll_clk) {
+		ret = clk_set_parent(hdmi->pixel_src_clk, hdmi->pll_clk);
+		if (ret)
+			DRM_DEV_ERROR(hdmi->dev->dev, "failed to set reparent pixel src clock rate: %d\n",
+				      ret);
+	}
+}
+
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
 {
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
@@ -29,18 +41,39 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
+	msm_hdmi_clk_reparent(hdmi);
 	if (hdmi->extp_clk) {
+		/*
+		 * Set rate to hdmi->pixclock: PCLK_CLK_SRC and PCLK_CLK
+		 * Set rate to hdmi->pixclock/2: INTF_CLK and PCLK_DIV_CLK_SRC
+		 * Set rate to hdmi->pixclock: HDMI PHY PLL
+		 */
 		DBG("pixclock: %lu", hdmi->pixclock);
 
 		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
 		if (ret)
 			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
 
+		ret = clk_set_rate(hdmi->pixel_src_clk, hdmi->pixclock);
+		if (ret)
+			DRM_DEV_ERROR(dev->dev, "failed to set pixel src clk rate: %d\n", ret);
+
+		ret = clk_set_rate(hdmi->phy_iface_clk, hdmi->pixclock / 2);
+		if (ret)
+			DRM_DEV_ERROR(dev->dev, "failed to set pixel iface clk rate: %d\n", ret);
+
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
 			return ret;
 		}
+
+		ret = clk_prepare_enable(hdmi->phy_iface_clk);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to enable phy iface clk: %d\n", ret);
+			clk_disable_unprepare(hdmi->extp_clk);
+			return ret;
+		}
 	}
 
 	return 0;
@@ -65,6 +98,7 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
 	if (hdmi->extp_clk) {
+		clk_disable_unprepare(hdmi->phy_iface_clk);
 		clk_disable_unprepare(hdmi->extp_clk);
 		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
 	}
@@ -467,21 +501,60 @@ static enum drm_mode_status msm_hdmi_bridge_tmds_char_rate_valid(const struct dr
 	 * mdp4/dtv stuff where pixel clk is assigned to mdp/encoder
 	 * instead):
 	 */
-	if (kms->funcs->round_pixclk)
+	if (kms->funcs->round_pixclk) {
 		actual = kms->funcs->round_pixclk(kms,
 						  tmds_rate,
 						  hdmi_bridge->hdmi->encoder);
-	else if (hdmi->extp_clk)
-		actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
-	else
-		actual = tmds_rate;
+		DBG("requested=%lld, actual=%ld", tmds_rate, actual);
 
-	DBG("requested=%lld, actual=%ld", tmds_rate, actual);
+		if (actual != tmds_rate)
+			return MODE_CLOCK_RANGE;
+		return MODE_OK;
+	} else if (!dev_pm_opp_get_opp_count(&hdmi->pdev->dev)) {
+		if (hdmi->extp_clk)
+			actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
+		else
+			actual = tmds_rate;
+
+		if (actual != tmds_rate)
+			return MODE_CLOCK_RANGE;
+		return MODE_OK;
+	} else {
+		struct dev_pm_opp *opp;
+		unsigned long pclk_rate = tmds_rate;
+
+		if (mode->clock > 600000)
+			return MODE_CLOCK_HIGH;
+
+		opp = dev_pm_opp_find_freq_ceil(&hdmi->pdev->dev, &pclk_rate);
+		if (!IS_ERR(opp)) {
+			dev_pm_opp_put(opp);
+		} else if (PTR_ERR(opp) == -ERANGE) {
+			/*
+			 * An empty table is created by devm_pm_opp_set_clkname() even
+			 * if there is none. Thus find_freq_ceil will still return
+			 * -ERANGE in such case.
+			 */
+			return MODE_CLOCK_RANGE;
+		} else {
+			return MODE_ERROR;
+		}
+
+		/*
+		 * Don't round rate when pixclock is not properly parented or
+		 * PHY block is off, because it would return useless rate.
+		 */
+		if (hdmi->power_on && hdmi->extp_clk)
+			actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
+		else
+			actual = tmds_rate;
+
+		/* 174499999 Hz for 174500000 Hz is fine */
+		if ((actual >= tmds_rate - 1) && (actual <= tmds_rate + 1))
+			return MODE_OK;
 
-	if (actual != tmds_rate)
 		return MODE_CLOCK_RANGE;
-
-	return 0;
+	}
 }
 
 static const struct drm_bridge_funcs msm_hdmi_bridge_funcs = {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..75c7389b8efe 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -67,6 +67,11 @@ enum msm_dsi_controller {
 	MSM_DSI_CONTROLLER_COUNT,
 };
 
+enum msm_hdmi_controller {
+	MSM_HDMI_CONTROLLER_0,
+	MSM_HDMI_CONTROLLER_COUNT,
+};
+
 #define MSM_GPU_MAX_RINGS 4
 
 struct msm_drm_private {

-- 
2.53.0

