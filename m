Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619638;
	b=NRiKDDCaPRBsoP3ryUvuWcEEmroO6AzFf5MuM1jOeYH2XIcdYMyeVBMcOV+gEpD0I996
	 uRmW6HeRor1OC9lVe4cQd4vEVktBauOF1JGFg0RRQ3Mtj6JQ5Ff/scu/VRgDc/ZQxJGYO
	 okoY3/HpnAY+Fn2gtoAo93k29HK7wo00inToKSTZp1KHLPvpLIAIXrMcFFYyKg/PYK0Xj
	 MNMi9oIFoko3VzEmGyUUf8cny7K3YsMRNiQx/5MIxoCOapEvRRW7POe8GFFV3LsY6NwMD
	 6BwrXv6F3vtAeSm7uNg5txwkHuDlTSntTnBW99HhHmGKzWdeMqNJ2aWmm03PlIQrcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
	b=5fG5eKYarcEod8l3/8pnCSmo+Ck7LA12yOjPb3VwVQd3e6zHFloe0Cm7R+XetYKUxWzH
	 erlmZ2veizgUW3lD5yDzEQpxJkU2BWkrB20Qj/CqyzuAKAMKs6OnvZJ67WGlDS7EJHXtx
	 p1y7MouXltMKPiQoOsx1SYuk4zzvObV5fvAOAFbDmS+0R+BUMVPAgTfCCeBvicMk4tFse
	 tJFlVUGexm4XRAynR++M3se6310IjVMpT6e9AVz6r3hsipJ+f5UbWg5s1UBOJ0rHkjBlF
	 RVyajUk1zM60+1hojMn/XeLq+iGlndL2nQg//BK5may4C/OXCYScm9Hu6Jc8ttnUJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2V2LbLB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCq8+agP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65085606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65085606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2V2LbLB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCq8+agP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Kpd1962960
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=; b=e2V2LbLBsVrs4v7B
	oUoj+lJM9onxznbWKZG8SrmzRzBsVKTKkyBHDDyxY1QfsNK0x1oAndGg6cixI4FS
	A6nqwKhJWsicM0Ujatobmuo144D0tjzbteZiviaI7o7nUAKnLY1YtZ4hN4yuTEBb
	FghLTlpNbJw27wp7Y8UGwHqBpp5pIHt/8DVa4kZiQBbO5TYEwM2DyX1EY0Kdvd++
	IqM1NyvQdQoGzWSp4MEma4OfDqISzGjVerf699KH/wmyC3bgZvAHY17ShkW0joNL
	e4/zhErvLEMKnf3kCEnuQcaod1LmtrguHxB7usta1EoyzG6MGoh+LsNJPrDzdRex
	PmgYtQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5md4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so2695656b3a.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619637; x=1797224437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=kCq8+agP2qevg4+QhBbcIbXga20oF/uOwQOxh1wDK11AdgCZ9FCn7lzNFPe3LsoqCP
         y2g/BgWaJOOh9kJNwZ0TImGQkW9w7yzy0bwSiy8hkTz12W0RsMRa0Il+1PV+KomPdm7l
         VeAtouV9/8t1+u9zdQN4MU0nrne1Q88DM2sMtq5PDJ44aaLozy970NzCoK6lOg9s0tAM
         T/5vYP1/Yq0q3M1FLLWC99nE5qgCspyy2990I6x+7loPLofv4hadymVnoQZgQBA00A0K
         uD4uGaQzxVvZErE+G2MdGB6jEPAZnEyTt5qRlckfKoeiy9GSFNxmfShIpUfDWbO04jV2
         Mo7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619637; x=1797224437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=jF6t4mfTh07L+/r4TCpteXM8MsdjJ5gxw0nmiAEdkAmXDtCRMrIoxMb+uSr+PrIdtX
         X+oZqAI6/MkcVFwCqJgceaivCCRgwNDZMaDNvQqAHBfPOb08trImgNT32aOMbYLAFJYE
         sUbdNJ3VJWhkpfrD6U4dJJ+Qq4Ib3dbAlbJfYk9Ynuk4L0iCdDovY3kKgYCJ0R8RssLF
         sNECJFPviKr6g+fiXF0UZva1J2J8mz/B80cnM7SGGGe2v4QCs5CiPiw6V8WD/32CSy3U
         BQbgMti1dlxELY5wyUS2Fj7GH320zjrhrtmKA78GIUzTe3K8xu+D9bYkX25607BUBpO5
         QYQw==
X-Forwarded-Encrypted: i=1; AL+hErHYX6XUAjpG7AZJCf/cIhiaXBcxXnJ8HwW+MxdebdO1iwI0grIygdPSuLhB4VjDr0c94dXaBI1rDKkQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9KlbU7uCz7RIVfgK9V0kwsrHajetEN5tRgA0+chCzYnC0iGn6l
	FKVuPEmTJItUJf5hnWMIsixzbTY38Gc/o20MMkuVEqVUFfr+z64kRTFCecYzXdSNh+H0gdg3vSH
	YEcoSVIHqSRIYSFf6H0TtVTlXFXFA/cE9cIEPs31E3ehUSx3rA7QInkK0T3yHxmml
