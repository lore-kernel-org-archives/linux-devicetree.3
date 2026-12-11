Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999804;
	b=WMcnzMkdEuOzaD7QkYhvvaYltuhc1JE+95gt3yTvNRMPJJFOlYjnDp2jhOgqQ6i1ZgOu
	 ncjia0IF5KUkLAgqiZvi314TBWU4O0QPefxwKrwTgxLkK8A9TqsEw3Y4Y1MYkSnBZmq6i
	 uaZfxA4i2rxeC7xpdmxrPxlFil4G4QEqDd/EAPEd2B700U3NTBkdPIZozLPr8UgOrfvhv
	 N0PNd2VdO0h4leJrFu1Qc4uAm3PlWamHmCjNrCR+L8rQBM7bUKzIgLxtN0g6fLcHIySpt
	 Syr2Oma3QAm3AllGME5HWvlWhMqz6vV0sg0+op0gjnvC2rukFPST9E9EFuqwy0JKN8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
	b=j50aFYLQLMJryE7DQb00XG3Pav7/qTR1ykQVE9yAfA9gyLvD2iMeZkAZ6Sf0WjlmCoTy
	 nCn0pFmAaqz5OTekCTCztPE91/y2TMxHnOl0cc4I/cffOfA1doZyitu652mjfOh3Q87Iy
	 mQqEIYFHp1yrdYw2TPXQBzkVWzC7wXqzgNv/6Bc/tYX1hktqJ5KhxOqAmcotSsLwD+fam
	 Hf9aAPCWmZtxyChFfaPHwKpYGWYsYNoCYSblJsnyEidfFjhHGWkzDPHWcjdz+V7dTjfsi
	 6p8WHsN21ksFEYLmnOKvYBBHnDUI9FCuEmw7yMs5PaS88/rpydgAd1a5NAi6fZYtgIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BYNuD8/a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVMFqpB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39AA606A698
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39AA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVMFqpB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pY3q2956638
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3bs3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso8725375ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999800; cv=none;
        d=google.com; s=arc-20260327;
        b=Dc+NQlsAoVKdaRHDZeEmLAZWUX/6kUPKkpy86WLYs6AXyCUy6zDWCe45SfzKSY2D/L
         xiXgjmBgEivFroV7XrxRfZQ7tysFwvbFXn8yuqI2oLurJ3OlKor4VCPsJRnZkfs8rtrt
         VX3v0TNiApFTx1cSNWvWBcRujU4BBKFNDKDwJakG2ooH/WtKz09Vh0S+R9jVJcDkme72
         fRNQ8SWsbVegKUNctL7CeeixgD2YHBVPjv6djiHNbyfGagAHnbbEQsra/weQ7Bzs2ytx
         Q4XhAlyhOPU5B830q5X3wx9gl1LyQI9aJg1Q7IXHG2TQsrItEPn5frb8hN7vfwHNiANk
         4amQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=dJoyQjBXHYHe1noOgAp8FabWRay9HsCyKY893sjazDM=;
        b=rH1tiWg+FR1XTq1ANCfLKkXRBMN+6KQsP/+NgDstoE6woZSttvKFNrTb07OPUHGxAU
         cabh0v9l9D0UWvjz3EF+hgbBii4Z/qS4ilO/K8zUZcaEvwhhLLfeoBIDF9k1+qqBnoc+
         N+XqvMxo3WEJFL6e5cGE+PqR9YAoURLBWu22HSzTLeECpGcQYE/SqiBXeIwH/cLD2VFH
         YNOJUO4zzAR5jcgTS5W6u0sKh6WO7DB+MJOwRinVaFJ7CqWABBU46fcEW2x5rL8TrWLU
         9j19KN8OJ16w/Eez8KcH38ZfZQqDHMxuMcbQpoccOuPWrTgXCasV+KrOysTCc1MWU7++
         nDdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999800; x=1797604600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=YFVMFqpBHdj6LH2WX9X9/DZghi0hXE10u7jyhrGpM5sa6LFBtjb0Z3ensAJEgsfUvh
         xsGJVGMPw7dBEaF9GJWQn8wDh0o4tDLXishcdt1chXNuoVvB9chfJJ9fqOaWcPdoH1qi
         tzXL7RJ/bA81Ju3EQzz3YPRKox4tqHeffKgvx4nu8QQbAJkVV1xVzIpwVGpkTGtTU2tU
         1ABxXpI+llMsCTS4kVb70+tSteKfsU2CVxl2iot7mWcwocMxAJwpQe51G/lekoTyWr8H
         QocullvSxgI2+ZjlXihzIxLK+ztqjmeGR59wHEMuFmDVfbPjtYO+7NsBnZeieEUm5fa1
         Q4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999800; x=1797604600;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=cX5XtVZ0aesTbojaFwEzxMH4wo/dYtdOI0yZl2/oPrWs9Z6DiLcdWdLnfqNBFZiuLX
         ArIX57hPQ4b1N7qPGz1e/YvE4PT+r0u6lN+f6UA0qkpasI3i9NpxOV3ttQHtOc64XCwh
         gfg8Dor5qAC9eSb3/Fa5McjXB2m9IS2ubX6X+6e3aZGIGct//77nJ1oRE/cQmUq8dpi+
         Vtp5XAgG+Qdeci6jgoQMceXBCnnRwXUjuk67UXdkmBBiSCnNhwtN6UrTl+YOffp5ai5f
         BJYakovC6gVqcfueDoCdYlcG4dyegF5s5hNSUAwI5mbzTuSXmXYa8aIKHq8ZTCAy8lpq
         QqFA==
