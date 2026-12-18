Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599330;
	b=xaLQ9vVsU70e0fJ8IpBGUqK+qIe/trm08ap5nlAkjRVheyxqUPK0mSJILZSiR3VRNsax
	 EYxFnh39AViJFUsVU2/9E+J0zl6739pNs+GeU77FDmCynekK5NsIeSYU2MQPvvsTpCa/f
	 uetAre8PjbJWuvQNpp5RYow32IgFykoeWnV3NPainfx3vYF74gdu0ioGR6Pme2qFIECYS
	 f/RTmzSA4vj4rwoBK98gC96EQZzyzALTl0Ow3tAXaUk2TeF5kPS2nxE0furuA8SCr357r
	 9fj0WO0JlzwJfImZbcSw9SM+7eYA6FHmvrcIPMWRBOh9g81Wk5aZ/bjpT0Gg0q5r9AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6IXq5FnoFHF9Xb+FdiBxVKF5x3yaGpjC8ksUeZIVtCE=;
	b=u4hEE10B3yC1YbMwDBV6Fr5l8hh6GS8q0CD1YIQGANDCaUIDJtHvHjBssWMVUyonbKI+
	 VB6pCfqpaqjr0ZcbN23PMWbUET56whvE3yt2HoMye+g3vTW3UuL1ZZC0KqGC8T19PM3KM
	 Hw0ByU51yPUF6FTDp4QyX77ZR4c0Ttu391EHPNhy4iBgnRzLngRd7yl1xvZYWuDERGK2e
	 9vpj1N4Hn+BzhmJS/ETajtnF0aiNtDe3GUfP/zxeoXeWEXEmYTyzJoxUvVNgT1si3vVoc
	 fGcw3Hm+35UqDygfsKvPQIuA6j8QFUzo6i5Aic1gyGFHoZ1Uut5u/sBugJZsgbdw4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2v9i0EI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7o+pV4K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D906606A688
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D906606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2v9i0EI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7o+pV4K
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmb53460791
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6IXq5FnoFHF9Xb+FdiBxVK
	F5x3yaGpjC8ksUeZIVtCE=; b=S2v9i0EICghzxXImyp53xGtTnKkIjD+s4IV4cQ
	/q6qpX2aCmWv98IujOGTkoxMGrBGnc4pSkhtVGazYUAM+HJoUIEjAcNTQ6oWcPBR
	Ga+a/Gzc2E3wvziV/j0mtaWHcltKtsRwwgeBgoMhSzKlv75qMimYaFKygu+6uBdO
	/5gUmHSPM4sTOrKPj/uzMgL8a2OuYP07GFUEuCcHy1JNU/fTscrtXOWxR77l7Dj4
	rPDPpMOepxdC0oRB1nH8fv7PkauoURig9PIGHtF5g4frGUn1+adYj7lhZMomQ98Z
	/bgn3JdJ3vKvXEr8JS10OU+eY4K/aHKnncL9bQLpnW7Ib78Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9m4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2849759a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599326; x=1798204126; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6IXq5FnoFHF9Xb+FdiBxVKF5x3yaGpjC8ksUeZIVtCE=;
        b=I7o+pV4KaFMe2XWN1keeABiBleCM0XdrTBgiaWHcEw1FONUFtRvWVoy2l7/0vocYLX
         aAH6Pt/4PRNspjGDrAfsUGk4PbicdmLDVB68zYJmnbkjomxQWZFHNLFGh3STwmz2LT/a
         FGCzQeU2cdEQj9HOzXQHU4GRwipv4KkLrbquDzUpzYerBdS9aH1CLOxTho/uC7pgcbzu
         3xh5Q3I6eaRjVwhUDIZdBjhuH+4srgzwZUsYLZLC48VG65t4Sj/NGLMxUasIWggLXWBs
         sNDbJik8O8ktdJfi8jQ8ThaJJlfSiecgHUibDscFy8Y6uKweyy0bxrhYd9shVpQtpH+r
         ODsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599326; x=1798204126;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6IXq5FnoFHF9Xb+FdiBxVKF5x3yaGpjC8ksUeZIVtCE=;
        b=GpIIi4blqAJwEmjp6fThl35f+D67F735NncyP2p5HEGtntR3EQDhzwgnVTY2F9wtw+
         Ai7qCOlTf6S+LJ3dm+wUnWwm/4Rk+Yii+g/tiEFX4EcYYNeZVn4j1WM8ub1aJE7y5PCG
         D1iMS6iY7/wTFxm2rD2EL2m2cWnGJ7QSwVK3RUhRm6TyUPj9Lyy2s0hDJFPRRdD1/rdD
         QPuhf1w5GweDrU04qqbyIn2v25t9o0sd27Vo+kz3HvLG9J7XTnzIuSxslRfx5JF58QGt
         /qNL17JNk2PoK+e8ykU7NZvVS0NlhweaexeEjUHKD70UPPhqq2W0UjysCPJ75fCuhZEJ
         LO2w==
X-Forwarded-Encrypted: i=1; AL+hErFQoRbWfg3B/7te1Oviq2/EuhJ4VXc8YnQ/KsvpnNeU1WxI+FkYoZOfCcHC/SOvoMbOBDrkAZClk8kc@vger.kernel.org
X-Gm-Message-State: AB4q+uFMrnjI6YGO3ExEYPzwVQxPYxWt/Yb7CJ6I9HYI/Y+rvN6/OAHg
	tjF+a4iqoUFaqd5ng3PQqnryYo88MKDUeHiWRTfXDFIsUY3gqCjp/nRLQI/Smh5zLo5HUilhXjA
	aBX+ZttSvcMkcpL2S8h/PNYi8Iy0OuDb3fvd2+ox9Nw0KoR5fFiRnoAuMjLrEjbPV
