Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861835;
	b=J7iBeLHeIBnwvFYHmhQArJYFcPLcV9BS82XR4URHQ7VcRIpnK/2+CYjg1AHK79ansULk
	 r5obJVx0UMoHIf6R+v1z2d83PFlTuNFqtho7SWQr/E/He1OfPyGvUGqIq3FuF+dL7akmR
	 4Vb/qwZX5UoNhyNsbhgwxMC4lB9LYmEAwClACHTS60EVDoJnjd0tIh2UEbmB8BF7c+dx2
	 AC47dQ13seiy5sH1aJ5zbdwY2jCsT/B0vrH/+DmVyPnc1cP1Gkvbvjzd5pqSn//ZFVBrL
	 9NqA1GrW0BeMFs69hwpFMbNlQ0witRsOcJP6uZCMPBHM1FdKUs6zNiIOrUBuwND7vuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=;
	b=2j6iHSUuVa0G+31vVBMqf99ImUI4rGGFMgkloQYfTOAtba0AyLBj3NuDI7qQCds/WM18
	 GrmVJjyildxoVhalZTlCqR2zHQPATMzx2FZQe9X2SFYWeV+VkkUvHPZc4/cwBB1srzYUK
	 vFQmc+n0/sWDTkd70FySjkHFmFX76NdXjMXjmAg8+XpWz2eYGc3e5zp5ufbe7MqmkhDkI
	 E5CyvMk5XAEtibaCJzo9Sk0zo8/Ie3tlNL8gzQi7AAqVsGUzjCPeHtyAYAf5IHRlD36OF
	 +byPkrQovzWAWneJf3b9NW8/DaIOaDOipSqSBeYnu+4HzpAarPXwmdL9eby+P/0EGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fLo5y4+b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8kRK38j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34FB606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34FB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fLo5y4+b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8kRK38j
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAus2349937
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=; b=fLo5y4+b4OTMvEcR
	2Ef6t0yCdW1SQPAxf5KXKW6zzktoRkejCezMvvtN4ANsyPG/dEqII/oIzRdh5mM4
	0cYp6+EON9SBpzQ4dsqAXpu8yp0CwzbLpMV8HDxhwz0zwaD+WC4bMYan5vZ81jKh
	Y+7y4N6V7PYMxJYiOyMLfjgM8qRO01YgLBOsLyMyM6I8SQ4jT9ecwe3TWiS+r0pY
	F+TYJwoy27zHu19OVcaQXoWS5EB2WMAPOz+/3nTthf+xzHcqf5SIb9C9qfyYGevy
	iIME8kaurigEEEHRwbtt2VqYXRR8izFhI4cj2k2dhsftr7qrXpK8syX7SQ1Oa/vE
	uYvo5Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9f0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a36f9f1813so70658241.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=;
        b=L8kRK38jERbwG2b0tyrUHa3ai5FLjQ42kWKDeeKRMBrBprsj86mhB+SDMfLLFPfdkD
         j0hEo1T9evN7O/O0OXWwwDw9V+sh8URBsuiAcAAGhKldj8DI/UATBpADNP9WeAgC0xE5
         BHDHZmT3jeyj8JnC/TdqfC8Ux9bDYpl1J5J7dsGAWPByfbepKbZmxnL8g15pIkG7bX6d
         68YhOOO88JNrPMJurpsX6hJaSjVDaJkgZ9kpP+th1BmgxRONgH3nb31mTdCeWd8H3NyQ
         +0uTH1r0CavCkAy/cUCiskPKZ5W+DyWioJnH2CZqDY7QRIIeG9XXeQKRpeQmwMNbmbeJ
         f6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861833; x=1798466633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=;
        b=Q5B2JswvvvNdd39FI9oeH6U+lWjHX0b4dacd45vldw5evNUIOplHyaoXnJ0bihAH/K
         y7iBbSBpRrpZO46mBeRr7AjHenWm4y/eNNLqDm0K2KxEe7AY66KSQva0TuJwZ5obq47m
         hEJuMhqGXnp9E8tKpirnqXkXacWxZf6QixF/qHwh78askqV44wPc+auAmuWHvenhWimr
         sXMKgoYw6fs2ExFBZ+1nxe8fDtBt101MoYEBsILRLwmzn6n7DlJ12H+vPQbV+MTXE0TO
         2u1C9MsrVTP8RpOKYmMSkrY7eeutNrzIwDi8ftXx7jKUmK9/KbmcdGkjz9nd+Wt0U20l
         Nnjw==
