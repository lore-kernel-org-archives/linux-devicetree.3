Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597419;
	b=18ITino/HXoM4SuNXAZa9nt/fuD5IF/M2mi5R5ZW6QUa3kj0Xi3x2MW3oPFXaRwkbD+n
	 NpSkeDcoLX31Pr9ASKj+vFXZaC38448cc9J/UrH8419V3tVmylnHjYfe0ph52oH1zYPuH
	 h23PPeNfGfUFvRpy4jrLdiMQmyK+xGzwxujdTBE/k07FEVPppbu0Jgy9v6yMWJqO/H6cN
	 1lCDfuvN2DHSMYMh2rJ49IbGvc1rimKjGYCqPx69ng1zYAxtuhIRWwDbu40TnqDAPsrre
	 hWgZXy7yJ7gSzOVPUGzP4QNoz3Z8Hr9RAfTZxoz8IfgTksSHWI7eIhFDPRYSNG62UvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=4V6jyK0hMyrZChzXxpfQWvT4rXB211+rb/LRbcyqkH6Qmuz+dELKuJddxz+sNj2nS4qj
	 kBSKqIT5Ano7UZtMJwXqs0C8pTtCS6PHUZx+9KWGjMxvWDykesNIFIMxthTpP84ISTIhp
	 rBM2IdiNhlTWYnr7Tgn5GkuOgTNz5kQ6FziQPKWiGzraUvLndviMCyQKUjxuV+Aaakqda
	 plYUIwqrxu6BgAdDo/08uEM0+HdbuFlOIrYjVsouXRsYVgFFR1am2TrkfSC97SOt+h/ti
	 WXhBsePG2MkNgZ+97ahCFtlgupWEvsfMDCgoNw9cnP/bGD9Uop3DisQPFeGJaWjxZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C4F606A684
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C4F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsNr2436752
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=CN2LCegwaC3u09UK
	I0Xk/VlA8MRx1HJvmW7nVN50tg6Db6yxIwuCBDunIqXhvHDPWANujNGqeSdsKEaG
	UIIdmQ1hb0CI8oCLOnBE+YPyUvGt9b8qDrcpaa67sPdibz5PmuxjZlpMcMztXaoC
	d4OQ4EaCJct3bJ4EWAPEuXGQVs2dduzrKK35JQJVYuVdjF83qA7ZKVg6l9L7ZTHv
	ZeRqwHNzFHyF6E4kOFKX/uudd1ANOvLEemDw0uSeIowi1rFE4MjDlGN9m7fxwMQr
	d6GPBeyF9j7WC1hTHCqEsU5beLz6MwdsHJ6JSdYC5Ksdc3RvsPlOlbaI+vP2Gh48
	Z6FLlg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2ms6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9586deea1so631425a91.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597418; x=1798202218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=CEhu+IbUqGf3T7UjMTlObIKGi24C8CQFbRfU7mOTtE1gh20qU65nL0pggHn9ZOvX8J
         HoE398G7t8eeYXpLwfdXjX10D5WeIyRjcCH9IccW6DHp3m6pTEy2l854UmqYW4bVwGdY
         21jKQvCD+FPTQdTo30R2asbwMi8XoM/PkSTvmZo8Mj5CyjIM3EZC+nbUaAwhDN8r4uH9
         e0tXhZ5/FHC65DRIB5G5KgNvupzr11MQXsVwRzv50K2nVOe0jXJ0jXOxOcav22MIDehi
         uR2WO658352SO4n3gKSRiryzHXfijoRtCiRPC9tlWzC7rC/lHGwguXqB9QH4scaO/JFx
         HhZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597418; x=1798202218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=LoiQy/0ziLYUxzAAJsBpixm+z+oWw3h26QPo/ABRwAE2itPOTst+nY6I3M67TKC7QN
         pwyiMp6yKsGMWI7aTQI7YuP8lf2cLlDiIN56lgFMEg7bPcUmbgVx0Rh976l0CzZI4CRs
         /in9WfLWYS6vzCwTHTDOgUioagF+ZoPxokHZby00fbYcDKo3dIy4xLFeJipKgcKxefN6
         M3XgqzhjgZ66rPnmqggWSTt4ntUkF5Vzt8v5z3aKgNY3Z7Hdz4gXd+2+I+e1a/LkjyF3
         xwV42pydz5lXGNlraIwTniOWn17m6kL/tpffiia8bB8Gni2+6tUaJDQDgNpCf6ncWgtR
         waMA==
