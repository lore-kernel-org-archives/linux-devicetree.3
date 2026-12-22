Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922770;
	b=BH3T+z5+d2Vqfm/RAxsBLrzy1+oIyT5DiaQVCDQ1Wm2ek7mD/gviA1QqK+pDzBIKn2pa
	 H0yvkUGfUmZlBaD2KHAokHSRfOlPx2RQj7RKJUK0ccxYrDKnbxTAv5EQR5kuUNHRMyil+
	 4+fLHaciVqhfnLyTPSQxJFvnKlBIzWZ4HrXH0a0IEeDi4ChL6RB1QmL69A6y+RVnxDknY
	 JUIysChvsMuWfXeFpX+ue1Dwhekj1Ly3j6j8qzryuUi3sJavYfxwgjP9soTckyjn3gxlK
	 S7hEy2d7nO2wQ9aA4baVtjfwcQqCjj4TkWcN4JAa4jD7qZKOpdLyiWQg/PhHU0h5iwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
	b=47aJ5IIu+du9uC6ik8LKQqRtHrzC6oeGlsFYDRofUDgoJx0GQj8wQRaxF88AMjtBLWy0
	 +5aBA2K2ZrMExZNo1LjPNB+FnoAFRC04J3HJIz4+/9hKzOaI0k6q6YDHN42j0yIFssTjk
	 IDyLvzrdV96JOyaxlyAMp7w9tv16Qj1zPnmyu+NuOrEtAWaBWfs9ks3JTXallJ+7bokjq
	 4PmDyZaa+jaNJrr7jC9O7vPNhQ0TWlyJsxaX92F2Twyl9QqHSrwdG0SNIVFDb73WiqbhW
	 A+y/jx2SvlF2k9tg1LpVrpYSxWbxuxnBvGOSsU7jIwFKTCxGRQOVY1Pyh+jxxDNC5wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLyrzMTv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="juSWg/Y0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F068606A688
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F068606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLyrzMTv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=juSWg/Y0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VKoS1682319
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=; b=bLyrzMTv3h9pr8nI
	GA9F3HTSWggcThutdEBl09Fa2LPXaeAj5g83RFFHNGM8bco7l/dlPG7hViiCEQJg
	jF8fabVxik4HXDrlMmY9RnVUVOKc+rXcZbJu45Ppla08IaVBz9KMa14DoTwKp+5v
	z1US+UQTbPHeMfXos6pYa0cwlZoTCXaHDVW4cWUzaWb1YL1EULtGwYmG3k45v0US
	QUijmpQrw0lVaZHngwdyXT6sOpK6nmz8Z4wms64AWF4q7TSrPhljVZnxQwI4nECT
	AfmQBgGa+LATcnLuRiOoPTHvma9IuykQAgyNtrLiDzyJchairbgoPkjKjxAx74Q9
	TwM9Zg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyks7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:59:27 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-681e36bbeebso948708d50.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922767; cv=none;
        d=google.com; s=arc-20260327;
        b=W26JPxGC3VAVusz2jcODQQGPiSIiVrSwKp1qxCxVZPK2eug1zrl2PHlw42UZj4cKPF
         HrSFI5EpLCMF5ZAoz3UN77TJ7m7VVpId7vnlNCKEZbivyJmqdNs2yi7dDxav0j119k0C
         uS3/Dv8uc6DjdKequKG61YmZyEvuhV8iiICf7w3RND4cKV40r5xQj9xhsEwJ4DRAITdi
         KoFs9IEAfAD5GJDaDZbDc+tldqQgUO5HxsgkAWkwzqutbSSZxwadrvXAs64VkHMjN2VP
         t0QXwohQ5cFRIpJWHSnsX6+5M5T4SEFlM8kO+suvAUTAI9POKb9kWHEtc5D2O1l/25pQ
         MTJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        fh=n0JghGiaORoyWS4G4SqvqJvcTO6p4OE3kFdukrI0p1I=;
        b=rjHY+tf3p03uH73UaBGmV7F4kiWhnj660ooQcqn69MgGeQg9vqKylcl8AiRZ6BnIFX
         ovxQeMpzDXtZipsFvLFMp/yYNzOJSMKie49SRnRnpDXzN34jz9YjPU8cYjrr7rfT5gw2
         byVHSyEwGYTvwuXhp52bK0p1deqmziJht9X/2R8KID7W6E5SHSHtNq2JrdvD6v29LMwN
         ETOYqmGT8WUOo0MX/NhgSKYQxvvo0PuAd7jFyz4B67VaTAkAtyR52eZVJ2aVmzv4AF4m
         9gK7idc5IPt9xK/wFkjgDLWuMWCYoxjBF3Ejmr529OvOw5w4rLRNa/EYCN7iKgK2o7bZ
         fumg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922767; x=1798527567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=juSWg/Y0kOoHn3tfws0eWaHpn6myiMZ/wsNOVpRXDSDsTcr5mPZhjaKtt82WzIC61/
         FRjFACDWVdWKfLzQTCcx+hEvNpcqh2TeFEo7AIrZUR14wdq/39kbl3lt00nx0gFtLead
         L8/FDQZ82hpyix0mMo0lEoMmma/flDqcy/tzpHP4U4ppv/39vEQedP+gSYIE0m9VbeX0
         ZqN9aWEoMqR/Ac9wTv/Cd2AOHnT6/FdK1h5sAdNMJf/cITSuRu1LHPiI2P/CWZQhpolT
         OWXHe30a7gghFwmiFdNh8czDNOguz7bGWdeKRA4jnKkzp23N2jXWP9/SLlPJJE6bgK7C
         nflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922767; x=1798527567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=Gl+8yMe80sPKk4HSJ9J7D4YJusZikTWYMVu8g85Udaf92Yg4ynmMPsAwqROUE3ov6C
         siMBYSJMmIzqkTb1dtEIiFfI3qFhPGeGqpJW45us1kxz0lTuCadRyWJYKaiJYGwJTy1X
         KgHUrc1L+aWvRPjxj2EtDg5Tgy3xWaD8zvzm5KEQ7C62q23RwmtCRQqKKr7SMwdYUwCP
         gGnNjSdvil49LNAVcV/oOUtfrKQg1mA84TaYYNc8DeQb0zC1gFuP9e1zQDGBlWc1g9C9
         ehsaXh1cfqgKpLxUYeET6t0rAYXxoH+a/j1xN16XyVNpa6ilSiGntnJAGQuICcMz65ju
         lDHw==
