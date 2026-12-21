Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861837;
	b=U3ZaIG+xpCSZ+xIOCdRPqD7D0erd2Z4z2bph7Ukye15xU8NEaPSr++1dGErCp+Ug7DpG
	 8WsxGChQGwNHXWbe6sCZi9BSAePa0XgC6MTP+Q+Z0z7XRWzMJtkPK1ZtF2W1lakL0v3yy
	 GP1nGAAIylcal+vgaagJQtWAgkMdTmTmZOkOJW9nWj2k5iYYbKsYopAv/r8BUZ8JZZSzP
	 Op4x6OnhFyD+4TqGkJR7dnXksGY5n16XJ8jFR5A63Og+WhLnZpc2rA5IV6g+CV5KilBXE
	 K/OC8SEjPeAQfv5DwHCVAvlNZ3mVH9yGBQgEw8zma3PP9l/F5o6auG1HQPm/N9AJFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
	b=i3Errvs+TJqs47gcxQXzQvdALQm3cy1ah5D5TLyqubx6K4619nejfLN7nZHkJu0QVPtJ
	 +DEG1R/CZZHEArdfddAPZYwDl4D9S31Vy89XLINHq6YxcKLlmpOXuCyvyvS3N8LVQHSK3
	 RB7pNv77I+yKPJpbCGQMANHWgRfnzpxQw8O66uMMceMQH1nXmJjPtGuflUE3u/2L2ma+R
	 XvkvuPqoo5ZEs9cZ7PKkzvF2IYMu1O/V06gowL260r2gQ5OF642cbKnpPswqBrxZp87nk
	 8742bOKB51xoYEMpuhzvKqctNncru3+i+WvOYVfy4pJ5nf2v2WEm6B+6CoLjPVs9Tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AD0606A6A0
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AD0606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBae4068087
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=; b=jMT9XF1R5egcbibR
	2KXkBSwwBTPsnm8e27tA8NKwn4ku4Y9NLgXR58gXhJsFpcFTJyn2iOBlvD1JRoiD
	H81peotQZk50SyakCRlYSso10K53r79t4GsiKfjGCtOWzXrea6pErT61FM3vhMqj
	GHhqRiok5P8mYmpJWpvJZH5KDP3Bfll5RfWX0u/GnX2wUM6Ac4pjLaZ6LsCxtPrn
	JoTe9jcdA9Nkr2t/klPMzwrLGrfToZG7tbvfu3AEOdJJIXWD8sgTdU2iH2qOQtUa
	+SsEdZ2GxKS6Sa5HeUToJSKno00aRoEAEmJDalvL/lkKQKIjgPPb8b3EeZ8Qkgik
	fkezIg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sjus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so1057212e0c.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=gXjcc3Zu5pmF3r2n90mOKqMDUG3a1w3V1FUwjUzjPpy5EDIcFipwu7GxH8u8WdKzRp
         35XCDjkrKFcpiPAlcW29yfu2fYOqrR/q3wFg0o1DaWg8SjMD+PqjycqxMn9SKECagLLt
         af08fk/ejVTUM0rB9SaLF0GeX7LX39RKjJceUKM5mreAhH0E7NY1Z6GzF98l5Yi1gRm7
         NEyLOiPYvvfL5DZwjFL6F/k/O5UZWHoWouCj1CuNMRPxPGvqkhjTvDo5nA9a4YcO20sz
         oxcZMAqAJcn/E58eCFM48wCuVJ2doAZb7ko0/ZVQRAbMa+AIeKnmkY04nCShqQHR4Nv1
         hgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861834; x=1798466634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=xE4ynuepypWbx4n2s000DsaVlYaluoxzPifmL1tAPvurykNdD9mSFpYEJ0O3sNil2X
         Xwi1pfdwcApCRT0Q5pVMaV0oS8Rwc+JXjiDHAT6t6mWmPNnkbDMyz8TU+w/1t2Kt6DxH
         CwG4CA2ZvWUXGnxR0JdrWzfnlpkg4CjCtulyISIvm4nfbWcpQa/kwrl7041yAN6LwqOe
         ZDdnBxjvYobhlwfqxboQ8ALNjX88FELvTjXzOCyJ6lidXsi9ZAIXk11TuQT5JiVl86J4
         Q7dzuhqYEtZCUjI4QSdP5oYhsWpkJJuniiMSXRVLalW4z5+vvYCmDaKqH3UIqG9BTVyJ
         QD2A==
X-Forwarded-Encrypted: i=1; AL+hErFZAfmOB8gODOgv7ZdOIiJEkJwhFyn+pilvBr0X3PKHPmH/2lsKh1trHzX6zPHINSdYCeNTk/7bfSI1@vger.kernel.org
X-Gm-Message-State: AB4q+uHGlYu9tSG6x7fkRgaRnM1vkPSVwuasi4hNF7/yCHb6ik97cCTA
	nBCNoBLmgpPXvHgEXvoDy9yLPjMRq7P53hD6FbcdUbGNHWstMN/nBliFUJSnbaJ7Pbjj460oNHH
	dHuQZ4t03XQpKkbu8gupQHlnn3LkbCV0MCftigCfgsoDEdzNrfDz+hgnhdSiPvGsA
