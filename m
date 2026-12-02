Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208409;
	b=bkbMCFTDpVwK06k6TIEdDoiEEdrzphEPcdO9giM226of7T1WSFiS4DOOv1pHTXJLPKmp
	 9w1SPCSfVVacbnKSpLq79PKM3TSrO/pNPRVpHkvdHxElBI7YX+wu5Zt7fv5mtYSa2cZDJ
	 XurM3Gst77lEPUIzsZSi3ctW0c5lDKZpQgncK9BbtZo6TwOb42us9HvU114knLZtneywA
	 A19D9QIRK1ovDPOA9pcuHc4FNYv/JmvSy987hKq1G6RMC8ggWJ1NtimWFJ8LAmF9dqzxC
	 SoCp7P8iyF5ezv2J7Ayph+6JXrdS40Ln/QzZySC5FzbSqDGIW9WJJ4AYeKjs8cWPPSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
	b=Zn0fDXIyX4CC/DZjYsu6oZA8dk98B+WgyfTG3cv2TXb00VF5ORQixAcu7CoEmIuWQLAf
	 vZYXcUV+VpYqZJ4RlNgMMvK/Nil6aQGJqQ0Vaj0dQ+UXZJUDooJtZcT8Kkyvrfg1m6z8d
	 ua+7HtRoCwve6tghHzidTNfuTQBfl3k5r/zW9ufp7g3cfBembtqyo0bD6wm9rrAAysUun
	 /mwC6XLRyY5wz+XW7vuSSQdLhw1PTPuN9WP/WyG5UXEp1VX5WppQAMmf6iwguBD7+aj1a
	 awcALKXU71SWa92zMSEhyVtshIe14rzPC3p63MgYlA2YnJdbSQ1xTWyLNJ0OszPtEEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BN/rUIZr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA130606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA130606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BN/rUIZr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4Ag2201508
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=; b=OsgQ4lkgu3JqderD
	hvsmiT4u9e7OLNkZHrv24HsgFhFrt+mXDO5fRD3wN0tyA+0qkFjjyUo3tL7bGds2
	5nPb4fUbaMZOF+B0jbbDwizyL9V7PJM8bMGyg3yz2QIs7Pxz9KJPbBghPMUNKq4k
	JKAK/M5Z7mCtsdsPDgrPyqRIi9ISn4JEWGQHMF8ZvCUTiGgWRLdWdd+sd/3cscjs
	6rsU9q6cVHRbdsT0tRBF5jkN/+RNkpRaseqgy35/XfQ1yQZrlVezqjCjETwXCnh5
	bPO+za2HvVMdBByAxbOtwE8QrTv/uY5+Vmfeql1eC5ctY3RLqq5IZ1dZGAAMqw/v
	k5SH6g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3je49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:46:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so550175285a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208407; cv=none;
        d=google.com; s=arc-20260327;
        b=ZtjBJhL2GpGNsZiJx4bFSb8xWTkZmHSgpKV7kqarCWzeHuLZTfRR0QWA0B7ztHgkcM
         9XowXDNYZhvfNF1Khm2muOD61biOWej1K2mp7QPsjS2TWn28hHN1G8nhsrlkyLp1cn8S
         lSuWHWEC0/wubPdGjGquwpp3ZQWQzIFTerLX6dmXtO8XpqsfHM3XXaATNYyZ7dp8U8oI
         p2GJNnEbPtE1+orZga7JEJox2AbrOfZ0OVY/fh9rdhpRAlx8mN2G9QI2M7bYI4XWJaKX
         FGfO4tKQBuPJHJhqZr6xCYklBakWPW/pReJT1h71suNCz6aOtXhvyAPM/lT6nNdUl7/A
         4ZcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        fh=FhtU9EX9E2FW7+w+ZIwNLZ9CIiuJMCLulzqAiQ2+a+k=;
        b=A6FRTnPx6UM8PoGJAm7AFNu3VFV8+YbASyjgdCZVlzpNxT1p8tnBvMauCsSV4AJxb0
         dMXTMtbZSWp6IoYv32jKTiJbi03n/TXp7YnFBZO9HOurC9EpIYXCDY9gnRy5whl7a1e7
         0hmgUXu1GDjohKe2y5pYEILrUQsll5m+GtFlUhncBNO9KFUv8MWlx//SFu0cfwaRu5aO
         LGn8nuDOPDgkEL0AuFnVkG8Is6F84zQzIyqxJwOCRZjWs6xeJIFLbL0G7j++fjGBKTG9
         fht66dKqkJviHSCPJAjFxZgb/+uldOCYK4/xPMjXoZtKB14e/Qs2mcib1o3iuXIn7eTo
         Tv3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208407; x=1796813207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=BN/rUIZrbCTX6qmYLS9UfrnPtacyL3NprRL6QYLEYwoXQwlOor1HaM4YQMfEq+3Wdr
         IJ1LeCY/RqdfS7pIXK1pPLSFSd7j5LRxtuTdZ+dOpOg+/v6dIhQ1j9yrg5RGsJjlsdxb
         v8TBNN8LelBGzM2YKNkJ35fKPdcZ7Q84I21kiKqNlcTVBBDE2rkAj0JyT8m1EcIZwnlE
         RWWiRX/wvIF/zAxQSn+6lt1SYefhq7OMDjt/2sQHKACWyuCuSNBSVpCV39V0OayfsqOn
         DfIL4btqLE24aYfVl8aG84PW1PnCCZN9nYzCI3T9NJL+kpECrCQeBaIoX5hxR+Yz+3Z9
         sncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208407; x=1796813207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=yY1GHkuROHu9fyZJndW2/kb65PbKI81TsEBc6I2wrpZp2gyjEOt/BddoHIdM6WjpwQ
         +/8QgrpUsM6UEJJbLW6VOvWD1QMCUWRJHdqJPIBnJM19zHBKMEUG8aKPiQAaVRLVVtOc
         E7H3lu6Bp3o9tWTz9+4tPJK/1lMKcJy7Emb/5onmjcudicDt+MtWiZw638acBFWjxoF/
         mX1Hjbw2e/S5+Yzv6MRU52pSlhy5FL+XjyjqXO/23FGotNT5TqcemEl36l8KnLeFwwIL
         KO42kBouI74LKjxkg/2BmgZX92umpMj6aya0fyOEcz6Qvrch3HdeyMwrZO08dpJYOAgD
         C8gQ==
