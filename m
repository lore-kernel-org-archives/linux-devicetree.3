Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545529;
	b=0/BMDoeGBmGajt+XTToT1HhNQfSXHWIgIlyqIhSZw0FyYWVCkz915M9sT7SiPUKCEIhV
	 ENa1V9wLgEx4Tl1ruCcR4aJqpyuZYen9irTrGKzfxyQHmIkgG7hIIU5qFGF7I4bUclqkt
	 2FTQwpJsUEkVYmagJd+GLWkK37XSPW0foMZYalSs1qSzCH/BUZxB3udIUc33HH/6TQmP+
	 2rcPR69r8UvohX/yt05UK0CyTVuTCX14Lcjm6uzkfgpO0F7E6KIXglybBBq11HsgI2ksh
	 HETsDmp5e3mpUgJ+RgP4lGpooF7aAAhGPGR1Mi5FJL2bqbqUHu3UH7X66OJ60t2eafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
	b=QDwPbVaPGdFiKufO+skngxhIoBNBC7hVJwaF2NhGnYE49PGwz1SVc9fkFCgvJ/IFddui
	 HX2gYtejUJpee0pWB28fqfEVbH/p2Bp5ThzAqLig/YtR6ez8P4fhEvb8Q6RsiU7LwcWlA
	 tAuCrfFbgIURZxqs/1u8JVbNxs8Xiel1cG1+I4lQ9RHcPMm1GiGHJUGLTtsPBp5eNwgsj
	 6k1AnKcuhn5PK/3T9rv+C0agnIuTMBT31wY66BOmE6hmPXpwwyDQTMEPTjJugrtIaVuoe
	 pRRGCNKHow2DYQaHezDFUKn4+wrVINCMaP9sGlUHNB19pV0B0dLdTJtRTGORV3CJbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BT1l6ZIC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C001606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C001606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BT1l6ZIC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkiLd978639
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VouiFg1sL02MqiqDKqRyL+84
	S88kAkFCTv+0bp4SUEk=; b=i70+w1pw3eyFY9HCCfl2Al65CsDtYZXPJyKDTpIy
	lS+ABqcT+I7uPiKTxV7eQRXRSqLPEdiVSlJBo+06ZgFb1L9vHnXCaRXFRJjmKMzD
	rAcTEy2XfOyksaliXxhzmuzuk1sRfoWHyl1L2A4FQsdhO0HkWNmpyC/gQD+5YHn6
	AyqIkMyK5tKY3VnpbryJmaFBLEK/xikrxm5FbeH3INEPm/7+0w3CsHalq0OJ4yAf
	Ci+TiB+gE8Y+1A2kboiBRC5FVy87x2KZ79tXIUG+OUesjvXrEOIo8/+KWsxMDsw7
	uZjpk6bn+7AJx5DQi+4H2K9oZEVTCT4RyK7HySR6+tvCMw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58jm0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so7158094eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545528; x=1799150328; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=BT1l6ZICDaN42j/Y58bFIMoSsp7dtdsvRi8vtTPJlEe6BLhGtYewqCXTPOtetbYX1j
         uar6CRpUPZCA5bEg6B2QpWGfxCqukA2R/Dva1A/lHFHkl6aKSU+2bitNChqJOv1WkSyc
         PplIvlNbrcbU+0FhriBjhgiyCvbGPr2LEXU7brV2VY4DwY9GHAqpIKDclI29u9n7MIEA
         yQ4XdlTbPzFbFopdIkFJjvJWDXZ4Scl9vLvpbnnsfBa9zVkXAIs7f/Rn385HbrLco+Sl
         kYvLfP6vLUw79jEXDBbLvIeabHlbwnyH4xSjF7ktbH2JF332IDe4FBp386wC/YBRc8ue
         3VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545528; x=1799150328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=e0lKzyr+XasshrCrRM3FNLEA8gpMT2Y8inIRkuEgk2hwLr0WFBaSljgpFzcAv39L5j
         +CGSHfpPa+O7U1nJKy4koWUmSFGiX3TQQ6wUqzes3fE51JlMMAt+zwEybeTX3DYpzKDk
         ruTRAyhuM6/sfkam7O1AXiIpQEdHhBYDwOam3gzq/dvDK7ugSIE82OB7Bka3+y4NnQoS
         eAL2Mn0BZIKO9DKcpPeVFko0eTrjL5qDFDsCKZRNtlOmSnTBPxLe8lbPEnh2uAjZBI92
         GXejBFjjajMcayaL6OrU3cEffnKxT3bbZMUIlmTgAf0Nga3l7ZGBZVyx1aeRiLvlJikW
         Y+ow==
