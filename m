Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832911;
	b=UOpma3m4LUfjgOJHJ5JZLzMKlSTJ4FjOSZqdTA6d0c95U0fyYoabc6Q1tM7icZhFduLi
	 DE39RMbHTjXw2y/h37ZIONPSjmjARpND7Ro+5L7WjeZ12+BmoBWf9AA8SGofMbM3wsXWQ
	 XKpMf/9ogXCHGoL6Zmq2KiDIME/gO52zzh5pi7KTk7zsy8Iex2xhphcPUtpzu6P2dr5iI
	 aRstHiXBw8ZjROeL36hAYrREoHKFeToDCb3/nuLVUQ3ldN0omRwYGtLQLqirlPElpWfa1
	 d+HHtqA/aUXe8hp5MLmzcV3C2YhFfP8+UDE8jL5S3V2dsSDyToK06eZZGNFC2FaR6Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
	b=W2KIM1ziF6w0JXQgRIw3g9Q4nfQ+4Yv0OpX6Dthb5euhV61HGfLO814vt9jX8X41FSZz
	 vpAQ6y5Bu3RxpVLFz/hmoeC1B0dWfAq4Tef1mxNJHWo0a/By+fSFg7O9nbiWlzhS+SXn8
	 W/roXSrrPGrb3qmbpgvhATDxGPeL04IYLVNUDmvIHT3wFaMHQQQ89oGCLcNoyt4s1wwEW
	 VxJUwmb+yS/hLaZMCpf+F3YsDjaGgSW12m/0FtEuH/9ePuBU7edPt4bCMrp6gp+ZjxKTk
	 EYnLk5MrJKOpgaS4HfJIugATyxHRB0z/+bQH++8v6biLVrad9moF1w8hBjcMa5xWYnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAonejFw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PyHXrEOV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BFF606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BFF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAonejFw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PyHXrEOV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4alrv1414544
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:01:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=; b=ZAonejFwM989wlbJ
	gE2I443s4boUQIlQz12I96/5Ev/qXrNVCOnfcGzs2898XIn6QK5NcGl46iFQmsxO
	hiqrVT6cevD4BlTKnkhgF+aoX8qot5fUz5QGB+0MsgWLDOVjKTMf1uCckH67Qven
	utPYiByCn04g208ugUfO6EcN10+1RbECkm8pmUcw2IrZytODZhkI9F75F1snUjsr
	4Q7H2UPAcMW93xtlbW2Lx/JvPAusgil1syU9zavUnYKvS52QTN6d2z5j71PvmOmQ
	IZbmFUav2nHEn7fuvmUobNdF/C0w2w82Y20b7Ul7crD3/lWFp482D1IRDNf7m6zq
	z71RUQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544vvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:01:50 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-681d7625f36so2319046d50.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:01:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832909; cv=none;
        d=google.com; s=arc-20260327;
        b=BHQYZZ6gdaT5sTK7zYVwbcANF7Y1dwXozdHAY8kykof33DrnRKqXja584P6VVF0IcT
         KoEo/DX1xOno9XSnxXafqif+2iMbOMWT+0EoafDpVXF3mXla/uioJLLIWreZElqjsAd9
         GRebyNA/V1nZpQHkwWj68TH0nqIs0DWTvZFGHGVIYKNuMcG2tkmTBpvOgO45SAySNhS6
         iMUW6WHnqKrnzuJW+fyJDIt5raqDMl2RCMnBTgrbw/fcym3F6z3e5yUqDIS6kIn6AKui
         C/1c05hY+VBpRGKA8sdd2wtVHGQBbh7cScl19wUA4Ggc85vpNlgoQ+wp2UPTZWBbFIbY
         LwIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        fh=C/4fX+K8z8n+qy8BMcjRW6wGHcx6lP2GiLVJZw/rdD4=;
        b=fcIar/YP5NNQNe+vaT7+mpOp6Ic52LdHEicwcBIvCtr2tKJgJER8MJ+0n5v3twkBes
         a6Vl5cF9xxpyXBFiHKMimO14lZgx6GE+SpToq07DvuU4PDvB1DSyhwi46RLP9XnlLbDc
         E1ggCGDtpaYSix8zcuB5Z3vl2DWuVITD+9oZPpMP3e/56SCH14fiaHueu/RzG06jI53p
         Gc0AUZhlosDHT1VVlOtYi8weLcinig87vcpQqpuc4/9T3qasUtLs/8WMUMfmbZvh5bvT
         PUGZbe/DM3+LzdsRp4PKTZNAQ+5dbE0jYfMLZYH2TIog8CG4KB9dG7nijhxQKhuGBLLR
         jsFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832909; x=1798437709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=PyHXrEOVdbjmQZNXG06ZczEahFECXUgyDuiURq4W/eD9umtBl8oQjdMSZdKmGIo5uN
         k3mnhkQ8p6gUzRrjQ57ye3TeCHnRdQZb9hIrHiAEirTxr9haVJZ9IDd7dwLUA6UmSuB6
         mcxTYtfzqN2P4MCUa0oF3d+0JYsUhB5RDa3mViavb4lozwMQfvs/tJ9a0FvnUBmeIZEY
         Jyg2mDbCuC6NYXY/boTPf4P5hMLhrnuQcmL018at/DfKY3JizOAHbaS19D/jXeCo7wdq
         DFBpSaT1G4siIXhOEf74lpHAEjN5VeLTJlTwmAE4eDVu1UtzAB/ffBGTHPHe7wxBDoNg
         xO/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832909; x=1798437709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=YBIfy8k/PEnabarACzZ6/BdmQHoVHyAjshzuYXckwIDVRS11rA0fH7syHPwg2PWfJJ
         /ZdO9XDwjqifK5f8XLoeK6UfPknZNKILwk80BvaOIUxJ2StlHhE3BdfYcnslxoZPu8JG
         T+wtWqsH1ZDvBQw+Ee0ztFzdMaonXB87GYvXmxosVCa1YlqvMuwQuW07YlM6Hk3DFQzr
         hI+kUeEcPbreZKVeKFjVtuaLL4VaMUwkaXOVi2LBUHf1Fnk8h/V7zMa5qCIKERVlk1GH
         FJkP88Iz0l3Gxc2T0y2upJw5ySRDH4xW4Z6ixLttTjleT8SCE08MfdHuvbmgw2A7wLNS
         ulZw==
