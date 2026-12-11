Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986444;
	b=PcPy7pApFFWJpqho3j9RJvflTo3YqMvmRij4tH7G7GDub7y/Rdej0J/5R93LYLeaEU0w
	 j8uVbcRgDr0lOC1qtxmxVhTX6+EZa0GYn8vhVgVmGy67GkUp52Z42qpM8+6ptWaqnCdm3
	 2+DU4yxSs8M95c4F/niaB5WhGYeQ5WLFUbx+7iHW80nmml0ngb8UAJw5qKYiaHpY3Fe5D
	 tWZ4klgvahEowPXlOY5vXcy1Gq7H6JZIqhw2elZ98WqdpnMti392YJOh6CwnwE/dsnOor
	 aH/GyBIYNvE8UlCDbCDhK4A16+WjKh95J6r5xaxchelh9dq5eLSf8YWnZmwOgBvXSYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
	b=ZulLXUglZv/m3VThE9JLokNMMiuYMEtSLVjaoTREe+3aQd/AVjUHrd53eaEvJEGsoT97
	 2DkxNwwDMfNXLFSW9DFZjKKg2KrRTrbhRdjd/3aesJ2fOaHUDZ3MR6xunaDtreYFPVkiM
	 G9K5NRQk/9yCnYtqyx7cjBPSPNH6+BhMw6QGhY+c+YAbr4L0mv+RDGoYjeY2Uu6NZ+hXE
	 lAM62kWKGHu9XJ7oh+eq23eWdDbYG1jABAZHaV9waSkeq0oiiEeHWbmk+niemViYMzkf/
	 mVPtW5/2LxtckcAH0odlpbcMuIo4mTJ4sculVy0zVP3gdhOFcHGPQdgX/B+77jiEwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSc8OxKs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B912606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B912606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSc8OxKs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p427130732
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LYn26pSQcAX2GZlcJnbE+r
	fBfcltQFZjgEFfTnGGk4U=; b=BOdzNqnp0PQgxnvyZHEv50WiN2fzagc1/wLO7q
	S3V6wUpoUJFm0YIv1Evma55b8cnb+x824y31KR4a9Rcr+o/S6ZWVR/y4WHHy3b0F
	AjA96eU+ebRal8THfxD9qTVM04CQPehR4d9RgfqSHkz+QR27x+5oY3fe/E0lEEH+
	QSe7jPv2lNy9I7LDtEiQpBAvSKNlWJ/cpvFrurV8jpCn1WD29vy7S6P2v/o0k5ml
	S5pppo5FCyhD5z/P6HbdHWR23OQbNM7GkkgEmEQFGp0FxJMUPlfbqe/ACNQZgGT6
	aW7hhbMqhu9vumhMvUVzjOEtx4YSS2mK0H0OV4nfJ1nG5U1w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gyab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:03 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso8019945ad.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986443; x=1797591243; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=cSc8OxKsj8PgHDkPjFqNg6lqLd7sDWgTr8sGMro1QURIOewA5gl9VAxxBIYbTumu99
         gOAsUsxb6xO1wJA4n66KRCp1O2QKuIFRlk/R2bnGrPTwH9TG6bboIYchJoO7/sETnGCf
         KMdztYMP9+Rsp3cZwKpfa4SWsEb3cN0pCTwajtU+ZPphvtLpBdOuT18KDyrzmJkU6Z+k
         W3ovgS8d8+WXnSVCeKaNUlghwCeL5xW+9kWYajxV8KZI1EQbPD9uPdawfgWcm7SE/lmj
         OTrp2heiGC0aMnI1yIwRYDpsB0bCo2UagiehMMnPN1iJp+l2hk608eotbPX67V9s7LTr
         adHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986443; x=1797591243;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=es5psXrO0DkKhQBURkN48wsKnqsZVXmPkXG2JauhE+ZL47t4R5es5MZi5sNPn24HOn
         4ODH4weKe42rMVGHfbjUkU01u+dOmFrmby8ZS4zfSsElQ1z50Q7xA6CSn6iOsIixVPkP
         pSfwaWw35SsWHgF+LFZHmS6nKUH4GoiR7sB/YJpcJ2cCOiUV6tnF48us5YG9wzBYcLMQ
         J2cYkoY0L2Oy2tAMcmfygUlzt4FnsHjR35bpx8dFkr8qTVGzxPJTxmNBkFhSUJEfFNPH
         olV3JYXMXFvDS6IBk3RPRzfvk4QDdigggQVks6G9/AgrZPFhix7mUP8bmAAxloH0rEJh
         CEuA==