X-Forwarded-Encrypted: i=1; AL+hErELJtT5n5/XR9aE5pZRvMyrfTI9vBrpthnyALnZHiCkuXAuSI5FZT+5z/eB2R+OGlIs8R8mCtJN4/78@vger.kernel.org
X-Gm-Message-State: AB4q+uGLxeIpmhZWNyc02+xsqrc+xw3ggl5dYgThzE1hamCSQO0YujnR
	7KycowXsWcYJp5cOlma35D2+C9XHmzUqW0pKutHQhDpWlzY07SxSLYH6huzzhYmVaavkB6M2fUi
	ZQbc1uxylTx6lN2sM7baLuq8R7GmUXt3T125QkzaXJH0QhaP9oju84Fo7+CuNxN/Y
X-Gm-Gg: AZFdTZfRJ8DnNxws7FA2nZHrPy+IYnTda6yh6cKL75ncOnQLdqcFD/mfSnZI98lZdRn
	xp7In3k8z6GOtrKhrbLicYirXgAZx5HuiNOWNTWySEn8IRvS6pYVOP8PXFk99gjUTXXiVjOXBXg
	agI0KAkk7Od3EgwRYTp+gOliaY+P7yrZCoEfk50WRUGD2dzyLyiDE9yfxladDVR5SmkOlf8RhRd
	p4T7d29TO7LusV+o0mwThMVwJJd7tdaQsB8WrAsY47+uBv2OoTPFBeUInC5b0IHdY7AAF+rU8Lv
	Pe3WENAYBcwrAJGXsGy4aImBCCrx3b9+/kfDfTvFD7kyD2XbHbMUhui6C59KixAHgvD+Kn7p/v4
	nh0tI1BNG0HMQHcmU1AzYGsfoXb5yY2bXYb+9z/Ph572RmmrBkKnBwjEckFUO78zOLpl7SpG4VG
	vE7H1mSP6VgwoecWm3TWK19qTwHw==
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510885eec.4.1798545527634;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510844eec.4.1798545527008;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm57419010eec.11.2026.12.29.03.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:58:46 -0800 (PST)
Date: Tue, 29 Dec 2026 19:58:36 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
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
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Message-ID: <azOgbGneVJONmj09@QCOM-aGQu4IUr3Y>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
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
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: u1tpLxDDFZGQzkqhIQlPtAgQnwYRxTUA
X-Proofpoint-ORIG-GUID: u1tpLxDDFZGQzkqhIQlPtAgQnwYRxTUA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX11IAD5o26ywE
 AcZRH/Ci8FMkShb6NAzAuN+4gFVS75M4WoL65k19XhaWrLhMehBbaDMF7FnsFY/ManHCoJ9+Z7T
 zjFoALU38sWUkFHzTDwFHTAKzhd4EzuSkfoUsOryd15hUV60sA0oSq+03FaH1QrZEP3v3Oal8MT
 8wcZe5OrqciT7Mx27pCQjQYkZHTkjjclULHAPfPYsiwP19JgKHPcDwc0GA6WCl4CxoVjZth4ujo
 tOfiIIDUj1c3MwZf2Zj8QyIREWEK5u9+EpCEyvDOqo1ZYgmyHW4VafarhiTfCa+b6Gl9OuCsAIF
 g7iQ0yHwT3gLe9Ai+S74iwGADds1nXZ4aaT60SyroCPsTUNPMwEcA7V2HMK+WpK5fHvuMXJkCCG
 y+BqCfnwbXy2/TiR+2KawG8CpmsvjE4brf0fvjF69rFbwXdAcLx0vhKti1k4HMSdAJdQkEJBWNv
 RTP+DXF7UX2nvuKCDtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfXw9R11o32DUhV
 lA5ctb0OBFzXA75f9eXMf1A9NCT6UL7AHS6oqYifqUFN0Z9rjH0HgaOxP/9w/5ehnhrG5kgv0i8
 qrMKO4TuCPAmcRJTYdir7G6fjGTuO+c=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33a078 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=46VV1S9gDMnkbAuyjesA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290047

