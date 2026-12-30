Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611327;
	b=Kahw84Ts/LZbu3f9P1JzwS4YlVq8DNpKOX812V/gO0u/h/LKIAOASc+cY/eK5W7yMnQw
	 I1squcadQVosx5z07dxY3JT+54rpNfEsl6mywio9sF+xMj2vxJd3p2QMaRKFpkT+TB9Hh
	 sNaGKyoHcfpnGMAaa2swO2Hrr8WPU9+HlIOcqcCxgrQ3yJjxD7O+eVYx2EMLp8+6ZBZd9
	 kb4X2F8TLYnMoN6nM3l2gKXV18IoB1QJG5GNt1ipr4vKUv32PgUpaRi4YwfZLqqLZWi8Y
	 Pk85ovFHUQuw+GaHaovMVkECzjYGaKRj1c2m33KssO+q+JhTt0hz+Pj7UuSqnF5rpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
	b=qhEDzJNC5tov/AoN9gkfBA2+Brs2TikEsyFst4BU/kaBUCscKbflSG5Yu3PkyOomP0bX
	 lYwDG1deudG2YXfEQQxUyeL6I1PlcH5P9hY0WRRJCLRdUnSkDuHQUj1MQe0qdlEZZsFWO
	 5HPHaLD6NY20HFzlB3xwEzuzl6sEutYoj52s4Pq/y6EX0GUDweMJZ2q9RAlgsxwv6aln0
	 IfFxx36rxZQfL+ZUgdIgbdwDPi0hzGUBEofyGlh7RGepBu2EA2AsoV/fUhXasYjtmx81h
	 l4eN1WSSJHJfaspbXMc1Yr7C6eqztCqL/nYQLcbZxcs4FWwY9+iORUyDrhe44x6e9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TRj/gGeE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaUcx6Hk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E3A606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E3A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRj/gGeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaUcx6Hk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbB3V1552489
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=; b=TRj/gGeEveQdaxf1
	292czyGjbF2enLKthn44QzPnMm6z2glgYVZlCF9q32+Bco3cDeSsA3x9yaM8eU/Y
	WylagGuCjj27Tz4XWsbqmGKzXzsrtoaQl21yeS/VMaCPn8gE0vwb4UP1i95B10cX
	DHtJ59Ydt60KOjkQ+BLEELGob017NTbvxbQjfFfG7ajro+Yrihcpyf6NbUCgfO6S
	y6Ey2Cob/5jbjo0VWH9o/qXgYXE+Zzamybuu0+swhY++f+/w/QCNjLNo1vuJTwqK
	7PSoOJqeq0UppbSESkTr+LfeIVkd1UTlVveAE0Qo+9cN17bRaKWiSHmi+pr1SpCQ
	NwSToQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1mb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so5847106a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611325; x=1799216125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=EaUcx6HkcvRXdCFDp2ezcCyizeiKYVvoZM8614FMH8BOLOUWO2tRxwfTFqfIkgDXr8
         VIHVC1mVna30PPoHdsKFm9sSe8PFUwQnrq9U9csy3EHt4B2eImJQMlraWBC1ZaPRQTK/
         dZwCXiSHwzt6vjNrc/mVcSYVzYYGXZI2tqPhgVIytRxBVFbErC932EsuRy19+MPfbUfY
         Djld4BcdM1WywZTaJhRIG2Ka1EnM1K0kwiB0FeklUjBRZH1UfGcoREEUJ3ElBGkt+ziK
         YL6AlAKCe1Jc7XP/2bjzUIP/BiQrJsv9eUQmFm/szx5F/Ms5XlsNpolinztftzyZ4qvU
         V/MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611325; x=1799216125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=OJ0X5p/fSYUWmPkRaqwArYY/wxubeSVqtMY2M7K8l75V92+mE68qIGWuM4SZQmrvJm
         NemY7UX4bS1Sg6Qa49TNVTGIHDCC/u4bRb0AsDv7/7+r0H+qohnZiSmBjyx+WQgb7Zt0
         7f/OXfBxMKKZBsRsl+08/BH7yDOKAuTU1ilvBf684Tq1PKxw4jS4TvtMupcHhvXgFpnl
         Ft5ghR5DRgDYZHKHQY6GuJhU5U/26qQSYpSsITmUvgYNeLETGPEbb9UjzWy1rRdxjYvN
         6LR6uCImdbMuXVcsZWEKmSGH3z/FH5YG9qCSwEj+wjTWkR0eqwH6+ZmOfINaVEdJz+g/
         wW6g==
X-Forwarded-Encrypted: i=1; AL+hErFBpqtzW/0oynRsEhgc/PWb1Knjvopygm/lwxcV4k9x8wWlsaeXmkYaXJbtup/fxItcijClh36fb3aF@vger.kernel.org
X-Gm-Message-State: AB4q+uGKxSiUCdcX2TByYY/QHdS/Tc5YdN1AQxOpxAzO5632sJUjNncQ
	PlseCZh6kw+OxuXCOG6Zj2dwsk48zXHjSxYH8F6H+/0iUgN9isloWrxZweCdieDrsvwYCV7VzBo
	CnnajZ2919ntjE9tjpPl5vdQIoDHoDa2FlbRBbPeLWrL7kd/UWbJMhbEMzPPzgvj+
