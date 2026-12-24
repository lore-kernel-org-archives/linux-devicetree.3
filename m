Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091996;
	b=xTz2jPM8svusA1jcPi3UgtlXk5cyqgPDYBSX/kAGECNcPJdTZYj7JMEg2BcLqW3nFkUf
	 r+d24lyfimTy2vXrEyZyt1AXxU74xY+r3EYE2fnkCWf3XKobGnztC179KI6VQwWUJKD5E
	 r1DafXPIW9kFVMo7EmUnkL5yclRUk1n7Xuh3AHhNvvtCWgnxFT7UbTgyBJDBTCRjn9T7F
	 I4Y7A9dM/MY9zNPW937z5q9vmsXiAjjyySqDAZm3xXIHv57ytjus6AwC+52i16caES3Fu
	 1GcE5KKMjjHlBeiSJUB9wFIok6Ux5dKC++jexuxG0OLrgXG9Gz7KqlJGOJ8UzD8VnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
	b=AzFU+AchflOU+w/MxsXYFNFoHPwzZKSBVjieKYFvFxdrdFqkHdLsOGszquIwrkB8TtA5
	 liBVTekMhasiG9FAxGO29Lfv8vdWUnGrxZXAk314uDJxnU+4xBgjqYh8QLC94J/ofQKmy
	 Cpc/VUwh6aTRFms99bmyiC2GjGOg7yogYWJwOvks/M0bItl3h8nTjIUHmhNCE+fgc60IP
	 LDr8HSbSrJzQgS9Hyaoggini1iLmgdriClLjrnacoXYpDhQVvy9DVkSEuLLMdg7UrNmKT
	 digojlFinodlBiPalw414Xyapq2FGOHdr7vjHfFMhyHSB9WgC8dJn0EKYnwRO/Ab+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cWg+zWbu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4C5606A336
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cWg+zWbu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SeJr3860329
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=; b=pkb1P9QSz74JnkB5
	IV+CBzUOvgZ5IHaUsAURaf8hfv6yakZ3VoE9Yr7r5yeUC7ewK4hWzqnHmdEVmFm3
	JjjIakLr5AvjAItZbG+J+cAmYR06MOhC8xa3BPU97qhZJiclZ5FUGRIT07an/xwC
	Esd898BZavJh2wUZaGCT55f2k/aULfKEH6lQK+3zwCOOBpuk6doJSA3VqjQtlKcV
	DUjP7WwAkIKBTt9dTAlmwYccrnqlqQ09GFZDsuFlihDTTYaYluwVOlw+EMymmspH
	54BcCWcT0DlTHzV+kxIF2ael9HJm3Cle60QQbsbFPjV7QI0+0xij4QlhieGk7Ckq
	UcBfFg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hffs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:59:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so2021148b3a.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 21:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091994; x=1798696794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=cWg+zWbuypEOUbv9fYQPwYvgBo/Lf9Kt3Wlyokaf1zYRWqWdQ7S1GwaHkxyPFHYUyq
         xpXfRD90eN8LF6INJV5dXAAAmP/l6FOEZQCpNHF8VY1qEvnldBdA4tlFWM7r5nWfKlu+
         fqelFZJGH3YA0ufcqPsPPTzxVHOsgk7/jVD3zDjUsCup7O/HbFvydcQBH/HyV4lYOJOm
         +kYccD+i5+MA82ZFJgJPtYFGx0DUW794nP5BOdScnE3V8Be1xAk3PPaSlr/nHRJVWu1i
         nNJmTPCAYm7p8K7rDoAW1ir8gCE/2DNYzAP2jjm9Vre78yIQEAcsq3VnQg9kx1jQQcWs
         H2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091994; x=1798696794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=j9o+y7yuEiyd+OcvAZPOTbe73l9+5aqsaSyvwzI1e1TJo7AsKP3Y0slyVv0KlbfP9/
         d009rVGFKs7d5ZlgsyA18dKa9kfBRSedB8uIhR649DZcJnC0BsiB6H2lB6x0JgvYZqXn
         xZwtSWVINd7vK7axqlJOItpcd+1Gsf5fqTxKHR/D2VVvjTHlURd2u5106UA46bTg+NUI
         VRWNkS2XcqZjZUvSQ+t+gzZJuYSCjOFOwyI9eJpAE5TlnStCskvaflJH5HgjjlG+EmTo
         vitm5ZuTgf8irIhvXDPstaGCZwj9gduJHYiw8A1U7MSNz7YR5oE9yifKF/69kLVxw7Il
         AC3A==
X-Forwarded-Encrypted: i=1; AL+hErFL187wExgMK+rPcYrJcq8XDv5tjxFWQPsL/5WTpbtArJvZiKYZs1T2b3eMqM4FEdiyPq/jsyn4NYug@vger.kernel.org
X-Gm-Message-State: AB4q+uH8n57bSFICISzun9z0BrAAIQ5axStYkp333CrRB3XLrATVH6EE
	TUM3wnpAyJxim0uE1DyiSmp8M7zdOltIOX2wsL3VE7NdpsMQw5Iw72veIdGUbwABpL1ZdfuIqCT
	LalIjWEa3K+uu+Hj91LisTysy/oz899jCABJeZ3I6KNy+ET6LO54XSB6lBSAEv/A4
