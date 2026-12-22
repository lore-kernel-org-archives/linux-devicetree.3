Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939408;
	b=5oCaip+EfjOiWvcny3sind8YqFyGAtfgeiJMFEgQ7a49yG8QQtzz5ut+ra+I9pAqOY5u
	 wWbVmBz7hpIWM02mTrC9oPj+tBx/9DMX+BH/5T05EwyrvMIUBGcuKNVE5fmXK5sieo4s4
	 HFJiPejvmbua0XHZtV6yEEw4FgHSoT3/kVn7zgevAJNvgGLcOJZv3XUnWX1FAbTNf4stq
	 1uN7KhBXc9zgXEcQmEMMNzjZMu+o896yq8CtYjrxGQ0fKIAdemxuUQ7jf5auZzj/lsNzt
	 JxGOkwxHI4XEs3psaVkQQ6r8N5xo5SK1sS52Y1r99IOeMJV7E9Tc7Xe/2ZAnCLbct0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
	b=gXyYfQYckHCNYIytdVAcXGjB+2lNSgNmgwra11IzjfCgZdmlTuofNHCurAPKf1ocO/l7
	 Pnn1Da5Dh8zM+KJvAEyDcEThiP0UlXqWMjaFXeH9Ady2BZgnNyi4Pck+KA0Qz5SVEueMX
	 9DveODrzbGrVBM2z+U3qc1DxXTMC8BdoVdV//s9BkVTsafYont1bHQkR29Opv0251n8vn
	 DktpmO2OkN8/nadP8gVXjbW7WD6vBJ6LRljz1ZP0dfjwLHbUBm5xqNtUeoLgk1w4y2UWc
	 Tp7M+iFC60akAWlMEJUb5xgk3RPkW6OTXL+ejvCfx3VfjRTSdr/5vSLNWRGbPUYZ2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AWbD9yh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B575606A6A6
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B575606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWbD9yh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BN9r3260269
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Hf5guWocBGjnJvUvGtc25DU/
	UbiHv1XVsg3V5qgY/Fo=; b=AWbD9yh/7Scwh3s7V0hOHre96Ut/T78T7e0M6NcH
	hrcNG+oJA6MWlIqLnM3+gSbus3mdvt5uWntF/gkEZbGnIv03qjWKTFILtRjNPbre
	sAtcuxGN/5UrSHOPThOmfzbHI91UqwnFa5uM+VHDwUQjlM/R7RoIFYV8C/cvOeti
	G++k+yTOy6K3xmP1T7dWXfmESZ2Ifzzit5Dwm8c44fZkyNuzbmpo1hSgyeT3cozh
	cunxfi2HbBYzsFL51oP2Aa+wlSnN3+ouR4w3dtdoPiVtlft/KFGIGR5waWd6JDGX
	3WTOlIwvAcCPHDopFxDell1+iHhzAPHcszElezAfcxttpg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugakj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso989359eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939406; x=1798544206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=X3QQyiuoxfTLzY29tO9mhUCEJxNsrfRxJHsCXxFSNVdhuIgutl8ChxGcj9+zTkH3mN
         v0PIUuaZEa1cxP9npa8qei0axsVfBYZsl3gBZO+hNq0WW2dzrW/JVxis4LvaPSMUOXg6
         3bCwz8x3qB31YlYWh+rl3rvMLdhUj7kr3bsUSaV1THPNiYAUMvXH/lA7jz33rOxwHF9Z
         vUHJX1ef8VuHJIh3OnwuKMM7VtuPnr6ihZW4p86rWbaFd3hOj4HVCQl7Wz69nTueXzvv
         L539kohIPGf49N5ObOKPHhXaT9JGnuOLtywdKnG8u30gD9GTmP5J5Kz2V32yHQC2hpNk
         exTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939406; x=1798544206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=FQKXtV3EVQ09kPj2S6WRg7TnwikfPHIg+gsyReIIGXNmNKz6E4HTQHr3X6ZIiHbf0U
         dc7Q5aEmpInVm4XHxcH/zBGgYc1jCjI+4ibd6JI80SmzlaA9lGYlbHm4r1wpeVUw5M++
         lEwy0pKcSH4SqmsatY9SbabhlLpqP9W0Tg2MH+LCR2vA8GPT8TqL9zwFvEzi3iVurjeW
         AHpuhbUBH0Q04FZ2OmIhiwd73EZzbCZaqihlVqNPCBq/EJsYnV7KXSaQmRtiyxlmcFdu
         BS53reu3ad3xC2wS3DPmbI9OmDcXNVgiabmBcLwfrg2Df0jbyovDAjSTn3fnY/hJy3OZ
         bZqA==
X-Forwarded-Encrypted: i=1; AL+hErFY1ffLtDvoUl0QdyUp3xPgBV5VOXnKXIyXpF3kdq4xT186OnsrP86WN4UxHIdY9IAPBSTEjn1L/KoG@vger.kernel.org
X-Gm-Message-State: AB4q+uHNtHIBD7xvcmD98JxDnwjw+y6I2474qg6iQ4jUnI7Zj/sjgGfy
	ceQr7LFkL1iXHUhlYVUyGK9vxOoyZu3b4OX1EUvghReyFXht9mYrRyz0jQEzyR0zkzBGriHsDYw
	4n72NQ6of/L+hXpN1C/c2Yhwe0hc4RPie1QEgTHJDPEvhJfH/YNqucy0YdiVSpD0W
