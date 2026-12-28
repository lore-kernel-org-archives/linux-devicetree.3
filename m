Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467181;
	b=dd5A1qnJpOteKGuZVKdoWYcTOpJoowJW2wviIJkduFaZs+9FLFeYtcjypGL4lSCjlqth
	 uiIqNXlctLOZnv2YWHLQ3YFrVL26sDneEpp0uqpfnlZto4q4GukbxTO+gSIJtjHFoqvdm
	 Oj4hd91Fsfl8nKnYqMeAmVL+w++0haDR7FGXUKpr/508zgOFmP20EuGKqzCdHGjfKbmuq
	 azeVkxK/cPOqWpOSpRcvL1G18HtW00cU6Mtt4hvg4BcYBZ2y3tH6io5ab1mto6DIuvxt1
	 bx4lnRpr3YJODbWFEHcFUSKCn5E48LiW/JpT9hVveVCEOdrMKEIFTFxa06PxF7HkE0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
	b=uS8IJRs0Im+t9WIQaJRHD2n/RnKUfu3qRD6mOIpm+aAF6Tv70zDSaDyVqVSqgYJX9sBy
	 No+e26GSGWPAnKdTo7jzTn0L0TmAOMqnHkpFG1dVrhSejFaZ3VNIfVHL6iDxdzm07ycLI
	 6cBJ3s3HfJRPGxxM6OktSQYwJkq0w5kbimWvlDGSyRiOdjipHB44PtzKZbTDKI35Uv1tz
	 lIQ+eUJC5laWg43zxg9rPZ+PjyGKJfTX0DLwCliaRwC8OGCsKHu9Wx41rGMSxJAvtY6T7
	 upVpcGLDm9AvDznBAaFRL+aMJ7YhcWlBRuhGQyXmHLQNinXKcucbI1ydmAeigjEqFFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbWaDZhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEDC606A685
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEDC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbWaDZhM
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b92735a6a5so38394397b3.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798467180; cv=none;
        d=google.com; s=arc-20260327;
        b=UDePs3wpDh8JNSgbuFcwRFkoP7zyEIiZ2OreInWOYosiTJOiLuXatR2lexLqi3uUlt
         eiORhwRhYcy/fJrvqOEuIODmlzbrEp6uHvB3NfzhZh2TtOepQA3/XhrnokXaGP/cuNw7
         TqrngeFzuqbIvF7BmtQcAua0hjCWdrvMSqRRvU1X0v5r1P9m4mg9uhN1EqdGSApm3Cja
         7dCs3D7+d82F6gWEttJ0QpTGB9cEt+LURcbx1PlEsueABLuDHjh9+HCgyusXQm8CvrjE
         bwmWdrY7eWGP0a9VwU0sOCV5OHPQaj7y9Op3HMIPtMZ8V2fbux4GX87aib+IGM1Ov61p
         UuwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=eI8j/uUtOI1lGrH6kAItmriyUtQC8VX9Hi1tZd2eBe62vIJc/C1aVdC6Pt5lyCS+8o
         xBtm8qxl+njBwE1zjRGNKDaDaT373/LgTKQZOwht77PAHXYoDmk/tJ+/4iI9Smblu18k
         lTwcPuaq9+KgW7k0TqszHfiZjtlxZcvs81LOzKL79iFth5+zh7IqRWXmCLzwE4yPsNbP
         fm53QuhPTN+7JfzVwzoeFwNmfI6wBsR5hLPLpxQKXExsn0Zhb57Dp+Y4Ul/28gTbdNgo
         Sw65qFpz+40KLW7Ukh0Xo+EJq8W47+LyfZ2rZheD+P9YLQuIL4S4Mx4A/JPke4kvzEiJ
         tmBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467180; x=1799071980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=zbWaDZhMDDxaNRygrSWoQ636a3T/BGVnip11L3DPhguQ666wUheKnGevUbY1mpqDz6
         OPkzAsjfz0xNzFcucnOL2dDIqY3TxZtmKilt6Vvh8LivTSjZaqB78HgHIAfBlo0/lWwD
         eDsGEFSTUAZU3cS8OQxY89otjdNOZ1cK2MJXa7d92qUFlUb3aqFnx8ABJFpdX+Kxe4e6
         yERulorrFvdHOqODuc2s+kycZ31ZRaDw9IIvHSRpspQYLbbgd/58Q8OoWpQobKkcia06
         0IeLBbaMYCToQlPph4UDVK9NapvdSa0GIHaMAR2RcjKMr7iIZajP4F3yj+OXlUbKG9Tm
         PNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467180; x=1799071980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=lEdalKWx3XrI//0mPzUat6swzP1nG6tUKSIzjtyTJgqPvM90PWS3mNdYKkUjh+pznv
         qIABTB96jzOdTVA3YSh3xe2RYhD6erdagzswDU1LGag7oRZPLax8Thp2DuvZxI8cIrnb
         E+c5GWW+Th3wFV2UKrKFyr7k2T8ExGDHA+63FqOMfOU5co43KwxLip6LpSKXwax+1nPV
         01aPchFFN4LcTxtm/RfmxtNfUdOz63Xb/xGza0ceLQ9kTYCD77+aGYNF8tjtV2yLdWY1
         ql2CJPJPFDM/nv16zSRgyFK/396z08JIhJEczSzX1hqGirI9R4cAL4nViyt4sUuQ5Pa0
         VY8g==