X-Gm-Gg: AZFdTZfgF4iPmvwWf6YqajSUKiRy2MgZIhh86hskp4nKV+RnOOqhW4xXnQoA69TSOhj
	E+Uon6AJuME9WuCkkBo6GiQZ2Wy8Hn5ujwnOtinCZX5HMHjnoRuSD2PGKuQxIed3J2UhkdfKpM6
	9vl9M72NzvDpdMUdPWSKElUuhZiPEhYJJF8QjqoHUR2TT33EazJoIhY+/Erbs3RchIfyD1gMTvH
	z29cc/Ro5OV+BbcxzXOvNaUPreclckQp1FJetoRiNKMr0qk+OskKWKfcJ0huivVajwSbAdaQsgn
	IJdhsHutenn/e8eyMXdnm/quuJ43t9iudQCy4XaGRZ7vS5jkzPaFu0fNggV8IoGHhDftxwXwQ29
	jlpBoMOLOEoFuaORbV9lg/uVTY2IzDO11agX48ZI3J20RdD2wCO8VeCpVn+XfIiQDRCZANRtMkb
	Js55DVBp7INn6P2W1ex3BbHoD/VohK
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408966b3a.3.1796619636689;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408931b3a.3.1796619636100;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm5174994b3a.12.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:20 +0100
Subject: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6003;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWdb41Pa1CfefGZogLsenGIvtu+J80RDg6l9ABMXN4Y=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1rAX+BEt1v+EFi+klU2CNgQ+aB6CW2u3cLL
 WWfylo2M+6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9awAKCRDBN2bmhouD
 1+/VD/9/mSJHOvmFI3m16lnacY2FrKHROQFcF6Pf0dy2hncqfotsQzrQjbwoXrJffr4fToNdAXA
 rxYahmN9uoWgRaSguZ5ZWEdalebHlQla6I8GTSY5ligktAqA9ovw44L6LOQhseYrcR22j8XxpzO
 oNwCwJZz7uu9xBDsnci+0ERxd3k/t27plNU0Xhv6xu0WRjnw7pjZZmSydmwFOTGOCcNsJ8A71Ht
 4zZSP6VgG7Fifqy0WSxYOykf1t8W9Ra+IOGRbd+upWAPHUovR1h1Q7aqnWz3iLzyI1dmsmD6oJw
 V8OJwhozxa1Zx/R56rPvwAG6NCK/JxXju1S47e6WwjHJIEFr4kuPA3AHJtVy1M/cFwnoWAx9fiR
 n2BolEUpneuchXsqCO49YIZ8AojdZpAYC3+JMzAYpdpf1q/6ro9LYeFH4ystyOv+pZFNbjy4ZrJ
 R4aE9Kcx5vBC9llyIR0YGcYKgsVh4SpqJbjszMMVUgthAxber+Q3yGXXF1+upQBHM03146wKdcD
 PeEti0e9qmPudkkPKerm5pPsuX0q6UXlIZZgCujVogyu3LuuxfrBu+w8WsJzLyEHz6WiZkldwAG
 Kfpn44GRBeDrakmaxjtT8iDew7MaIomub1CZbNUZw5Wxw+pYSPfdTIPCZCiAzrferMAfM9I5dgY
 mbNrMMRSFLLJs/Q==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX6udsj8NyVbDC
 0jI0pcgQ80kYIbcz+x/qyUyxrq87apavvUc/x331tqZbK04+QXAHkdlg1g47mhudaFVLtuWOVsw
 DmX/iPwNOaIg4fUEAKYpbwvBqNsI8zfeosAaJcyKhXVwCo0i66r17DYxWTYrHpGaNOm+Msb9dFB
 GLG5gGiB8WBENx1mnCpub9CSpdftPYg5JpeS6jXyfp4/rw/MSmscn5rhjJPbMMToHUjJc+wK3ET
 5W7VrxcDccllHQjXA8cKwme51rgYC09uYnhlBndskLoyAzgsd8Q/wAlhDw2uXzkaa8lifieRr9O
 Urrc+l6fD9pCxrYdC0Mu0zxsj0MjsRKHPwlr7ksJWbwrMw8IkBCf8p5MSEWzucKWRb/55SG6sZl
 7ehWP2sBtE9IOpAJsAc7hUFPyEhdWRIn5/PUaX9rT1xFgYzrNS4UQ9qM7yHuRNh/DhyQ9cgYfsb
 a5GrdfMMWL6RXNCkdGA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4gLzmIhNx+tC
 ZNAId4eLdEXiYPjp5U2YBvomrxI/W27Kvpdkkl0CefhAlkdz993EOuVUJkEYVKNwuq/NyTbEmnq
 YOQFERtIWkFXj4kJt72q+vEeKAEWI5w=
X-Proofpoint-ORIG-GUID: n2JqXIE3KuviilcMGMmRqEylB5MZ6WzX
X-Proofpoint-GUID: n2JqXIE3KuviilcMGMmRqEylB5MZ6WzX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011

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
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 +++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 48 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 ++++++++++++
 3 files changed, 60 insertions(+), 8 deletions(-)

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
index 49587927e8a5..760d4721b201 100644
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
@@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 
 	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
 
-	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
+	msm_hdmi_phy_init(phy, hdmi->pixclock);
+	/*
+	 * Re-parent clocks and set rates once phy is properly initialized.
+	 * OTOH, TX DATA on the phy should not be enabled before clocks are
+	 * configured.
+	 */
+	if (msm_hdmi_clk_prepare(bridge))
+		goto err_clk_prepare;
 
+	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
 	msm_hdmi_set_mode(hdmi, true);
 
 	if (hdmi->hdcp_ctrl)
 		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
+
+	return;
+
+err_clk_prepare:
+	msm_hdmi_phy_deinit(phy);
+	mutex_lock(&hdmi->state_mutex);
+
+	if (hdmi->power_on) {
+		power_off(bridge);
+		hdmi->power_on = false;
+		msm_hdmi_phy_resource_disable(phy);
+	}
+	mutex_unlock(&hdmi->state_mutex);
 }
 
 static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
@@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
 	msm_hdmi_phy_powerdown(phy);
+	msm_hdmi_clk_unprepare(bridge);
+	msm_hdmi_phy_deinit(phy);
 
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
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