X-Forwarded-Encrypted: i=1; AL+hErHBirZh9viv67UzuiMzYFk2YyAxdOsKmgJLmfFzJnHTi5JPFK0Jy34S4a/Bu0O1CgszO77weub3EWZD@vger.kernel.org
X-Gm-Message-State: AB4q+uE+f/31G91nkW2+W/F7Su9M3fsKWAlEJ8Jh58jtynT8ozOAYqcr
	uCR9sGfJHhfxuOjB1C6KIHyzY+CVXG6WtXLSPrs4O6b2acC0pXZ+jCqIcJ2WTO77iC0NrV7Ijkk
	dQKLRMWsCwMnXhqhh1V+xmubBLJnLMxJ2ZKZwuH6v+mmCkKeVlaqBDS6KbwiLIDU6qQJ9daP7Nm
	RacpAvJbDX8ueGbYMDpZsQ9YSX312ZMvcgcD+KIDU=
X-Gm-Gg: AZFdTZdWu6OCMItRYRNJTNCIzDSaAtejGIiHdahPuvna15nvucfvB2G/XhbYBR4vYah
	fLpxkwBRQvQRB/3HIZBFE5VrSH7/3Y5i9flUBUfo5urngGlxiyp3wBhHgaLTkShVOMBakxAoo3X
	ickZS6B1RrUmLWfh9lT3uLWmALvncG4VO+uzDMimdHc2/OUcw99GJ1+61STKKdnAiuh+sj
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id 956f58d0204a3-6820eb887cfmr235283d50.69.1797922767231;
        Mon, 21 Dec 2026 22:59:27 -0800 (PST)
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id
 956f58d0204a3-6820eb887cfmr235273d50.69.1797922766731; Mon, 21 Dec 2026
 22:59:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281183@kernel.org>
In-Reply-To: <sashiko-outbox-281183@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:59:15 +0800
X-Gm-Features: Aa3M54orUUUWZ3rF8_4LhfANDj5xXPApK_DCF3ElBAFJ6xguHis-r_eaFZBFHSI
Message-ID: <CALEwO==CsyqM=GsDoGhUgZ-i_MzakJYCt1BgP-yrVGaPJH8MuA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/+KU1JwinQeZ
 YCERdJNoyBkkUv5oFlf04AaKXNpmhD2UuDii70sTmVG92WVhsQ68gOTFu3b7+4I28KmrhkSduU6
 bw7DdK0qkHrkPwTwk/nNhj+GliiU6wY=