X-Forwarded-Encrypted: i=1; AL+hErH9bQGjIj+KyNCT5puJCItKZNJSuD7jZPDdJVjPAwx7i1KCtgGxk2HnC3TFL8ZWMoroaeFecfhefd9P@vger.kernel.org
X-Gm-Message-State: AB4q+uG0JRFLws/wmgBJ6AW1tYfAvWUlEMy9znYFMUAONKumtBM3CZ9F
	URMhxWi9eJICrub729Sqfh+NUKHDTUr6eUwDAUVNz30oX7hMJK5RQug5WxKyueHZrGoi9XU/pnR
	kNch1OaviWerL6EGpDQy2RDiMoCi33MWLeySrkU2eiHCnLVzpxytLrYGARuFjk56Z
X-Gm-Gg: AZFdTZcBlqW6cqwMFxxGwdtXi3QhRsvVFHs7gI/OANGNntbZXVb1bBTDJLWDcdLnYJv
	kCxF/LH5JSV/UYGWMDgBDezVq3g/w6DmAm2iZ2RCr9Hcvxv7TRmBB4JhhCWAMwmQT19Z3P8q1Ax
	P/R+O8GJtAL/+FtLtvkBxShy2OljyVf5u16aF7GBBfh085ho8CDsMbSkItoPnlOBTztGSs64l1K
	4XoJCbqrihxExGVWJmqvbLU9/q3KfoaVZb67wTLBN2QK6swfk4DYIWH+nFSYaFEE2diucZxktjT
	UpG64FQBzNmcy7otcTUNtMHXtHEQ7P3YyuUICkG/u6H/pdf71p+7OFKbl/82A8mh1KG83+3KU6j
	mi1BjOduYGpltnuC8ebnOmmWYhGtdiinxF1xi/J1rgGcoQmRA7a2ja/XWWp13yJMPWfvgQbbemw
	M=
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746919a91.33.1796986442812;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746889a91.33.1796986442318;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:01 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v5 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 11 Dec 2026 16:23:44 +0530
Message-Id: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADnWG2sC/3XOy2oDMQwF0F8JXtfBkucRd9X/KF34IScOzbi1J
 6YlzL/XTiFhINkILkhH98IypUCZvW4uLFEJOcSphv5lw+xBT3viwdXMUOAgFACfYnLcpcLdzJ1
 QBsHLUZNi9eIrkQ8/V+394z/nszmSnRvRNg4hzzH9Xt8VaHuP5QJccMLeilFaD2Z4izlvv8/60
 8bTaVsHaw8K3ggQgGsCK6FRG6W96juHTwh5JwCGNSFbC+mk8YLQduoJ0d0JFHJNdK3FTimHUns
 x6gfEsix/6mVCJYgBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=5394;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=+QkJOgKD3F5a3sWWOd2JpQ3Gm8YfqWEdYFf1ymVMjuA=;
 b=Gn9BC1FDZPz/JTQGJsM07A9NC7yPTlWptMBWExW/3ODcqsDeWl/XJGGM2VmEeibT2Sjr8ROxF
 e3ShYaMwmItB67sSby8Ce6YohSrj248KVdkjl+WYzhiTQJXR20iAlQk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXw/W9Wl2PQ6Z2
 1Y8HJ4cYrcvQ61SZdhSlhZNOsnE+pwKe7f1uMTSmUnwBIX5Z+LNb3iqYLegToaV6wbS0rJSBpim
 0owVDVEZJypdOlBIoPBE7mnKNOyZXYq0B0oZRIqy7o9u5zNLBC6ew+fBxT1J0OLpxHkekOw2Cke
 lkuy8a6d3dfPNYo/VIRRqlK8zAV7p302xQ/uSHNV0FIqEd/V8a5x4SZzo6oml2gJZUrDUzeuPqy
 CAONKiqrvhiSE24EMTl5SX86kouS16MDPFutFuC5fTjNhlc01DP/oo6PCAZS0CpSpiVVCblGzWK
 V/rkLcrTk2ZD7IezVzv59ggP2dTl0AakvbD/erQsylQsgzkIsqLFLadD30UMKXYbMcSZC4AVwY8
 /IhGfjbbwCRiDsTJAMg0GoESNvWYgybBsEXPv2D6mJUJXPkyGcoC/m0crRp67hCbXnLjqL2v5bb
 bJnoriF/L4riRga9Eqg==
X-Proofpoint-ORIG-GUID: _hzZsq57cpSyNF99_7IgtFuzxJO107IH
X-Proofpoint-GUID: _hzZsq57cpSyNF99_7IgtFuzxJO107IH
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd64b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX2uK46svw6Rdy
 Q7wBgCRjwrSjc+V/T5T0S64T2MKcQUmERlaVqPjiJ1kD4afKAg81QM60QytezYt4uZla2UsKxO3
 j/79qstI7T2PmTN2JywFbM3Tu9ILaDg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043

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
 drivers/phy/qualcomm/phy-qcom-edp.c                | 386 ++++++++++++++-
 14 files changed, 1352 insertions(+), 21 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