X-Forwarded-Encrypted: i=1; AL+hErE4EiI/6YWvSaHT9/GtvWDgnvHQl4EyAovTh+Ww6pfNoovIwUCqfoN++Dz0wtiIc/fWTvnNkJ5keZmL@vger.kernel.org
X-Gm-Message-State: APuU4Z/ERUur7XY/MmGaYkxNB4a3gFhfYHBvtDCsfM7hGaVAJ4z8CEBn
	pngbmwYdj61z++PHTm58TRz+SVhaYeC+l/ySlf+kbmSzuqLxSDeCx3FUcXoLkJ6Z82VzKmpYP7H
	5FdxFm5Oem+YyAqd3l5bWVuHg8tOUhFKl1HOHXfMxcT5RM5gGOM+Hhms/CgG71lSMnPFqrs5I44
	VElE82Ul6SSm3MpwC2VXZM9+2y5vAFELzOJwghSfs=
X-Gm-Gg: AZFdTZfHnt4UQQop2/clmeHO3SqmIodPBtMBpw344zsPyap9/Ty+ED0noAH1tp2lpIB
	d6by3an7txbSK+3jKyr6ONsOwCMvgqgAAL8VFUlxfuRVB/cZa/smb9b/Fzqbm9czWmVPqXCRp0Z
	uIFN+sTU8fVNBfYfypBrBvnPNGrjpgSJyaRXef8Mh5GUUDg6u4yLXAifBvyuH9z1MzkgCTlIYMr
	4t1izzqXAcOh4DsvTuI6/ukK4D0gCotTflbi6JRgfJFYbIsLSZhDQdF+5A/YnOo5/ZHwnyYte4=
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id af79cd13be357-949ba823485mr6501269585a.8.1796208406939;
        Wed, 02 Dec 2026 02:46:46 -0800 (PST)
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id
 af79cd13be357-949ba823485mr6501265285a.8.1796208406459; Wed, 02 Dec 2026
 02:46:46 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:46:35 +0100
X-Gm-Features: Aa3M54oBSTQQHlSecIDnOh3kMOEPDG_91iKWtSYX6TPPIm3rG_pKzQcfCoXTfvk
Message-ID: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0ff717 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=uNJOEc8VL5cz-77KbgoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: AlZhzHxhj_4bFTrfI9E-DbbHazGy2vSP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX5d2ORLB5vP9v
 E5aJMfeXfftCLbpI8qNC58ciu26WbFyUo174eXaomRtsMPcfmE7YoPk4/MW3/+0lKp/+o1OkBQl
 koue8nL8lLJnM6ziWeOZrFVtd5mjl0c=