X-Proofpoint-GUID: j_oAXJV8Otq0sccmEyvgTYSUFN0RqWPE
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a1fcf cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bGRan-A8IkxxdQ56UrEA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3mDy8pN4UYM2
 5J02stl2+AojjkHHaIngXW9V+zLXXrdpoZquYO+o2TUdIs197qSrG7GlrKge851cekA4e6sfHsw
 nh9Pholuc5kKZ0NDSuGyjw6760zXekEDkSYRqFC4jAKJS0Q6+xDY7w8lTRpOQizPkeuXQ8PdWT7
 oO9fX4VG8xpFZ+VQv1JfALFOi5XTafGmCtcHMEvlM48j1G6xnefscj8GzeGYmH557LB5cg/ZF/m
 +S1SPxAKFEZdawAQCAErZuIYXPTYAeVpw8uGXFYJhxY25cPm2VKWsnXv8KauTVTIGbBBsIUFFBW
 8AhhVV8MuDNwHvVwk0kmt2BbffoyAowGj6A/9/uCAdnjt7FdpdR/GVS/zl6S4dHOMWG1yiYpJo5
 hckYcMlp+VuG+j9tzCJjxXyeyKRWY9ViLJ22sAQ2cl/heL4BqxAxUDKaV67OoNL49o2LAx6Mb3f
 ngtGe2znOgLSye3hK1g==
X-Proofpoint-ORIG-GUID: j_oAXJV8Otq0sccmEyvgTYSUFN0RqWPE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On Mon, Dec 21, 2026 at 4:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: qcom: SA8797P 5GBASE-R fails -EBUSY when power_on()
>   precedes set_mode()
> --
>
> commit 200e7184912d9c7310488a7bd85cf241ab2120b5
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: add SA8797P support
>
> This commit adds SA8797P support to the Qualcomm SGMII SCMI PHY driver
> with two SerDes performance domains ("serdes" and "serdes-5g"), rejects
> domain changes while powered on, and adds a set_speed() op for USXGMII
> bandwidth scaling.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index bd4ed0f896c61..d1263a2ad89eb 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > @@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(str=
uct phy *phy, enum phy_mode mod
> >       if (!m)
> >               return -EINVAL;
> >
> > +     /*
> > +      * The SerDes is connected to a fixed-link switch port or to a PH=
Y
> > +      * using a single host interface, so the mode never has to move t=
o
> > +      * the other domain while powered on. Changing the mode within th=
e
> > +      * same domain is still allowed.
> > +      */
> > +     if (m->pd_idx !=3D priv->active_pd_idx && phy->power_count) {
> > +             dev_err(dev, "cannot change performance domain while powe=
red on\n");
> > +             return -EBUSY;
> > +     }
>
> [Severity: Medium]
> Can this guard reject the initial PHY_INTERFACE_MODE_5GBASER configuratio=
n
> with -EBUSY when phy_power_on() is called before phy_set_mode_ext()?
>
> qcom_dwmac_sgmii_phy_scmi_probe() initializes priv->active_pd_idx to 0
> (PD_IDX_SERDES) and priv->perf_state to SPEED_1000.  The Generic PHY API
> (Documentation/driver-api/phy/phy.rst) and qcom_ethqos_serdes_powerup()
> allow phy_power_on() to run before phy_set_mode_ext().
>
> When phy_power_on() runs first on SA8797P, it votes SPEED_1000 on domain =
0
> and increments phy->power_count.  The first phy_set_mode_ext() for
> PHY_INTERFACE_MODE_5GBASER (PD_IDX_5G_SERDES) then fails with -EBUSY,
> breaking 5GBASE-R bringup.
>
> For 10GBASE-R and USXGMII, calling phy_power_on() first also votes the
> SA8255P SPEED_1000 level on domain 0 before any mode is set.  Deferring
> the performance state vote until set_mode() runs when no mode has been
> configured yet would avoid both problems.
>

Yes, you're right. phy.rst allows phy_power_on() before
phy_set_mode_ext(), and the driver should handle that order.

I'll do what you suggest in v3: power_on() won't vote until a mode
has been set, and the domain check only applies once a level has been
voted. So the first set_mode() can still pick the 5G domain after
power_on(), and 10GBASE-R and USXGMII no longer get a SPEED_1000 vote
on domain 0 before their mode is set. The original SA8255P driver
didn't vote before set_mode() either.

Best Regards,
Jichao Zhu
