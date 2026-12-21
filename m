Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825389;
	b=xx1MKGZ+Bz5w6fk3ClShUHoCnQsARZ6G6yDfZsLxH6FHqUZWDf3HU93jKPQXeMx+m9l0
	 LiKnQr7GAY3o3n2aZzrde2PoR0nu3eyuAESzmfa4CgDs1Ld1wqMTMjo0OLRndJzGFdQVL
	 j6MxLYcYsvbf8Ftj7XteST5hC23TCykVrYUZVG5s5qp+ytnQyypUl62yaEdo99A7KhoW+
	 Mawj4UqMrCfFLgGbvNQy6PPGNzCnXwXRXpIWYU6r/fVOnulv8FhW72OgdPRr3NBoBjdWz
	 Rm3Shy43XIZqULwC/L/J/1yAVkJUjruqU698ZjzanB9os8qbiwjcnaq0/pSRRH8uchQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
	b=5AF1gOO0NXLj21+L4Aan+bsVan+3RJ2kF/2LssCZiAf8MU1h5+r5LdOmtbSAXF/ub+Py
	 a0HUo4d6PVlSZRQuZbE9vt0TM+tABKDwBMMNVheVUxJ07J1xyZqKm+G2bSXvt3xidhhGs
	 eMLtPSr9+72WdDyjWXOUHis08thi8i5pP6fshoOYeW8rAtkD3L1A6FYABWGdlz+4wAT4T
	 zCkpwyTeLsAryIRQgwWLY5YQPlYJIU3TRXOj+fhm/ssve4DTv/b46Wvq1ctWYae64TlN1
	 8wmVOhKv6JilsQTdET8m4r8GD/FsDgr/HnzSodjymFlBzM8q6ge3QlpYA+GwU4vrr6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N482ACTZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmAbRVKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F216606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F216606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N482ACTZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmAbRVKq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v6GC3127923
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:56:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OQKrIL84X8gOWL6M7HwYauNW
	o0SvAhWdkuzyerdrqf0=; b=N482ACTZyVXWM/NSKJp5OTr9YxUeDJtK4Z41NZYA
	COypQFhb9F+h0Q3/b5RZs1nMO0yAd4BgvJypKUvVlWDinpAAkl/cJynHrUgmj+6x
	p0F+J51ITIsnkwVutMhtjtxc7qHnVSMRITKiB5VcjWKTCBDkkJa9uX+5age5WB73
	ALMBe0cN15kvyLAHO2My5hLelLh0QxHU0CEf2gHBu/bXhdRsch9s8mvVdhgbXq2A
	O+dg+kKJ7i6bO1KX8/EXDtR0UT3ghsFz+7qgTzx9RYMN0UHSP5Holnrh0n4+kQct
	PMHJvcdEhLOEX4+7Fhlu3JOWrPAgK7uIJsgiaObvZ2P0bw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4dc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:56:23 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-681fa0994efso450549d50.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 19:56:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825382; cv=none;
        d=google.com; s=arc-20260327;
        b=I2aGHu2+iDFz17aGRCRfpTEhDGYtd2BQnRzB27MoJSZ+//0pbpi+l+yJNVltaqumHt
         DD3RSXFn17yVcUfStozB33EIAxkpDzSf4my7TC33DrjO4BwMrg24xRXTyW5NWvLTAvBm
         4BphHilqDMzbukvn3RzJ/CgI9wzn06s8evgIis5c5J6QVPNiCcpOVaK4BCPN9zaVTIoC
         /LpSTEPq+xWhkMDxEHsxCpCjW/F8BcBQiLSBMw17QefT+1BZMt3OUEDEvpDk4L4xKg8f
         6xsS4VTuq/arN5wa4RB6IEC3LSFYYzdittbqYNok6YxNqUMjidC9tcznpVsCGPZSFAo+
         Vq+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        fh=FPahrbI27GCnzRu3X1Cbux46fOPA0kXTrSFwD/Vcuk8=;
        b=aMQEHxtZ67vP7UdcdZ5OwWjPzeHIRUyuOHtpLQOfhQvg53awXd7IJLzHbfJtTmBONl
         GC/7sUHLsIcfNXrZ7RKMw7H4VlFjholA4DhyoB8Q16Ux2y4+Tz1mzHOQVevDyWEbBMbI
         EOOThBZLiEit/6TfmtvvYj3ZgIairwDAaVgm9/3M+UBDyZbhXVxsX87c/nSUeU2XF7PP
         xDt7VboW6LYUKMRs6nU0gX86MY22CwImWN0C0lh2QfHp3EBU/vhMA59bMI6aX2olvQlS
         IHyui0Ufg73+CO6RN9x/KjWTIi+TdS7wBzNH6HFoCXqqXrCFZpFh1FCdfr88qm8SLUec
         8caQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825382; x=1798430182; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=OmAbRVKqI6BgfHzg1zoN+WvWUvpZ6qZ3AK6NvgQNBvXGwkvssZzndm1N43FJS1Pquw
         e1CQYyefGnp0RNsrvcR8Jn7v7Y0VJmfZvpTfBrNgoDqRRedyNpshIHUq/pkja5DpXaIE
         9/MZJUYcLYW9DhG01PBLcN85ycshbdkJQtmgnVR5KkVT+HM/ijVf2rl7cCqUJ5nIxedc
         XiqfnRFZHVbdAJDFov6wKA0SqD/MDHxiDMExHM1r04XqcwGvpZi4+iBewvQ+u8rGeZQB
         UHnu0botT31qXq0Z+H2HE4em4eimla1UB9DqKPx+VGlxUNOKl0WJlybhNv8BqMRlt/pd
         bEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825382; x=1798430182;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=frcFfQ84Ts8OH9TB5zTEuwHPCBgxmX0AzRSY9xPXKn33a9wnihB9VmgLRMufyxm737
         40pJF4h1klhkr6rf4H3oTnQNVaYFmAgUmqX49X7vWm5q7pL0GNNO/ldS6jtk1QNp0kkO
         m5bizXlFAd37ocL7iWczg12SwdlSMGVUNSbSEeZhPXPv3+Qp+0nQC5X64Qz5Myaf7Ow3
         9Rs24HyevX5n4v2658EDgRA2SynkXGPS3uDWXZ/RBnj4DQE8EaDaNsUlYg2Zpxw2lAeL
         xRVvKqH2m12CrdXbA4qMTZYimtdJnm4praiu7Mj6MBxdSadap9NFHuFk+1b7Td/YM3ug
         whkg==