X-Proofpoint-ORIG-GUID: AlZhzHxhj_4bFTrfI9E-DbbHazGy2vSP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXyKALj3758BLC
 WM5Mm8jQFyg2VoUBK70rYCMNbASkXAjgmtQOEyZQmpCGa4YJhIYEpp5Czo/dEUsCCegXvR/P0jA
 qu8EoR+l8BXKv7Lz8uh9XDf4F8aYkDz5x96Gl84S7vGyaX45tQukceJ8IIWBUgK2g3QS/KhITy3
 nS5O4H2ZsWLmDTqGx2wA2rRRYbJJA+/AFjbJplUHLy1DAdzNkNcoB8NiyVdCBgFoDIGxXdycFy6
 Nf8p9w0JRudgfNhgNVwKUf/Eg6ryGU83NpO+7+fTZHKJ+bUpxKx3brrT2q6MpcumOETXPkTlClN
 eYCCGEzTCYEXhfD1WNwPRClsi3Tlq6R13Xz63/EIidUVfP+hZgmwE1HZgE9KMaqcPav0B+jIXQ4
 SFZOTdsVbguBoiFkpSxkZ09pYOxkFriMiR/XU7PcL/TljZHTmlVMpWvwre0UFw7GZIurDk6y/NR
 NsRHq8zgiScokRR256A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

Hi Wenmeng,

On Wed, Dec 2, 2026 at 11:00=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>
> Add support for SM8750 in the camss driver. Add high level resource
> information along with the bus bandwidth votes. Module level detailed
> resource information will be enumerated in the following patches of the
> series.

Why not fully describe the device here? It looks like this patch
introduces a non-working device.


>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
>  drivers/media/platform/qcom/camss/camss.h |  1 +
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af4478556=
33e5dd46a39de9c 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[=
] =3D {
>         },
>  };
>
> +static const struct resources_icc icc_res_sm8750[] =3D {
> +       {
> +               .name =3D "ahb",
> +               .icc_bw_tbl.avg =3D 150000,
> +               .icc_bw_tbl.peak =3D 300000,
> +       },
> +       /* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
> +       {
> +               .name =3D "hf_mnoc",
> +               .icc_bw_tbl.avg =3D 471860,
> +               .icc_bw_tbl.peak =3D 925857,
> +       },
> +};
> +
>  static const struct camss_subdev_resources csiphy_res_x1e80100[] =3D {
>         /* CSIPHY0 */
>         {
> @@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resourc=
es =3D {
>         .vfe_num =3D ARRAY_SIZE(vfe_res_sm8650),
>  };
>
> +static const struct camss_resources sm8750_resources =3D {
> +       .version =3D CAMSS_8750,
> +       .pd_name =3D "top",
> +       .icc_res =3D icc_res_sm8750,
> +       .icc_path_num =3D ARRAY_SIZE(icc_res_sm8750),
> +       .csiphy_num =3D 6,
> +};
> +
>  static const struct camss_resources x1e80100_resources =3D {
>         .version =3D CAMSS_X1E80100,
>         .pd_name =3D "top",
> @@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] =
=3D {
>         { .compatible =3D "qcom,sm8250-camss", .data =3D &sm8250_resource=
s },
>         { .compatible =3D "qcom,sm8550-camss", .data =3D &sm8550_resource=
s },
>         { .compatible =3D "qcom,sm8650-camss", .data =3D &sm8650_resource=
s },
> +       { .compatible =3D "qcom,sm8750-camss", .data =3D &sm8750_resource=
s },
>         { .compatible =3D "qcom,x1e80100-camss", .data =3D &x1e80100_reso=
urces },
>         { .compatible =3D "qcom,x1p42100-camss", .data =3D &x1p42100_reso=
urces },
>         { .compatible =3D "qcom,glymur-camss", .data =3D &x1e80100_resour=
ces },
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aa=
a16ae154ae99e94 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -96,6 +96,7 @@ enum camss_version {
>         CAMSS_845,
>         CAMSS_8550,
>         CAMSS_8650,
> +       CAMSS_8750,
>         CAMSS_8775P,
>         CAMSS_KAANAPALI,
>         CAMSS_X1E80100,
>
> --
> 2.34.1
>