On Tue, Dec 22, 2026 at 10:49:51PM +0530, Mohd Ayaan Anwar wrote:
> Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
> registers through a virtual MDIO bus. It has a very specific translation
> mechanism to convert MDIO read/writes to the actual MMIO location.
> Additionally, ensure that the accesses don't cross the 0x5100 size
> aperture.
> 
> The list of implemented registers in this IP is added as a comment to
> make reviewing it easier.
> 
> The XPCS provider owns its CSR clock and keeps the optional eee clock
> enabled for the provider lifetime.
> 
> While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
> even SGMII, the current implementation only advertises support for
> USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
> flag to select it. Support for additional modes is deferred until they
> can be tested on actual hardware.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

With this series applied, my Nord RRD board resets during boot in roughly
half of the boots. There is no oops or other kernel message; the board
just stops and XBL comes back with a reset. The point where the serial
log stops varies from boot to boot.

Setup:
 - Nord RRD (IQ10 RRD), booting at EL2 with OP-TEE, U-Boot on UFS and
   GRUB + Debian Trixie on NVMe
 - next-20261221 + Nord patches, with v2 of this series
 - The same setup boots reliably with v1 of the series

What makes the reset go away:
 - modprobe.blacklist=pcs_xpcs_qcom
 - modprobe.blacklist=dwmac_qcom_ethqos (pcs_xpcs_qcom still probes)
 - keeping the XPCS runtime-active, i.e. never gating the CSR clock:

--- a/drivers/net/pcs/pcs-xpcs-qcom.c
+++ b/drivers/net/pcs/pcs-xpcs-qcom.c
@@ -311,7 +311,7 @@
                return ret;
        }

-       pm_runtime_idle(dev);
+       pm_runtime_get_noresume(dev);   /* debug: never gate the CSR clock */
        return 0;

 err_clk:

What does not help:
 - dropping the "eee" clock from the xpcs0/xpcs1 nodes
 - disabling ethernet1/xpcs1, i.e. running a single instance
 - removing dev_pm_genpd_rpm_always_on(dev, true) from probe

With some debug prints added (__clk_is_enabled() on the CSR clock after
clk_disable_unprepare() in qcom_xpcs_runtime_suspend()), a good boot
shows:

  [16.261689] 1a14000.xpcs rpm_suspend: csr_clk still ON
  [16.262115] 1a94000.xpcs rpm_suspend: csr_clk OFF
  [17.479797] 1a94000.xpcs rpm_resume
  [17.480510] 1a94000.xpcs R 0x0008
  [17.481231] 1a94000.xpcs R 0x000c
  ...

So right after pcs_xpcs_qcom probes, SE_GCC_EMAC1_CNOC_APB_CLK is really
turned off for about 1.2 s: the XPCS drops its reference, and ethqos1 is
not holding "pclk" at that point. ethqos probes from the initramfs at
~1.5 s and defers, because pcs_xpcs_qcom is not in the initramfs and is
only loaded from the rootfs later. Once both are bound, the clock's
enable count is 2 (pclk + XPCS) and stays non-zero.

My guess is that something accesses the EMAC APB space while that clock
is gated, and that it only hits on boots where the timing lines up. I
have not identified the access, though; the serial console does not get
far enough on the failing boots. As far as I can see, v1 started the
device runtime-suspended and never toggled the CSR clock before a MAC
was using the PCS, so it would not open this window at probe time.

A related point: as Sashiko noted, xpcs_create_fwnode() creates no device
link and fw_devlink does not follow pcs-handle, so nothing orders
qcom-xpcs against qcom-ethqos at probe or in runtime PM.

Could you check whether any MAC, wrapper or SerDes path touches the EMAC
APB space without holding pclk? Until that access is found, it would
help if the XPCS did not turn the CSR clock off before a MAC holds it,
e.g. by not enabling it at probe the way v1 did. I am carrying the change
above locally for now and can test patches on RRD.

Shawn