X-Forwarded-Encrypted: i=1; AL+hErEb3D9oYIDBkU4hPznzS2LQXD9ZzDVMt4u18X2xotQvox0SK7BBDEFJy2ApOPxLcQY3gPUsz6Wdz+Yb@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ewKmmo0bdNkjz5oHrfPBQWQGj9ykXZJmxltAtow4BxXcURuX
	RQ5FFPlazeQhmGraWeJfvZmXSUxc3/rtpbjmsA4Qqkz7v39YvvpLxL/yo6O/Vz3HJRoBM1OWgSp
	fmOnnJvJxwL3r+d/qG+9QOj2OfRhcIvhd5AP6a/Cmlbp1sdzcMH//AY1CS8fHhRZLwA4hrayVu6
	s5WricM9B3JFaeP0Rpdl0xSh/3/5V1IaX6jVmL/bw=
X-Gm-Gg: AZFdTZcfAVkcLiXBWrYTN7bgAeTSUoLIU8cpV/auN595gPe+NDQRtnk+kNRZbdn8RAf
	AK1vVF6XIf03P1rjSy/TQ6DxkMNTiTSuq4ETBd1rDdczRB91j79MZAxwmeGvp08o+xB7VWuWylv
	Odtk7VdHg1LcraJVOY0bCcdwNmDqtjk5PJ/Ok9Q4BgAyczcbqEzRq1TSAoTiYCiplOrvU3
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29220975ad.28.1796999800492;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXw8ZD9whwfWdv
 /6Iywv9wye70eNfQlX2fX/sylLRUg+CGhwQ2w7+ThFJj2T8s6zDawdDKMKnUw/c4F16pxF/ZHbA
 iP+WhE+okAhrepw5ESxBS8eoJUsaUDl8TstnFVZLcZej3e8lmFCYy0R032UXNmkD67x3eOC0S2M
 RQYHljx/N9sLarPAOzN9dObJZc1kHcuEUuBWy+GS8Vi427zHVb/OEvce/X178GZHAOgCTs95PQM
 fDTQlNfpyJYoAxLafDhy9vKr8LUhDc8COH1L55nknGhHOwdsyDna9Py3mrR3/kaE/uzngZwDglI
 MsR76dA7I3wrRCbMRnC6Gcgy9wDMgB2kUhX2G+C4qVI3tqhxygUig8+lQs61IleGm/g17tPV9ni
 xBQamCg1XfXkapKTi5YT3bAUjRyMCQn8zq+tu+mUqx7UvWaXvay7Rum7ll0siZbCHbHefXAlvCL
 d0a605QqRoKjdva3/2g==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: -PX-YtYGYJFEEqohLNy5I1bI1joZllVQ
X-Proofpoint-GUID: -PX-YtYGYJFEEqohLNy5I1bI1joZllVQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX04b7YWxkocoj
 ydUCiZQt+2idAh5qAYLXBfDkqTTdPlFUwqePLB2BZOhn30OFTY1MwFClVvVy8pyc5t5853gcbmf
 XnDgBM4tApG6qodmUOPzu2XkapnWiD8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> When a power domain is found already powered on at probe time (typically
> the VPU domain left enabled by the bootloader), the driver registers the
> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
> are not touched.
>
> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> bootloader that enabled the VPU without waking every memory block
> leaves those memories powered down, and nothing in the genpd framework
> will wake them since pm_runtime_resume_and_get() is a no-op for an
> always-on domain.
>
> This is a preparatory change: a following patch drops the explicit
> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
> power domain to power the HDMITX memory.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

This looks like a standalone improvement for the pmdomain driver that
I could pick up for v7.5? Please let me know if you want me to queue
this.

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..b3ae5cd7bea8 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_doma=
in *domain)
>         return 0;
>  }
>
> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
> +{
> +       int i;
> +
> +       for (i =3D 0; i < dom->desc.mem_pd_count; i++)
> +               regmap_update_bits(dom->pwrc->regmap_hhi,
> +                                  dom->desc.mem_pd[i].reg,
> +                                  dom->desc.mem_pd[i].mask, 0);
> +}
> +
>  static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>  {
>         struct meson_ee_pwrc_domain *pwrc_domain =3D
>                 container_of(domain, struct meson_ee_pwrc_domain, base);
> -       int i, ret;
> +       int ret;
>
>         if (pwrc_domain->desc.top_pd)
>                 regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain=
 *domain)
>                                    pwrc_domain->desc.top_pd->sleep_mask, =
0);
>         udelay(20);
>
> -       for (i =3D 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
> -                                  pwrc_domain->desc.mem_pd[i].reg,
> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>
>         udelay(20);
>
> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_=
device *pdev,
>           * prepare/enable counters won't be in sync.
>           */
>         if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_po=
wered_off(dom)) {
> +               meson_ee_pwrc_mem_power_up(dom);
> +
>                 ret =3D clk_bulk_prepare_enable(dom->num_clks, dom->clks)=
;
>                 if (ret)
>                         return ret;
>
> --
> 2.56.1
>
>