X-Forwarded-Encrypted: i=1; AL+hErHQgSADGMaeVBiUB8hOoP1+58ZVs2G8R8uBgej9oe86k9e+7slEhGiFFh63Dt9pnzC/MNq9ORqrmQWm@vger.kernel.org
X-Gm-Message-State: AB4q+uEaw/tKEpe2vXABta4ppf5jCBpuPQbPKcds4jYJhanS6qnccd2+
	1YOjPpgSQRrqs8U7v2b7d1w/t54X0c/AxBcBAjke2DqhnTRvYVdYWsAxPkrP2qC75QvErmCw9AK
	sOS1MVg5FYikSaVauURUOCEbUxdQ93aQmaf3W/77p2jGlcbH2pfZJhYgE5Dg0TuEd
X-Gm-Gg: AZFdTZeEk19YwMOF6CkEoBisjzEeFQGzpeA9VnAVSoM50JPbbrEwDqRVtXxxj2o+rAj
	cxVrZhfA7PEIz1JV0nbKqEfKZJI7mM9nYgw8/Df9AEZ1pfVrLLh99NsxFyG68PDdco/q/P7Pgt8
	1gaKyKDUZzi8l9/u587s1nrfcoC+o+BfMzcHOKUe4fAiv1F/E0sfsbNCwTXp47IeCfDppnLOWdH
	8BtQm3qykwebQdBq7vBQDOyWlYd+sv2BMuk7ehoDG+8MnNkWLEtbvNdB9BNmq1hwF7tWa9kkTWO
	QyPFvHKvCNiR5fO/ug1NmPqQ42R5B3tIMS1PwPcn2RBfzywrI6/gdDCzqnE7oQt1+haWt37Ykus
	ymvdTAuV8iMy/yWMjrVOUAbqAdBjga2TlJCPNh97VR6i+MFY5z7JNjzIR9U9QPgFB3sxbxIFHPB
	LiM8utAQ==
X-Received: by 2002:a05:6102:2c0d:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7dd908759bcmr1561786137.17.1797861832648;
        Mon, 21 Dec 2026 06:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:2c0d:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7dd908759bcmr1561707137.17.1797861831919;
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm1517356a12.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:31 +0100
Subject: [PATCH v3 6/9] drm/msm/hdmi: Add HDMI for Eliza SoC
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-6-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9811;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h+FS0ol4NeCNy72tYla05z2dy0/kruj5UTMXstfozHg=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHCP0j4nLHNzBUDmHaOsBmhQnfTdwSmNMhAV
 rmfeiylcSSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwgAKCRDBN2bmhouD
 15bDEACYHfKLBef1IATi1nryO7VGuCRefnBNAqAhU/nThL6j4aoLckxXldrMcVb3ObKDkY+IPDn
 la4qkXEg/inyHnYvp6SN8khKMm5Jsb2vF3Kl2/1Bqn1CWSYgk85/My3eRp7Auo49rGyAhDQG4+t
 /dftwquCi5lBqtsr3pgGCFFLGpOlSlZI74JCTljawQSGC3VXVntqHzAHnyrGzqlFMiqNWSHdmYd
 /yh1/MsnUk3TnxSpbWnBisUwQhcgQdg6R/jPmjGX1SFvgC2TMvu6Nab/hdecEBYZO0AT1TOfhJL
 jshAzOL0oDWDadtBbA57kvbZNbcicVpznMR9vBcTxSNw1YFmm/QH2R0Ba2vOsHNMYQiDltXhMHS
 GM4yAzpS5QenDQGCJzAAIJiyeHAjb0iJ7vFl2ieXy6h2MFjo8kMDEauaiygRZTEMng0W99cO9RJ
 84YEyV2EPL+hRRJwcYcAIHzTaOfoAKgJia7W6qyyy7G87vrBnUC/qKJnLVQbxS8m0sdiNo8Uu3s
 QtkmDOYW838mePc1acw7FIRnWnHdyzAIuPWpyUpwyx46mpTuveoY9v1uIeEPJusi/aBpo+HxbWB
 ZEeB2IzfXLgpZhfBE6NraudRVIB6XIHSbXcEYNu7GYS7G+g+lVwKSUe3u/QsbSkc9Bm3NPx+P6n
 EQu60xiDhqxPMqg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2Wn900Jwcx2q
 IgramWFBpNsGrJOCT41S3mVP/AGYgAyQHyjnOIJkiztyM7WJDGYKDGSikKldynOg30dVLugbJDe
 myaF0UnS6iFUqL0BOOpeJ6Enm4ghcp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+TFu3ohzjl+j
 4nDLx7FeUpAcNivhCLCrG5om9bAkuGfiC+heKNuG7CgypGRxleUFH5Do3FSNNlqNIecfENhwX9Y
 H3wXn0ARCnytDk7DWXHCFaGD4K/yzWhCW4nhUxVwcgZrUKfeV7OqBsgghc0T/VM4l51Xgr4/zUS
 6wYtRKnCoQJT9qZ8C/ep7MNcXJDLoMBJIigtG71qkFshtfX0Q38JMiwTlv30e5i+P/83jmSd4Km
 hk899WfZBxoalsVlMI93QXVhW7lvTErjFy3pIDSsVMcX+cvVaxv1EJEkZHiNUtFLGKFVadI/yjj
 wP3NzWjnKKrMFdy10tRlpPRsQhnqSU3hedmzAg7Sz/Ws0TzybPPs/XY2AdZzApLSHsDoxAAYwWe
 vwee03tERcfsvgPFQtddaGMT12bMpF02oIq9Yk+wk0kxMr56Q+Sh9YT/rwH6ONNjpahFZVaoG8D
 VutKEdQJFvvgUkqml7g==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=BtJ9Z53942rY7a-GNPMA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 1PG1Iiqo-u8xukef7xEv-FT2TozeXeZm