X-Forwarded-Encrypted: i=1; AL+hErG00Ya3KBVIXJ6hs8cT3+oglP92MJCg+NHyIhtWE6jaQMOPNu+z1YWiyMmO0KuAgqOn7gcB7g6k6bza@vger.kernel.org
X-Gm-Message-State: AB4q+uH+vBlt9N9Iybj7uSeyRyMds3Jwyl3s7ExcVxlq2n93pDTteJqc
	d95/AgQ8Ks60yGqkmX25YZOHZo1LaUS34C4V2zUSMw1+3cAHFpBnUapqiDnemZCmMrJ9wpVsn4V
	3EwvwjqRIVpn8VSpq1wwTzLC8SUMlCc63tU80nShVGRGwkJjaCC/53EfV3nMhCq9cNDebV5c1oZ
	fBg1fpmqGYYZ68QpHjoJxD+m+ByopetXC8bLqRVWQ=
X-Gm-Gg: AZFdTZdXVk5ucPhuOOrQLF+SM+/UOALL3hKSQmIife2tGkFUaOup33/a9QFGrl4b4aC
	g4LdtJGKENAU39TlmeWcp5ichiVxLvLHZknVMX6xDT8+hjIxtotvSJCz+IWTCRP3mOhpuQuLUkp
	vra4ajnOpzvK4Zu3Iz4uHJSdCnAX12WRcU3zsO8Wj9ds+F9BC5HdjU2T3nKV8zPCFlnak7
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id 956f58d0204a3-681da664cdamr1455540d50.99.1797832908977;
        Sun, 20 Dec 2026 22:01:48 -0800 (PST)
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id
 956f58d0204a3-681da664cdamr1455533d50.99.1797832908520; Sun, 20 Dec 2026
 22:01:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276961@kernel.org>
In-Reply-To: <sashiko-outbox-276961@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:01:37 +0800
X-Gm-Features: Aa3M54qXl8jU88f-1iAIE2ETNaViILfJalaRLYyqHqPGkW7rL38SW4QC15eVG_A
Message-ID: <CALEwO==jkNXg=SBs+mhy1amU5y7jNDZkbJDzS96_XZNkgOLHzw@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXx1qbW5GqivvT
 1Z/iNvASsv4q+1xZzqkBWVZo1YCsulqltkCeoB+WQ6WFmEaSoNnBMuroIdtlAvzsJGMkOSjTJUS
 bay7pUCoAe4oG0invbmz//bCwh2l+cQvllpK634pHJxvpirD4AkJUCmdqhUms1sFs2FW1cqnACl
 JOq0Cakuk19ZyZfQ74QoPPNC4BK73TCysfBp/l/VUEu5CSu8dNP9ZpkrtjGjWt5ovdUMtcGrCM3
 gHfl7aTpQ5sH9OUlstz33ZuYdWbcLr4YrVeTZWsQ0TfacQRdqg/Yb+yD/xCAQbF8yl6pMvG2pWy
 y0Xnp+/wdKDNdgGzbMLDs5Fu4eb+Imld7HcvnyEgXX7+B3W/Fd4Ac69zY6aNiEU78ScJIRnoHGf
 IhlU0qtnLgBHA/RatgZQ3BwM5SwuE89h8plBOIJWKlZYwnRPHIwIFwrIY9MgyouxDB7Xe3kzfpg
 S00OpLpZD7SHnNzat9Q==