X-Gm-Gg: AZFdTZcd4tr+FSULBXKTVbb03JloSVqTIjR6yQjAN71OakhEPeoDZmQoe1gONMxhTLz
	EPMu6l/6xaXSq0W9ARl0Q8b7jLRBsWbFaNrNPkrO+NqRDrFMbJEyPfEyCwJovIAIkBR1tuIWvSE
	iFKSWNdBn1mFouyCRuGiI0O5Fne/JXUjjrT1vtba6mAk5tMJ2PF6nYjZmFXR+mn7Cd0+FQiDQ5R
	YdhaTEzb4ckCYwd60VF6UAk+TGIn4YLGbiqw3byfnuj73ZTA1A1c3L+f1cJx0uI7UyO6k+3bCJT
	2DQoEvCafLPGBPhu4ib+n4HZ6wLc/aGt1zyfcGDwl8SHNUxzyz/mDHuO/ve1/H61AdeiRceAtV+
	zOnmNem7kEeyVtKFnLTFu4MDLb/mKNRxHKEnXfC0HAQCdCz7KAwWrgSm0CSh1lH+atfsIfW3qMs
	x9MBwjwQ==
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866529e0c.2.1797861833900;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866463e0c.2.1797861833067;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842066b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:29 +0100
Subject: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5774;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h/Qzod2oISo3eMFyUEVjUWuSk5Bal2UK1RQct++sfC0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHApWehI2pxIowDLcM6wYHqBTqMLWOeCUAlJ
 cl1J62aPxiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwAAKCRDBN2bmhouD
 1xp3EACEDAcWQP9PlpUemeF7XZdniRx2srT2AuOi4qY/Ij6cKGH3FdPbbvZPTgT7rzau8iG7TBf
 GF/07YIsDTsGyuckdv/Tt55PypmsTUqJFPUHAGZ1Ll632xZM0nX+UhlctqMIjTPEstCDiu6DPgh
 SqdHmNyQEgUQK8yH6a25r4cli+U0ocMtUD43NnuBFlGHRyHNNGdFHC3NPN//api+MBWLUs1OWCt
 7nlXMF6Ub/mmW8ETxr+kp2OSEBWmWKqkCZMs/LzWOEanfVvQgkmA9Szg/wZ2a9JqKnVnrTQ9+FB
 JEa8xu8NRYz4jdEKKCDlERt72igDBQLVsv2rdkhAKhBYx1Mwf3MLlRF2/OVunIq5lHMkxuDX4A5
 9KnhGKMerTGY90oy+HquhooPEIL3vwWzKEwdFEnrOxFnUfHgq5LE2oJLBZhkx5wRpxuvoEyJHEI
 8l/vlgW2Ju8OJUj31jhyIg7aBFaInW0CTkm2j3sWCB9BVJIwAU9spUJO7jUQBtEpDhPfU1TNEvt
 rew297HUk+alp0KMvUrkTeAlWmZGbKwDLcHOo9gjQRRqm5nnsc6Nvn2tRhupzQ8OxDeeSJ9DE8p
 G3zTxiBJzOKJ8F1t/uCDsBqyxVW5OJq3BWAci444WYCQusY4uCAXlQGjj17x9XGkUO94fgtCxss
 ASBARMD3waTgJ1w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX76IqDsKPLA08
 mSpQGH+vh9eLm9IdJ3W3emd84J4IFbdyV8E1eMvqXMpFLLLCM9TU+RzHnFomHSdqkGqOrgcrcN3
 ZUDQnFEyyae0si7dn8Uxc3GWAy3e9rM=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: xq7mKP4Rv81sE349g9VDSwPX0HUy-9mK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/+qtTvBrFhfp
 ibCsQMs6ECwBYexLLWzqvSBBZ3nTRmBWdw+7DMfst1iPYOOXWvBVY2Kd/dPJJBWnM7Ij/g9VQiR
 b45IcrK1H/V9tRESAEZeEfG5Pt8Pzn+IXgLvcXaU7Trd1tiGgyEK3IuYF0EEcP/B4yDofSn7V6h
 Vr91BxyiSG62uwnm4/2wmbSzaAgQB5Uh1Rhq0UI17bD1R1jF+/hGLtvknzqxmsH+sOMnv9bBdYC
 3joe7zXRwpfe/ZPyvfKSLozY6mZHNyr0ciXMVn6XnhfMMGlXU6tvnADTjs+d26BprEm4gYg3J69
 n5eOs9/pc2aEa1YpwF6hNuYFzz/Dy3QwaK4LLNG+oBoJ0jsxDV72ZC6xOGHwxFTTAxOCLUicpW3
 0hDnRqSx+O/lBtriwcpItejY3K8YIr3WECNdiMifqK9uFBz6Z2T37HGwGLoSRxMaH0JxlUvKJuz
 MdBnPe0iXv7VN/G0Mng==
X-Proofpoint-GUID: xq7mKP4Rv81sE349g9VDSwPX0HUy-9mK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 ++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 43 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 +++++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..b5f31c9744c2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -303,6 +312,20 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 				msm_hdmi_phy_resource_disable(phy);
 				return;
 			}
+
+			msm_hdmi_phy_init(phy, hdmi->pixclock);
+			/*
+			 * Re-parent clocks and set rates once phy is properly
+			 * initialized.  OTOH, TX DATA on the phy should not be
+			 * enabled before clocks are configured.
+			 */
+			if (msm_hdmi_clk_prepare(bridge)) {
+				msm_hdmi_phy_deinit(phy);
+				pm_runtime_put(&hdmi->pdev->dev);
+				msm_hdmi_phy_resource_disable(phy);
+				return;
+			}
+
 			hdmi->power_on = true;
 		}
 	}
@@ -336,9 +359,11 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->state_mutex);
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-
 	if (hdmi->power_on) {
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		hdmi->power_on = false;
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0

