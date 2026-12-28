Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448179;
	b=zKfsTEpjFMRBjHtXw2lH27tLnJdh07BkfYPlDmEWt7aM9R5FnYNh9i/bZEEn/vXEfzeC
	 41f7wbnCcywBNAcaTAJmv3BukmQhFEcqvSY8vaspk7wtPF+S6A/6dg0wpCOBBfLAga8cB
	 zhM3FDA8N6ARHQMCFKUTnj0YZbVeloxUyORyu3vpSJuEJhKiB5us45HE0cMZcOFVwba1i
	 hdtjVk+R6XC0WkWRkknhR9BHGJOcFrXE/SR1BwclMbfz1nFGW7UNopCMdguMkfykezBbF
	 oQMooPGAEjK9dJEOnoKQdNTT+zDQMOGALuLs2+BXi05ce9p4GAGOBAmAe7i4H1AXfcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
	b=nRqo42BESs4Z0WKte+3GwdpgnHaUobAWiInr4yTP3NxSJhumyX97NNSiNd1ZHhPEp0ba
	 ot0q872Hqqd37pBQic8GIOmFS0HsGffnLN6A9ZoGAtKeJGsO+NYiKEnwsNo0/zFG7ADYG
	 8OHJreCcKAq5jJHS/PnoZ89MbTZhnn4HcdrgdULlK0zinxaQPywStyIjjYTF1AjW20Twk
	 4Crtfh+sly89p3EqwTvJS/ZwNKMl3t/6W5bggHwMmYQhMGBDn1arkan7WVJYXmK4L4Iaf
	 Tpq62fqo+kLt92SSIdtm1bxVAqBlQynCtsou+gsFdN5ZoLTPZTNHK/EHnLfKfyh5Jtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF6A606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxOC3495457
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fcrg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so4998058a91.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448177; cv=none;
        d=google.com; s=arc-20260327;
        b=MxyApdt4Fr2gb9FRCgtXzB06ceMpgPmg2L0rKx/Md5b/aPVDV7jAjqAZnJL07IKnHi
         ZVmCtoET2/FdXepAoAqf3RvhrungtKRTcJCozODPCcC2VxkQusW7x3U2MdHESuK6fpLb
         zsD9GKGRppA2x/dK0MKYHavWSJTRE2X8dUg5Z5BJ3MQd/e8elUgPAW8sshUE+HV8ZZaj
         vuSuAhID6biWkNnaa3RLRMQGLEML3D/XDawpZtGuqchuPaOL2K2CcPV4Q36qoR5McA4u
         gg/7aN43tkbCrwPifC8OG3zLYXr0fBq3Bf/x2S3RG8PlaQK7VolHnsEZxJzZRIjylBUC
         pUYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=qzBoQ6ROAbdeMxD8XdG5qWGXjtTYpqEoh6YWdPJWyL8=;
        b=nxusykuwUkp2vfLFSETh/ahKKbtAM1z+ZmMXxd+1mFoFEbKMs0TqknYGPyobTY8zSx
         mxZZvgeLVOKU7djP5uXLFYT9zrG0zcbKkWdgR1Tw3+drbMYdmc/CZAvEj38AijndyxzB
         w0PBVfBI8aIVsYBKQNBpIqsQfqncSz9p0DVDqghaWAbxySvpsGqCDkKpcNiZTL06/k3Y
         YqK6DSj+IdOPC2HSWWd6yJKbNQeDJNiP3Fsq6ZLvGx/yp2d0XQrIjyA0vDhVk8/CP6Wl
         hH4y4mkI1Qu2pcR2uSGlh4xaVVAtnHa/dTN9ox0mtCQpB/wuN5VtNyENtIiy7TPdVhp7
         xX5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448177; x=1799052977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=hrrEtnlI3N9HPqyhJk0KKuKWHyKKOCWfS2PDEKpkQbItQrcmsIpzIGeXB0JRrGAbDF
         CXVK8XgGZIWSZi4bMOLmAb1Cl7sOhWewYfQKkHF5h0n1j+LD3AdYEET0Uj/HEO722fQh
         lOa53lRPlUfH+yDGNdWrpy/0rrgcfVpGvt5NzTZpLFO7L+B2o8hFOiIbfo/XwrDwwik1
         fW0zIYMtRhqAwFXLW7FykGt70aXZ2Rway/TXqmyhZ6tt9MhVJZpNggfy3FOfDPOYjgry
         3s55g++BbO6tHZzysfeX7kn7iEb2kym+DbnXGZ0QTcF9iCfp+ByiXFgOA1yPa9UelQd5
         TkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448177; x=1799052977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=zxr66BuUxEOyd/qcwaeTjVbdTnj2ylBGSsm3I1xemEftYuxGFPXqPPR5d0OJjj5+ot
         UgT3Boy/z3ZUq426VXp3rOZUhn274X9n1JjYzOsTWnfnip5r/Gad9KN0hKL7ceI7wYCR
         s4qn9l/obcYDv2kmz5sPhgoatMhHgcyOifBzURnZ0Qkf7ypKvqfv+bfAyPzURdtGp/g0
         zxWf9NyA/NpgObjQN1AcAyTC90EGWLAz2dJmwsBVP8xHdoztS/vxZKZYAI+50Mm657do
         sf98SM0vStIWht/qfwDsHN+YbA/k9Fdb7NIZnlzam5BU/wD1VgL7lFJG6XstG8g3Ip6z
         ZwFA==