X-Proofpoint-ORIG-GUID: -DYDhy_VL21pmQcFWDqkOub17-B1atPf
X-Proofpoint-GUID: -DYDhy_VL21pmQcFWDqkOub17-B1atPf
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c0ce cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=IkhkbUSWLHfydMOrys0A:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXw+FmSVJYTpTq
 92KLXeLPdq5WrzW24eicQ5Q45fwSvFYDw+lLAfrFTA5DIg+1f2DFjRCZKzf3mPvfyQkK9GH8Cx1
 5BQOULKXpog/PecUua+syHAm3uWbbqs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016

On Fri, Dec 18, 2026 at 4:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: qcom: qcom_dwmac_sgmii_phy_scmi_power_off() leaves genpd
>   vote set
> - [Low] phy: qcom: missing dev->pm_domain check in
>   qcom_dwmac_sgmii_phy_scmi_probe()
> --
>
> commit a49f44ffa2ec2415ecd5295633a7cbf782b43093
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
>
> This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
> with the genpd performance domain API so multi-domain SoCs can be
> supported.  It also adds power_on() and power_off() ops that apply the
> stored speed level and lower it to SPEED_10 when powered off.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index 81bed5702bc17..8d9218d9568de 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > +static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
> > +{
> > +     struct qcom_dwmac_sgmii_phy_scmi *priv =3D phy_get_drvdata(phy);
> > +     struct device *dev =3D phy->dev.parent;
> > +     int ret;
> > +
> > +     ret =3D dev_pm_genpd_set_performance_state(priv->pds->pd_devs[pri=
v->active_pd_idx],
> > +                                              QCOM_SGMII_PHY_SCMI_MIN_=
PERF_LEVEL);
> > +     if (ret)
> > +             dev_err(dev, "failed to drop vote on domain %u: %d\n",
> > +                     priv->active_pd_idx, ret);
> > +
> > +     pm_runtime_put_sync(dev);
> > +
> > +     return 0;
> > +}
>
> [Severity: Medium]
> Does qcom_dwmac_sgmii_phy_scmi_power_off() leave a non-zero genpd
> performance state vote active on the domain?
>
> Because the vote is not cleared to 0 after lowering to SPEED_10,
> genpd_runtime_suspend() saves SPEED_10 in rpm_pstate.  Every later runtim=
e
> resume restores it and sends a redundant SCMI level_set request, includin=
g
> on inactive domains in multi-domain configurations.
>
> With the devm cleanup action removed, driver unbind can also leave
> genpd->performance_state orphaned if runtime suspend has not completed
> before pm_runtime_disable(), as genpd_dev_pm_detach() only drops
> default_pstate and does not re-evaluate the domain state on removal.
>
> Since scmi_pd_set_perf_state() returns 0 without messaging firmware for
> state 0, clearing the vote to 0 here and via a devm action would avoid
> both issues.
>

Yes, power_off() only lowers the vote to SPEED_10 and doesn't clear
it, so runtime resume restores it. Same issue as in patch 3, and I'll
fix it in v2 by clearing the genpd vote to 0 in power_off() after
lowering the level.

As for the devm action, I don't think it's needed. The driver only
votes while the PHY is powered on. set_mode() just stores the level
while the PHY is off, so if probe fails the vote is still 0. With the
fix above, power_off() leaves the vote at 0 even if runtime suspend
hasn't happened yet. And on unbind, the "phys" device link created by
fw_devlink unbinds the consumer first, which powers the PHY off. So
there's nothing left to clear, and since 0 never reaches the firmware,
a devm action wouldn't change anything there anyway.

> [ ... ]
>
> > +     if (cfg->num_pds =3D=3D 1) {
> > +             /*
> > +              * The device core has already attached the single perfor=
mance
> > +              * domain before probe. Wrap it so the rest of the driver=
 can
> > +              * always address the active domain through pds->pd_devs[=
].
> > +              */
> > +             priv->pds =3D devm_kzalloc(dev, sizeof(*priv->pds), GFP_K=
ERNEL);
> > +             if (!priv->pds)
> > +                     return -ENOMEM;
> > +
> > +             priv->pds->pd_devs =3D devm_kcalloc(dev, 1, sizeof(*priv-=
>pds->pd_devs),
> > +                                               GFP_KERNEL);
> > +             if (!priv->pds->pd_devs)
> > +                     return -ENOMEM;
> >
> > -     ret =3D devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_d=
rop_level, dev);
> > +             priv->pds->pd_devs[0] =3D dev;
> > +             priv->pds->num_pds =3D 1;
> > +     } else {
>
> [Severity: Low]
> Should this branch check that dev->pm_domain is non-NULL?
>
> If power-domains is omitted or has more than one entry in DT,
> genpd_dev_pm_attach() returns 0 without attaching a domain.  Probe then
> succeeds instead of failing like the else branch, leaving a PHY provider
> that fails every phy_power_on() with -ENODEV.
>

Right, I missed that when I dropped the OPP count check. I'll add a
dev->pm_domain check in v2 and fail probe with -ENODEV.

Best Regards,
Jichao Zhu