X-Forwarded-Encrypted: i=1; AL+hErGKXYOaU9RqapNcVtIN3Cz1joijj/k4rwwZiURa+dO6eKVBtDNpkAFICITvpfzZecIndwjiVUaKRgKs@vger.kernel.org
X-Gm-Message-State: AB4q+uElL689zi4FEG0kD4KwbSgn9NGdrYXq7CakfP7olX+lT4eYpQIJ
	Lk+96QOQ8l5NWeueww2ffx0DP9M2WBSy+G/ZPjHtva5N1tcxIs/N7FTw+dvMO9bqQvfemArrxo7
	EVlHxn4cj8H6safbuhhllSxpNcuckbnu+e0Wyt90dSTNN9kGPtD3FT2KYxif2yhdtbl1OIDi6rl
	ttzn9XjrYenykQrYeZjAiTRQEa+ZW66x7BZiEc1Bg=
X-Gm-Gg: AZFdTZdDvxQ4hH7utygZresPhDY+cgliNOmvCsjuce75CcWl5ajZJf+UkT0tfYFo+0K
	tgbkk14VKwdVQFADPNRdJ3iHBtUI0+X/tNeBkisoaybq0W9Qg1joEL3rHXyIf+/4PJvurTofwyo
	IsXv0GajUYtBtRBIUmV1IlDNfN3W4Y2G5rcV99IvkW//6rJQWVL+SVBR9zWb1O8yOpf/e7
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id 956f58d0204a3-681f1f5a333mr737383d50.87.1797825381630;
        Sun, 20 Dec 2026 19:56:21 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id
 956f58d0204a3-681f1f5a333mr737375d50.87.1797825381162; Sun, 20 Dec 2026
 19:56:21 -0800 (PST)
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
 <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276960@kernel.org>