X-Gm-Gg: AZFdTZepPsk8ZvIP4HcO0RoBJstSuv2M9RtWnkNxdDSXBkp65g3KDlINQ6mm7QWTLia
	unOS5XM8fqU4Qe0blKxtV/yE3ra9GxZNhXhXHDnauY4wU8dXK5VaRe7YDkBhGB69YBtqKMzhq7O
	YkDwiL+YQOsCAiCyGX/7X8eg2HlbzR/ucnovYdFjnX8YG8H1kqw/xI7j25FAFbUPuzmocdDypzI
	tQfc/wkgJZ9IzM8R+uP39DHZGmWS33UfMRnkPjjLe4A4srrv9DZ44nj4Y/8zbJQEe061FhCbIqA
	WSIa7F2j4ftGzN7AF+3V1xcOzjX1JRHjlWMsbmzKCdxMvZ5wcNlOWmbpzNf4FTCg7qKpWZY1HOC
	i0048Cg98Qh09hBpc8W09O8YPkvVBdPDBn10W4lRcAF28NfjjS4ixI70diFvna+IrDZPDqhq0/v
	O+GW1rH/GDVeY=
X-Received: by 2002:a17:90b:1c08:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b97002c96cmr4548223a91.64.1797599325920;
        Fri, 18 Dec 2026 05:08:45 -0800 (PST)
X-Received: by 2002:a17:90b:1c08:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b97002c96cmr4548167a91.64.1797599325386;
        Fri, 18 Dec 2026 05:08:45 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:08:44 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v7 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 18 Dec 2026 18:38:31 +0530
Message-Id: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE8wJWsC/3XQTWrDMBAF4KsEraswGtmS1VXvEbIY66dRaexWc
 kxL8N1rudDEJd4IHoy+ecyVZZ+iz+x5d2XJjzHHvpuDftoxe6Lu1fPo5swQUIERgnd9ctylkbu
 BOzAtiiA1ecPmHx/Jh/i1aIfjb86X9s3boRBl4hTz0KfvZd0oytxjeRQcuMfagpY2iFa99DnvP
 y/0bvvzeT8/rCwY8Y8QIHBN4EwQUmsomLpyuEHIGyGEWhOytJBOtgE82spsENWNQJBroiotGmM
 cSgqgaYOo74j/t6iXFpIapSVY2iLUPdGsCVUIXwFqJGMbeEBM0/QD/KPUFA4CAAA=
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=5920;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=QNmCZCZmEQeEuEsbwV8UNfW4kGinCZeGQOik7V90wbo=;
 b=3vQZfGBtbuGRNko0X5VoO85pvAaGu9iDQvXMKy/vA0hZn/P/Zh81A2x/4S55M2SpuL3I6SRUM
 7lDWZpOwethChkUzwur0QUhisxieYAytkbfVQaXbqnY5yQ8+8zz/11q
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: s04Jaxe5HxkuJVIcBPRzrr3mlzbLelIg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzeV/sszVMKpy
 uCB20y3byzafUKK/KX89UPDWbOHwDC5JAXf8w5q1Drctjqlb0pQF7lkqVIvnewuiviEkhtNRWIR
 hiBasI/nMilHZHtQ6bIXoH7JfgHI1+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzQS7C61Wh/PM
 TkFEkRt/SjNR+mbLg6P5STb+UQd71FyfW5NJlUrX0sRk6If1UYS/y1gdReA4n+MUT5d1YHz0nLn
 G5P+0ow8b81+IncgXMfWAOG0GNGgCXDKGvnC3RqnluLa8p9VYWtodDQhS7CMSo1eFPkfS6DeZ7f
 QuLLqE8WV1kL495PcnyaqYY/H16ifB3LZA2wkVnPoHzxlX/LxfO9rBzAsOZnQup4ISAYfviVXaC
 hQ+6f8+FMUbivubAv1MXsVwxutvXyhdo1ud0VYMqovufPYZOL4dJeb3TkB2TZ2dKZnC8fMMurOv
 xMVgJByVOrwTmvubknHsCy1u0799MiIdeSuk+yXtoBnGW41FEd3xKvVqgjAzCJCd/thMnF2Zygt
 q9NLEJ6VOYiMlIYZulNbS816NKfh0kkrh94oGpF2g7Mb1l0CTm+8Q97iBOo6KD+ToRB6Kb0k6X8
 XNTcIMVMHLNVBJp2DOw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25305e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: s04Jaxe5HxkuJVIcBPRzrr3mlzbLelIg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v7:
- Corrected the underrun interrupt mapping for intf_9 and intf_10.
- Link to v6: https://patch.msgid.link/20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com

Changes in v6:
- Corrected the WB_1 base address 0x64800 => 0x64000. 
- Corrected the interrupt mapping for intf_9 and intf_10 from MDP_SSPP_TOP0_INTR2 to MDP_SSPP_TOP0_INTR
- Unify TX_BAND setup before resets while preserving legacy sequencing.
- Link to v5: https://patch.msgid.link/20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com

Changes in v5:
- Addressed and fixed all the sashiko comments.
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration.
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry)
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1.
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 410 +++++++++++++++-
 14 files changed, 1376 insertions(+), 21 deletions(-)
---
base-commit: 3d66c899971f47afb76e64507a9db656c00dc012
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