X-Forwarded-Encrypted: i=1; AL+hErFfjCp+8nZtkmc1IV1gEGXUXkVBpIG1vY+ZjFL0cZIzZ1ZMubNPJ2Z8YDJgWLZzCeAtFU8MOadsTftv@vger.kernel.org
X-Gm-Message-State: AB4q+uHO+C3pkcciF0aHdLDXGfOKepAVIwZEzfOgQoXCl442TMPB3WN6
	hl+dt7hXHVRzpB/xvZRlhEYBv6y1WEGGpD3UaJ2uTWmNy+6FRMTqC/lQoGQjnBlXpr3q6po3IFi
	eHWY2HENTBHWBYA4YMPKKNKPVF/OgLPuD70aQLcHvxPw8rpud3SqpXhw53SZ94LcH88TcczwH2H
	J0I3wLG78tZ2KwGGQ3NpO9ikQPrDM2ATTz/j86cFk=
X-Gm-Gg: AZFdTZdABpOA3bTK3DZZLmrNZc6Nw21YcUpAT3wTokYdPx1gwHsav6bvfhdbML64ru5
	xCQokuo41r9U9X5LQItQQ6AUJuqEYfSSxemr2+dCM983ly4iQn0caoxhDcHU+GDctKRZ2GQnzLG
	ZxMDxANrbLd9pLH211VxqnNWp52ILVjGgHMJZvqMnoRflbFbOJX1bJObLceFXUsBogPhaM
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626645a91.38.1798448177498;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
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
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: AzCb3h_hdxP1ITSfWY889cw_YCHV6XbL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX/CyRuqZfUgkH
 hA6PxIlBTWwAg9Twt9viGvVCix9txTTmvwR7YSR00l/E6JXltTdcLx3wDbq95R/aZgNLPRk6tcB
 V1/jT6Us4eJdch0iw2JxQ4QDWpkKTSSZHv4sBGfMIzJw9BrJXNgYaKHsF6ErDLVKPhFUlRChyCP
 FPGjWpYuCdZa/YsWNJRkL2Sa1Pw0l0ZIhYDhZyhTF2/XDR3XrW40U4IGkVRoXJOd7AR9apSe8pr
 OSVJC4ihJtFhMJfnOs+t4hXQeI+WyOZJ92INi2Ea/hvHjOQ3g+xCQuZKFyU2B8zSVPA5HQUi2Wx
 v8/fzeGNv/A1rdeyiXYCJUYRIB0uKzmMM+/r2vzrIfQhIQuxfZkUmTeLQaZIc9f0TpZNRhEvnhb
 ecRV5Of4NR4urZ8btUMur5suV9zNIcqjKtRl9jeL9BPMg0gWe3mJDy3V4PnZm4bwoGBa9674oss
 mSy1NDw8O1YwnWiBYUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX3lUcXW+NAA9v
 URPyUJRAxXMtz3aDMpzUdmXhoXmNTy24/U5cICqlvuJGDVSGV3sru3brvznjGEu065g93nykToj
 FMJ4yrQQW79FQ/a+9KTzFr+xsNycCOA=
X-Proofpoint-ORIG-GUID: AzCb3h_hdxP1ITSfWY889cw_YCHV6XbL
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Wed, Dec 23, 2026 at 1:22=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>         case PHY_INTERFACE_MODE_SGMII:
>                 plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>                 break;
> +       case PHY_INTERFACE_MODE_USXGMII:


 USXGMII needs to default to phylink in-band mode on Qualcomm Nord.

  Without default_an_inband, phylink selects MLO_AN_PHY and disables
  USX_AN on the AQR113C. The PHY still reports link up, but ping does not
  work because no packets are received (RX remains zero).

  Setting default_an_inband makes phylink select MLO_AN_INBAND and keeps
  USX_AN enabled. RX and ping then work correctly.

so
          case PHY_INTERFACE_MODE_USXGMII:
                  plat_dat->default_an_inband =3D true;
                  fallthrough;
          case PHY_INTERFACE_MODE_10GBASER:
                  plat_dat->fix_mac_speed =3D
                          ethqos_fix_mac_speed_usxgmii;
                  plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
                  break;

Thanks