X-Forwarded-Encrypted: i=1; AL+hErHGRv8Nnapz4ke2VMXVe+nPlAWmmGR6J5zMOckSaNjt5gaD8EzJRUYQPQrtv/3eaUX0LYva+Nr8a73p@vger.kernel.org
X-Gm-Message-State: AB4q+uGXAnlwkhm6ZtCF3pJBvLtLmNXfK34dQ0Y6frs7uy38EaCdls40
	FFllwEwbp2OreHZBeUOHFOTIQOkZKHsxI5FHK8vnYB7FVSU7iI8tD+KXIAtSu3tvoTjhvgDzwO0
	7j0kWxZbpaNiSIqQHLOAQCNhZX/h509sFKNS+2szs5zz96Mpg+SgrjV8+Ohq5RRK2
X-Gm-Gg: AZFdTZf1RBvvtiySi3eNP1+vRJXSzoDoR6AqvW3PQO+WfWyZro9BwvkE4rdaGQ+9Q4u
	N8T4AVjYCeyP/e97iJfHm6dgkyvck/frYVBoXtemosvIsJF0iO4cNSYTKxte1ISIzFWjWeGTnFv
	YsTOw80MTZ1T4hT24M2DjOvPz0zY6cowitgOs3EPS7p+bQZBMa+LbP3J58picTIsWb3J0yRxac4
	3aoo22b+OYfKFkJE6L6+fnJJKZkHZMSFPDB3W3NbBp/01cWfZbM6acIFuWuVY9xSUgSJPFDAQNI
	EuQbINVr3/PhlfzWA+kk6P/rAf+PFu0PZDAUYclGic2l/xzjHII4VzygdmxP+5inPYDNm10iqLp
	/Jb0qFuS/TD237Kuz/v8Iah2tkkSFexqyjP7RrNJivNmJk+cFWRhFaXjJ8E5893p2PDXKBMhwAM
	KhMnfKyfLY6YU=
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114480a91.10.1797597417823;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114432a91.10.1797597417313;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:43 +0530
Subject: [PATCH v6 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261218-nord-drv-dt-v6-8-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=fwuoHIGb5QMxKr4P7gMjSUrDENQILoc6oWMLEDwnJBXeHfZAGy+GOzZRiPoNWN54mSCtjffAj
 /FvcVE7nftVCP0F++UMYWoihJ8fT+6adKI2jRiBH2jLReRsBlCz1Gi2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2528ea cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9OBR51jv2eBX
 VRU4fXeFaNwNV/d2hjREpim1fb5/sPGxOHaj1kJVnjaxUL9e7A+NycBVVJPI95kAKyN9pDAimK5
 PRpYssad21riwLZKfITfvbl+PzF85NaVHQPCGwUbnpgri0i740HOOCDczmj/agSGSDgovhi12AD
 S6RObyg/Z96117kGc+dLBJarVv2aMIZIT5qSTztnwxseg3ObXdlwigcomyGhNSXFomDzqXHiTgg
 7v2R8uxiCwJs4JRceQ5mUD5TDPFaCzPMStJmz5yOu1oOO7/IpJhDcGobn6lTxPR/ikK98r9Cwr2
 Gk9aigZSj4Uzzu2fg00/p2lk8EJm8hDtUr9NM5PbfxyIVdNVsPaZ6wajNBZM3AWa03f7t/rycj3
 clH6HZO5KX5MiO7AicVEMCKJuz/OFsm1g82zhVmW+du0AfCqJvRI7WHeJvanJpwPazqd7kvge6F
 dXUxGEzdKyVV5947SVQ==
X-Proofpoint-ORIG-GUID: xZ8cUuVVqTFx01Vt1Krf_vaT3YYRbeX7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX3tm1AQlEghOO
 nzgHC3skPzFYZJs+6tY0KI/LruqiLybLW3OjdihOPk+wxugZNuJisy0H7NUBYoDoUY+vEI3iOPf
 5FMMKTnnl/FW1uyxalbJbTmfEn0QW6A=
X-Proofpoint-GUID: xZ8cUuVVqTFx01Vt1Krf_vaT3YYRbeX7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