X-Proofpoint-GUID: 1PG1Iiqo-u8xukef7xEv-FT2TozeXeZm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
additional INTR registers.  The device clocks look different comparing
to last variant of HDMI from MSM8998 and it is the first case of using
OPP table.  Note that TMDS clock rounding might not produce exact TMDS
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  8 ++
 drivers/gpu/drm/msm/hdmi/hdmi.c                    | 32 ++++++++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  3 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 92 +++++++++++++++++++---
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  1 +
 drivers/gpu/drm/msm/msm_drv.h                      |  5 ++
 6 files changed, 132 insertions(+), 9 deletions(-)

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
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 45815d59189b..51d7a08e6c8e 100644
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
index 306b988bca72..95348eb21256 100644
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
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index ac60afdad2e2..ee944b0b2ed8 100644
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
@@ -29,7 +41,13 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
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
@@ -38,15 +56,29 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 			return ret;
 		}
 
+		ret = clk_set_rate(hdmi->pixel_src_clk, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set pixel src clk rate: %d\n", ret);
+			goto err_pm_opp;
+		}
+
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
 			goto err_pm_opp;
 		}
+
+		ret = clk_prepare_enable(hdmi->phy_iface_clk);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to enable phy iface clk: %d\n", ret);
+			goto err_clk_unprepare;
+		}
 	}
 
 	return 0;
 
+err_clk_unprepare:
+	clk_disable_unprepare(hdmi->extp_clk);
 err_pm_opp:
 	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
 
@@ -72,6 +104,7 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
 	if (hdmi->extp_clk) {
+		clk_disable_unprepare(hdmi->phy_iface_clk);
 		clk_disable_unprepare(hdmi->extp_clk);
 		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
 	}
@@ -467,21 +500,62 @@ static enum drm_mode_status msm_hdmi_bridge_tmds_char_rate_valid(const struct dr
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
+	} else if (dev_pm_opp_get_opp_count(&hdmi->pdev->dev) <= 0) {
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
+		scoped_guard(mutex, &hdmi->state_mutex) {
+			if (hdmi->power_on && hdmi->extp_clk)
+				actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
+			else
+				actual = tmds_rate;
+		}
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
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index 9a91151d7e4e..416df0c11f0b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -191,6 +191,7 @@ static int msm_hdmi_phy_probe(struct platform_device *pdev)
 		return ret;
 
 	pm_runtime_enable(&pdev->dev);
+	platform_set_drvdata(pdev, phy);
 
 	ret = msm_hdmi_phy_resource_enable(phy);
 	if (ret)
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..63707e6bb90e 100644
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