X-Gm-Message-State: AB4q+uGOTOJAt+67zaJw+BdkpNRkNaaR6wihDsUiETlSU6166asTpGCr
	Q+WM+NKwZzTjBfpYBcGUoYeqZjKNHJhxHsO/Do6W7NWlDFKixi98feddmSPKTW169Vm8Un3HDhS
	Ms4AxGh/hcwq/Xgc7aJQW3ZDSgfijiDo=
X-Gm-Gg: AZFdTZf/0+6iBgaH4VOxa1HPFPB6KGyuvzEqg1PSwEPq3TN010Kf/9iL57Yaq54G9xw
	s/Xs7ULi0UZo6q+zSqeYJSmGw2q9ok40nL3m8YHfEjBL0ZlrhDQgG99/NeaSFqqRRp7A6kCG7AL
	rwMnCavAO/UH1TCer08H4sCFO+sGFG40819JbQ3Cd2iujJcVFJBAHnagerLdz4o+rG2T2hVFGxV
	Lc8qFs/UDr9FHxcMmH1+4WI02fSK+y1jV6JtkzWKYOYPpi1PeTfiOYtdJEgZ3PH9VgNQvQyppQk
	hmnLy5SRJ+31voBaaDLm/HcTrUgJgbQHNXiIozmeOatpqcun5GNqVLMayKCyNlgheG0SERI8gd4
	FSwbB8N/0blN2WcPHw+eNvjkj9MhEgsuAMds8KkJna+Fql4s5sBTzHmEg78eGArYSS84SopArst
	GXEQMe1s8DtYNDFjvzYqle5QQ9gmKTlzH5QXK/ooxJcpkgu8MRg0rqb9h3g52XvTrpYjH+udna+
	dUQDpztE4XuZ7bwVUW4j4s=
X-Received: by 2002:a05:690c:3502:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b9192978a4mr66381897b3.30.1798467179787; Mon, 28 Dec 2026
 06:12:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-7-robimarko@gmail.com>
 <sashiko-outbox-290423@kernel.org>