In-Reply-To: <sashiko-outbox-276960@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:56:10 +0800
X-Gm-Features: Aa3M54plkZVyVup88WRBlAGn9jVbiriGA-bMNo5tYySN5c4KwAsqrHG86DhQfFs
Message-ID: <CALEwO=mQiYGvRL3eLB2qauuOywDBMNUG=WwqcO-XSHqbNnGAdw@mail.gmail.com>
Subject: Re: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX/cWgAX/9Inyd
 1RB8SR+5OcE0FdF2g4YMA8SuCsYn9qxrUcALIYZw9vnRZ3PVNzxDdRDow8u0pojR5jzady0X802
 Ebvg5+yVMYzE4WvQMrLzPtdXiXUN4F0=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28a367 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=-4ndunh-A4MTkG9X7SMA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: P5aVSrDm85kKGdQzhuPXrbQaXByd-NME
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX4tHT9X0dfgMO
 OH/N8oyETQSM0q0gBZD4dyKZS3OsiHyC/2E4B9XSXUoGwtmJO0kK97fb3/dC6DGp5IXLtz3Bz+x
 9bpsjMYJZjehhNhmq2hXw2NNoPPKbkPAbKaDn0WHudeFeouhz6ylBTqg3l6za5OF2dJt+nFL0hU
 VlDXoUYgAc7qdtJ0r66ATbrD83cCSzY2mky0ZUfM485WnejPEPvaJ3PxkXLbK/x7LM6k0VHJeek
 rh3zybgcHRLhFsUY8Uzc8oJkd60mDZy89wwwf7Ma3KCFsEGvflFz+kupfzzeeRRCZfm/uPCj9GD
 v2Ggz3c4j9csGUAVRX+CbMaCToWshFhyKDpRkKo/racgvLXf8q/xBfOx9girwVRJuKgIWRvGlxo
 J8RiYHsr0pODrd7A0kg1jtueF8KIEBL5L/fwL6/PKGD5gvrVTnMb44a8L+9UqxMP17XCRe4FMCK
 0iR3y9i6qRFhy/7WUAg==
X-Proofpoint-GUID: P5aVSrDm85kKGdQzhuPXrbQaXByd-NME
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011

On 12/18/2026 15:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: qcom: sgmii-eth-scmi: stale genpd vote left on
>   power_off()
> --
>
> commit fe4ef1a38786a8109af213f43c4805bc6c5cbdde
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: add SA8797P support
>
> This commit adds SA8797P support to the Qualcomm SCMI SGMII PHY driver
> with two performance domains ("serdes" and "serdes-5g") and a set_speed()
> op for scaling USXGMII bandwidth votes.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> index 8d9218d9568de..e4e16f740c767 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
>> @@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
>>      if (!m)
>>              return -EINVAL;
>>
>> +    /*
>> +     * The SerDes is connected to a fixed-link switch port or to a PHY
>> +     * using a single host interface, so the mode never has to move to
>> +     * the other domain while powered on. Changing the mode within the
>> +     * same domain is still allowed.
>> +     */
>> +    if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
>> +            dev_err(dev, "cannot change performance domain while powered on\n");
>> +            return -EBUSY;
>> +    }
>> +
>>      priv->active_pd_idx = m->pd_idx;
>
> [Severity: Medium]
> Can switching priv->active_pd_idx while powered off leave a stale genpd
> performance vote on the previously active domain?
>
> qcom_dwmac_sgmii_phy_scmi_power_off() sets the active domain to
> QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL (SPEED_10) and calls
> pm_runtime_put_sync(dev) without clearing the genpd vote to 0, so
> genpd_runtime_suspend() saves that non-zero state in gpd_data->rpm_pstate.
>
> Because SA8797P attaches both "serdes" and "serdes-5g" with
> DL_FLAG_PM_RUNTIME links, the next power_on() resumes both domains and
> genpd_runtime_resume() restores gpd_data->rpm_pstate via SCMI level_set.
>
> After a cross-domain switch, this re-votes SPEED_10 (or the prior level if
> lowering failed) on the inactive domain on every future power_on(), since
> later power_off() calls only touch the new priv->active_pd_idx.  Even
> without switching domains, every power_on() sends a redundant SPEED_10 IPC.
>
> Dropping the genpd vote to 0 with dev_pm_genpd_set_performance_state()
> before pm_runtime_put_sync(dev) in power_off() would leave
> gpd_data->rpm_pstate at 0 and avoid both issues.
>

Yes. power_off() leaves SPEED_10 as the genpd vote, and since both
domains are resumed with the PHY device, the next power_on() restores
it on the old domain too. Level 0 is never sent to the firmware, so
that domain normally just stays at the minimum level and the only
effect is a redundant level_set(). If lowering the level had failed,
though, it would get back its old level.

I'll fix this in v2 by clearing the genpd vote to 0 in power_off()
after lowering the level. power_off() comes from patch 2, so the
change goes there. That also takes care of the domain switch case
here.

Best Regards,
Jichao Zhu