X-Gm-Gg: AZFdTZcBBe0djCFGLOE6IT/HTxWW8P2Ouj6K+Q8rsc5qdJ1GF6/vvAiw7CQT+IaQeck
	0Q+MVoRSsAJozgyPuasa8Y8J5q0z6Vu+ZHxis2wKi3P53v1lB7cC2lFqbdQax22aNgu7pekMLfl
	yJXSSDSmVmNZISGeDiVdTosIL0iPzm/ove4q4pkXYLbGsg3XcKNG1f/w66nS4KUP6spU4cp1DvY
	rg3nVm1mTMP4z//0AP8iq/7b2JBkfVHiUqu4tWSsXoKMJ2Mk8KUP5yvcEOr35CDnU68PUFJ3rex
	bqMhh/89/NKrhqAS2gfa6jYGJ15JmTJSmZqIstXUmd5Sf37SPXl+RvUp8Fkan+yWdlrDo0AuVsu
	9174WLA2pE7P58s4FKdL9Y7GVN/iyVjk8xNs8kj/nNPgFpebxdZ7/EgcpNNBAUek33Kh1Fn1B5Y
	pZMBj9gvPzby/8+bhNTf4=
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18176997a91.9.1798611325319;
        Tue, 29 Dec 2026 22:15:25 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18176974a91.9.1798611324807;
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:48 +0530
Subject: [PATCH v5 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=3977;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O9FZqj4a84klm1g9S/m5t7TszQ5ZIdTW2uOqb5/RiYg=;
 b=OghWXFsqzVokJv6ULmdyYosBKXDzNxCz+Xw60amruzZPi6cTeR2RtMqSyUuZDXeS3qqKM4Jq4
 zVB40xfwDcBDljF/cFgCR9svsVX+3FKh8SFIXGV82dgOc9lkrukJhSi
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: JzLSoAABZpxBxDvIa9sVDvmlBElyX33d
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a17e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qPt4B6ajvCSo5NWf_noA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7TX651X71rL7
 sRJVd0MSbz7nLRjbZ5Z4N52oRRZktkhkQPiSvas0PWmzilwc4Dc3d+hqs75CQPWjscfrNUXfIkk
 7zXmQzUeeRtA3hpMlN9sqhbnroh2DPI=
X-Proofpoint-ORIG-GUID: JzLSoAABZpxBxDvIa9sVDvmlBElyX33d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxUANiJv2Vbjh
 T7/fWFdqbmfQ56ZYlwas5DIzFiES1w2Y9ZE38TbqTQNfYQ2Gb9KKK/6URjWU6vXY6ackLaF5yMA
 yFEB8fv36cvc2EpwFKL/9VYspbykfxWpeyqn4O6hAyjuA4ofTgvKaz6iLlkPcdrFEmnDQt4n5Cj
 W8Jx/JbhME9b72JRxpVpaJEqmKlf495o3TNHFK68Q9EO1k0JTOqlSDdZrVsh0ptbHZtIMfDOlaO
 AAiGAa0VblYPQrMKhVl+FDQChyUxXHejy6WFtDSnPNVZ8nQXKWlKQlJVTpt1JBkGfvfV9QTJMl+
 xKz8YUYeOtJSm67MAOMPtJGzr1lqLrHdpqYdqdkfj3EdN2eDJIgFvxKtR3cT24ZNA3l4oD8gFzP
 WExsZTFBBCu3cPDzzCr7aAIeuY7J/IiciRgTcSmZ9beZBnzpGY01Jk7yOxayeYwcIngwWrmG0P+
 3zbCGnXICbkTWLKfsTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c     |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 49 ++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 55286ef2a8b1..527a73fb566a 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -708,6 +708,7 @@ static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
 	u32 session_id;
 	int ret;
 
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 	if (dcp_crtc_get_session(crtc, &session_id)) {
 		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
 						  HFI_MODE_DPMS_ON);
@@ -751,6 +752,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 
 	drm_crtc_vblank_off(crtc);
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index c33cb1e70828..9b976cfccffc 100644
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
@@ -287,19 +288,67 @@ static void dcp_hfi_mark_pipe_caps_received(struct dcp_hfi_caps_cache *cache,
 		complete(&cache->pipe_done);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame;
+	u32 sequence_id;
+	u64 timestamp_ns;
+
+	if (!pkt_info->payload_ptr ||
+	    pkt_info->payload_size < sizeof(*frame)) {
+		dev_warn_ratelimited(hfi->dev,
+				     "dropping malformed frame event cmd=0x%x size=%u\n",
+				     pkt_info->cmd, pkt_info->payload_size);
+		return;
+	}
+
+	frame = pkt_info->payload_ptr;
+	sequence_id = frame->bufferflip_index;
+	timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+		       frame->timestamp_lo;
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
+		const struct hfi_display_vsync_data *vsync;
+		u64 timestamp_ns;
+
+		if (!pkt_info->payload_ptr ||
+		    pkt_info->payload_size < sizeof(*vsync)) {
+			dev_warn_ratelimited(hfi->dev,
+					     "dropping malformed VSYNC payload size=%u\n",
+					     pkt_info->payload_size);
+			return true;
+		}
+
+		vsync = pkt_info->payload_ptr;
+		timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+			       vsync->timestamp_lo;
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

-- 
2.43.0