In-Reply-To: <sashiko-outbox-290423@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 15:12:49 +0100
X-Gm-Features: Aa3M54rOls78emrW8aEZTQC53chqM6CmL23EzWrobR_gq93aX6Z6G7te44EFHuU
Message-ID: <CAOX2RU7-W39WJ=55RKWxodW5ziG_O3gy+cd80z5KUPNCQw4tkg@mail.gmail.com>
Subject: Re: [PATCH v5 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:07, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: ipq8074: cpu_opp_table breaks cpufreq on
>   pre-CPRv4 kernels
> --
>
> commit 89d155dc51b63dff5454361297fa5b3a4375843f
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node and CPU/CPR OPP
> tables to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to the APSS
> clock, CPR power domain, and cpu_opp_table.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..83c3b33d4337a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -45,6 +46,11 @@ cpu0: cpu@0 {
> >                       reg =3D <0x0>;
> >                       next-level-cache =3D <&l2_0>;
> >                       enable-method =3D "psci";
> > +                     clocks =3D <&apcs_glb APCS_ALIAS0_CORE_CLK>;
> > +                     clock-names =3D "cpu";
> > +                     operating-points-v2 =3D <&cpu_opp_table>;
> > +                     power-domains =3D <&apc_cpr>;
> > +                     power-domain-names =3D "cpr";
> >               };
>
> [ ... ]
>
> > +     /* HK and AC speed grades share corners; the SoC ID selects OPPs.=
 */
> > +     cpu_opp_table: opp-table-cpu {
> > +             compatible =3D "operating-points-v2-kryo-cpu";
> > +             nvmem-cells =3D <&cpr_efuse_speedbin>;
> > +             opp-shared;
> > +
> > +             opp-1017600000 {
> > +                     opp-hz =3D /bits/ 64 <1017600000>;
> > +                     required-opps =3D <&cpr_opp1>;
> > +                     opp-supported-hw =3D <0xf>;
> > +                     clock-latency-ns =3D <200000>;
> > +             };
>
> [Severity: Medium]
> Does attaching cpu_opp_table to cpu0..cpu3 in ipq8074.dtsi break cpufreq
> when this DTB is booted on pre-CPRv4 kernels?

Currently upstream IPQ8074 DTs do not describe CPU OPPs, so CPUFreq
is never registered and the CPUs remain at the bootloader frequency.

However, booting a kernel predating this series with the new DTB
would allow qcom-cpufreq-nvmem to register cpufreq-dt without the
CPRv4 driver being present.

>
> Since commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074"=
),
> match_data_ipq8074 in drivers/cpufreq/qcom-cpufreq-nvmem.c has no pd_name=
s
> or CPR guard, so qcom_cpufreq_probe() registers cpufreq-dt as soon as
> cpu_opp_table is present, even without a CPRv4 driver or enabled apc_cpr.
>
> Because cpr_opp_table is never registered on those kernels,
> _opp_table_alloc_required_tables() leaves lazy linking pending on
> cpu_opp_table, causing _set_required_opps() to fail every transition with
> -EBUSY and spam OPP and cpufreq errors.

I was able to reproduce this using a QEMU test setup with the
pre-CPRv4 kernel, the new IPQ8074 CPU OPP table and a mock CPU clock.

There is also a potentially worse outcome when the bootloader leaves
the CPUs running at a frequency which is not listed in the OPP table.
For example, at 800 MHz the initial frequency adjustment fails with
-EBUSY and triggers the BUG_ON() in cpufreq_policy_online().

One possible solution would be to introduce a separate OPP table
compatible for IPQ platforms using CPRv4, allowing older kernels to
ignore the table and continue running at the bootloader frequency.

However, I am somewhat reluctant to introduce a new DT compatible
solely to handle booting an older kernel with a newer DTB, especially
since the existing binding already describes everything we need.

I would appreciate some feedback on whether this warrants a separate
compatible or if there is a better way to handle this.

Regards,
Robert
>
> On scale-down transitions, _set_opp() lowers the CPU clock via
> config_clks() before _set_required_opps() fails, while scaling back up to
> or above the boot OPP fails before changing the clock.  That traps AC
> variants at 1.0176 GHz and keeps HK variants from returning to their boot
> or maximum frequency.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D6