X-Gm-Gg: AZFdTZfx4E228Gz2ylzAemmaJvzh/ogbXZUKww1RIGZ1FY7wbvgxV8bL1WjWBS2Idq3
	D9ACcLeJi3boPqEjwEARDi9O3FsdEhO6o1fsL7FPOeKRhV4HOR174JCMF+Ou5C3cMF5J4g38j66
	50sdM2F9j1Hi2D1tE9AhHrt8YNrbFXS9bxYwImt7l3wJNyM720u3kGElUdewJA47LUis2Xp6nah
	+3bAEGYI48sau+dyYpr2Mbqi8YjgfYSjNahpXA2fcpUNyEMTZRIb3+y3vjc2+Q9aAeFRyMIjGNa
	/hJPkjeFmHHhMb6CAF/0Fli8Eo8p+LjryRs+5tTaLJ7RqcheyQIqjYehjA3Hqkv49NZfgQEDTtH
	utRudVqQqr48oV2LdHvevabPG33RFppqBvWXVdq3pe6rTkktymFZTiJLVKZFf0xSYU0om80IXuE
	JpaTx6I245R63elXCX2zM=
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198145b3a.50.1798091993588;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198127b3a.50.1798091993138;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:14 +0530
Subject: [PATCH v4 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=3125;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=qs2rmaNvH655UI6gF3Ri2Sgb2R6IOZfAmg7n+9sJqAo=;
 b=vWU7DUl0bEa2Yw3RSPnsnXR6bwzryYiogbQ+/G34J9v5+qLJAFCdrS8ZOyUTwn9DjbVXj2jMV
 VyVoqElM1M8BeOHXikCtRjRhE1zB1j17DRKNy5NShpXKNEQP3cT+JVN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX65iWebs8eGFy
 02Gl+GP4+cMigbHRgS8VuymdN5a/yV0eTT0KKRPEV9pFqZy/GDpFOTLAtUQeFC02rEzjVZnh3Hk
 TJl1RLQmUjItNhdRBep4OGUurzb4YSejzF/bxsRlhWT5OhKo6ARtcYGKvKlZ0OdpAUONyffCPai
 je/aVmaqH9yOOtXgosED+/DA0TjW2VZS+M3iL7kLgZvy+RrGKTGNKGf68GVJXk0uysfBiGZ4YhD
 qmUkwmsvBCIjh5L/rvzBD4xAWRYnx8SDy0BFEPgXcYmYVrkOTGKuvfRFekQkZYg2CkmAoBm+gO3
 NzTV54Y6scdgG0A0Aoxes3JFJ6/kHHGQ26R9zuGc7Gw2HMj+wjlLYK08XSl1iXbxu0e8hXCbUCT
 Tgz9V2P8tOG5RNB0CMYY3xNiC8bmZcwzcphlXw+KXLbYB9++FhyyaLfTUo6+XOm/eJMOBOgcosh
 KwCRVGM2ucoMjEAtpCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4/js5XNNqerE
 vtdOeBJeh7DNHNDVi5YQrSlCg3Jl6i30pWjqdhPA890Utux05xbqXL/u6d0Hc14PcMHEZUU4oZu
 /1Y/KBkOCczzSI4FRqzSREE19ko7Qy4=
X-Proofpoint-GUID: T5Ckk_P68z2DzFoZYO3oLII7Gs4vBuWq
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb4da cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=toYrUcbckEjHTJYCA90A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: T5Ckk_P68z2DzFoZYO3oLII7Gs4vBuWq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 42 ++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index 75261de74b20..506c7d792dda 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -19,6 +19,7 @@
 #include "dcp_hfi.h"
 #include "dcp_hfi_priv.h"
 #include "dcp_drv.h"
+#include "dcp_crtc.h"
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
@@ -260,19 +261,57 @@ static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
 	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame = NULL;
+	u32 sequence_id = 0;
+	u64 timestamp_ns = 0;
+
+	if (pkt_info->payload_ptr &&
+	    pkt_info->payload_size >= sizeof(*frame)) {
+		frame = pkt_info->payload_ptr;
+		sequence_id = frame->bufferflip_index;
+		timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+			       frame->timestamp_lo;
+	}
+	if (scan_start)
+		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
+						 pkt_info->id & 0xFFFF,
+						 sequence_id, timestamp_ns);
+	else
+		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
+						    pkt_info->id & 0xFFFF,
+						    sequence_id, timestamp_ns);
+}
+
 /* Route asynchronous events and capability packets before flag handling. */
 static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
 				   const struct hfi_packet_info *pkt_info)
 {
 	switch (pkt_info->cmd) {
 	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		const struct hfi_display_vsync_data *vsync = NULL;
+		u64 timestamp_ns = 0;
+
+		if (pkt_info->payload_ptr &&
+		    pkt_info->payload_size >= sizeof(*vsync)) {
+			vsync = pkt_info->payload_ptr;
+			timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+				       vsync->timestamp_lo;
+		}
+		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
+				       timestamp_ns);
 		return true;
 	}
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, false);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:
@@ -960,6 +999,9 @@ int dcp_hfi_init(struct dcp_drv *drv,
 	struct dcp_hfi *hfi;
 	int i, ret;
 
+	if (!dma_dev)
+		return -ENODEV;
+
 	hfi = devm_kzalloc(&vdev->dev, sizeof(*hfi), GFP_KERNEL);
 	if (!hfi)
 		return -ENOMEM;

-- 
2.43.0