X-Gm-Gg: AZFdTZc4bnprZfbHrYB56nAp4G4p/EbWzQaoqsSj5O70loWCBfSoRj9m7EqM2nV7asq
	3mYEeB5e4u1NwMdHcWrPqyuFvfPgngqA8TsmguLG1RNs+BZ2PmAMjBZR+eUxus0JqWkmUfjg1/E
	zBD/VKAewVf1OPzyh+SYxQnypTBm0V6cxOMWgfjKM317UhlFd4afqxfCRCjJw5BQc/KkUhHbbNL
	FbD+lc46hFeCjK+Y+/FITB3D5jlbID4b1Jctkuqw/ZbfR8AzkU3Bp6qbJkYUeZn0hM8Lqt7ONka
	ySqsoxBgM1ZvewMdSECfXawi1mSnW2+BwiCM6ugxxUtd6kR8j+WGz5YlZUUpHB887D5cthCifoz
	Ks9mGK1WZsdJMreCY0KXT+bIhJMGWxdhEF2pDSEk7Gc6XMBHPrIOf6T+soOgk4bg3BTq0Q065lG
	LGhnUe4YX29QpkIeIHLrI3JDswUg==
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552370eec.29.1797939406444;
        Tue, 22 Dec 2026 03:36:46 -0800 (PST)
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552326eec.29.1797939405836;
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm35333534eec.6.2026.12.22.03.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Date: Tue, 22 Dec 2026 19:36:35 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Proofpoint-GUID: 4075D-2z1CbzLLYIovUyctXa5l4FvHCZ
X-Proofpoint-ORIG-GUID: 4075D-2z1CbzLLYIovUyctXa5l4FvHCZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX4xut/MEuE3Hp
 bG36Jg44mO+scjqadOY7jwoB/+MvSCH/l04vRG5WuptYeDmCjEyo72VpDKf2A8TLAFx5BSgYLjE
 AGtTer91SBGN+RmWuRehxTpIp1QBPa0=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a60cf cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=w0clWalz_IrJ20n4SzUA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfXyVGSaT9MiBL1
 fy7shcrejTUOn9761J2kvHcH89CzWLxGFHGgoPnEMwU5CS1F5v9ItynGn8vd3iIbAkDoSk/8vP6
 MOKMp1Z/RZeC/thGkdgAX9qIU0TmliuhePCG3Du0I8Om1mnrnjYOF0Anp02BeM9d+mtejOyRJ2q
 ttt5cTgD1l5nr4aCpGLLWjllHXpZdIIBa+/Rd0N+QweaBhecx56mgQqkzkKdSkg5ux5YLVTsCpy
 Dpvfe3fy2OcOq7mLKRk+R8ZdazV5/4427PjoMi1m20ZPnXQtR0PwLo8h1dE4yTxhIs5IcaYVE4G
 x8fLV4wr7U7pV4Ow2CkKI9ZGD2qXG7ziyFuaUxJOz3UaW0EdEdlSiepTusTcys73MUr4kNrcDRa
 VTvdU+eY51nghBOiumVyXJJmPv0M+hR0PaqAf+zS0zrzicQNK8Xr7jr/ushUHOTbqRGYTCt8Ph3
 JqrifLFXGKCN0DAYRXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220030

On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
> 
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. It also requires wrapper programming for
> USXGMII operation and an EEE clock vote for PCS link-up.
> 
> Add the Nord platform data, select the DW25GMAC core, describe its
> register layout and configure the ETHQOS wrapper for USXGMII. Also add
> the platform-specific loopback control needed while the MAC is being
> initialized.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

I've been testing this series on nord-rrd, where eth is an AQR113C
connected over USXGMII with in-band (Clause 37) signalling. That
exercises EEE, and I'm seeing a problem there.

Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
XPCS receive path breaks:

- on an idle link, the MAC counts hundreds of RX LPI enter/exit
  transitions per second (mmc_rx_lpi_tran ~42000 within a minute
  of boot)
- SR_XS_PCS_STS1 shows the receive link repeatedly dropping
  (latched-low), sometimes with the fault bit set
- traffic stops, and most boots end up with a link-local address

What I tried, on a failing boot:

- disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
- setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
  recovered once when written by hand, but having the driver set it
  at config time didn't prevent the failure
- clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
  flapping stops, but the receive link stays down and traffic
  doesn't recover
- disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
  10/10 boots good

Some observations that may help:

- With an external PCS, stmmac assumes every PCS-supported interface
  can carry LPI, so EEE is enabled by default on Nord.
- xpcs_config_eee() only programs the VR_MII EEE registers, which
  read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
  its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).

I'm not sure whether EEE over USXGMII is expected to work on this
XPCS integration, or whether it needs extra PCS/SerDes programming
(perhaps related to the "eee" clock this patch votes for). Could you
take a look?

Shawn
