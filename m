Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925665;
	b=xBWIwmGPh+vSi4zSSwN7gVvQkR59fkGLtDNXUJNIrzX8GC9fhudw1D7em6XLscF+zwXj
	 Va2kHPng0diZ82fgtt5RPc5lVatOxKExq/BKtEQ4Y7Rpv6HHjPUrFUrZve56kGTOYWL6r
	 dSv0Y+I3LOScxDCZdJqe+tXoQ0HHS0JenMxN242NdpYeBXAbkEXqskG4T+sbUPN5l5BT3
	 9+6FECJJbdqEhklP+vVHLe9z5lwXgfaVEwA6n5HJZIGFaVW3QJyfc4+R11i9yFkLSvnEn
	 KDHsHnaLLmudPQMkUbA+u40fpFEo3RsiB+g6e9lZh/FlYc7OtSVE8QSe5kev52NUuEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925665;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
	b=lO45F/S6kGJw09+0n7PYRMv599UR8jEmT0m8oH7ccSGryWMLz97sD4D762LHu3C/Tz2G
	 w30bpyDTsgFbjXXvdZveHDwRFjdTILNgcr+Bv/7Xt7GDIrkqKA5XsEHTszCundK8KAKUq
	 oANELghALDVfqhjCSy6HHZCFSK/4hdViZbV03KO7la2yD33OnKCKfV86f9CrErU45VViC
	 vh6FqZCGcHHdGl/o7QFs1JH0pflS7hqsUqrkjnc2VlEUv21fOtmb41Oxq+5OJ7B7AU5eD
	 8xFY7PxXFaEkqbytqI6U8xU9NNlZeAN80SmZ60kWqo0b3Cz70Zn22Bl7OgdteVR/4hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KiPUs/Lt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E21606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E21606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KiPUs/Lt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHcuMB3900732
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=; b=aqAmLICm3TeGMU+K
	eSQ5g27DbMYHc50u56EyxiGf3nEKqyTD+WTj4Lpp+eouIfcKWU4dnRQmVqWo50SV
	/8qWnWbV5wEQXhSHbgc5hhMe5odVx6RyDAql1SxwLoVll+I22sIMYNg2aY3OZXMs
	Zb0qWBwctxJNktUPs7uMPKnSQ9w/ZisM6fcGhKigrOkSwSxBrr9C+N/ENjbOHU9Q
	MzkfCxcdKV46SnkumBfKjkq6MTEpkICsNYFKVEPPmFjX0wfr/yWcZtFxvMNhZPo6
	EtsyWGZTM0ym+HZiw+SeJ+ZPy13ZmvIfM/Zh9uYzo3PXfjjHwV4N6O1rsRRSHyqe
	opY7qQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjjug5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:01:02 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so875850b3a.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:01:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925661; cv=none;
        d=google.com; s=arc-20260327;
        b=bAgw05Yvm7mJ2lqpMafgH1cju2qVsnIGgHyqFoJAhvUj3ShGcGXgXYnQSF8N93ZBoq
         SWovIPzV8N3jFQ3+oRqhqNtkdcnHZSf+gbh3aFfG66xbPZRbRZDNLv20UAmyrYr7NKg4
         1VMJZ61dAsVSjASjsCmcwChipbYHSyYgZLNkTu1VU9qvbEyk4yf/P1O6SLqbMLJjj3kn
         fe7wxq3T+v3k86Rq8l47t7PBOYy6WrQ9guxz3J5hUu0Rk10TMoaokj/Z3ueu4DQ1Lpoe
         5zMfAyFkv44Wai8cGV0Nfxh/Wtp8Q7b9IDzdcL0CI+wQjDhnf5R+YOMifxC9fwo9qTBR
         2Ptw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        fh=r6n7QfFKlJKSDV3lKOpY7yxaEv8s9xjlZnEiGI+NVK4=;
        b=gxQDJQwbL6K03G5nyqVQix2VR+444wHraZg7Fy9yzVk6NgvirP81Jt3LaQILEbLLIE
         tZCYIPDWab+g1mNyWFaTeCYgqTLoDJ+WEv0UiP3TlrAZEPfBdohUUqPpLyg4Vkg8otG1
         To70oSlXVc+C3nQIfvvH8e+ugZeQnKXk6tDUpQxy9CyajmTp3ZTdQRzvh8si+6zTOPgk
         Zw44UVSPhYg6fMEhxvVg9o3BoLL5CYthisj91cdaSrnaWjRwrfS/AqTYsuSV4bdqDeOg
         QgHP3csOdLYGRMUiIpDWbkAMqdiAJThS2c+idwYY5DNagOhbzJd0CEOUOffj5RD41Wbl
         ST4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925661; x=1797530461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=KiPUs/LtrwJAfg6ZzGOtK5sappD3WUc1/aHO8n+sSC0Jufjyonvo9GhIYdEwNZY9oP
         S3dFtoA4W3DtVCH9zQuD6LphqqsVxQ0M4cl0CsGvsONTUF10gsEkwlkFDImeLelOFdAt
         itnQE/UNHfUviYR3sbP7B5Zfpo6sLPfFx96r5AtZXsEafdLRVnApFjB820SYX4m9oldh
         gqR5bMivnYH/8HuMZrwYqGEQx2UN9Zs4TUKVuFRVkt79vXOGkbtu4xhOxSEZkym5QASH
         YENfKuAxyVmjfjHNP93iwPYlqSASdoltIGM6xcqkk2TCYJ6U8bDRW8qCnXtxRMRzPDfC
         /gEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925661; x=1797530461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=DyzlTf0ebrkxxv4zzqhufRiESq+ti1SKZyADRfw3Sz61BjplCnkEf41JEbIwgnQBcI
         Dyhcs2t2xqvOOQubVXLFppxV6NJaVX22e3dI7ptZTgTpxDRCCGywAbRGQMEYTKCG3usH
         ZZ3aO3LtDa5l7ST03uSrBXC5Gx7Hf+mAu8Ma9M34Z7UDuyrbSj/akt03kJJ7hLt54maF
         SWNb3ExGAi5ZAh7G8KWcJAp7dTNIkUCPKdbKUaMFvZxa1ZFZwzm84I5EwTcHGQbouWvs
         o61jrf3CwkSl5zFfQHlRQL56cetsoIzdBf90FWG7hLz/oiO5344MADDhrNTE/oRXjtZY
         HQmw==
X-Forwarded-Encrypted: i=1; AL+hErFp/NAWu/9lNrf++WxpvNSmMi4ZpRFzk+CiyrcHJmS/LqhbRoKRSFlilSnB6vpYRSnc4/d1qEWL81qi@vger.kernel.org
X-Gm-Message-State: AB4q+uHqZNdwOn3WBe/Po6/WFpFq1i+KwN+OmRK9l3HPem7+Y3kiiGLv
	KoianJoh/Pd5kHC353eMbYsK2HJoIAMBt0Ko+0LoCGC4gFK7vpaUTM/wW+kHD3ccHfkD/81qlYR
	YVT0aZIasIK3L4gw5y6URkj0Hg0Hp7rOhYlivPoOrTT6AmXkXz3/ee6geWuu/xXnxCD1mLimKss
	1xzwnCjIw5e9N+E7KqZYufyWvHRx6n2cpmN0pbIyc=
X-Gm-Gg: AZFdTZeVrhPocc7K/W2M3n0KqbM7toZaBSj8YxTTzPIbsnqDx3QbmtKe+OvWyQhmlbx
	jFGNnROQBOeV2xY/U3jZix/MpHVWGdfk8OlaX8UITtDx8KePN5bCqQtu1d+/dfMEy+oGlp3JgkO
	B10Sy5NKx1jA4FL2ec6osHPLKzzTS8rglZgt7bcV6xGfVMjvMT9nY8z3uZjQ==
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b86f72732fmr6801031a91.42.1796925661084;
        Thu, 10 Dec 2026 10:01:01 -0800 (PST)
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b86f72732fmr6800960a91.42.1796925660107; Thu, 10 Dec 2026
 10:01:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
In-Reply-To: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:46 +0100
X-Gm-Features: Aa3M54p-5BEptCOgNPzynbaRRi_ON1-6FLcOL4tgaXyujKwrmlcYiB-_L_xF-ck
Message-ID: <CAPx+jO98RxO2y54u4R6K-uCw_830jigLKYhMgxNNdtPeqqp_pA@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: J8fzdPLQaIX807bxdDoZ4JrNgqFFCPqm
X-Proofpoint-ORIG-GUID: J8fzdPLQaIX807bxdDoZ4JrNgqFFCPqm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXxx3cwCCT1Btu
 uZA9M/Xe26yxAXEHXfWDwetu3lhgYtEM6jt1GrXD2lnIMuJRx6w2lhUk5Y+MDP63FAHbh5PSbJn
 pypVWvtZKr6J90eJyVYYQNePV3U5xDE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX5wPXUTNcTKrR
 F4jaFuue9DoMP5tUal4WovyOhqbTlDgToIXuBKpMqRnKAUs2EmAOLU17GxB6ClL/IxkX2Bidlhu
 prOqczW5t8Uog2nrAD+GAzi/IwRDf2eImKvIyLQR5UwdxyUt+nmpKBMx1eSEI/g2wMFVNazODHo
 rou3h5e/t1mYHXBWgrN8VAoR8SSwSoXLTJVWs6SwBppQLOlRaegyQeexGrm4IRl1oS4AQ5BW+x9
 VBkgvneTHKB1S9XZbL+Qmw4TU01MeHXKdjj1klXONIbnQqLUnSbqygOq1Ej7ll7nm35yzPD4Pys
 FpNbymk7iDqjMdpudX40UMxUjZJ2SZwu1usCOncNNLbwaykbNWb6/Hf7fEIaQFzxUbm+u0YsGT/
 GmEej9K/qpleBqBQXHTo5mxixYf2QwWe4xpPmnnIHW0FCT4Y/MfsuFN+stOm1mEE/u+UYgkkKbt
 3f4JJwEVfnJi+2vdiiQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ae8de cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=XZVk_FM2k_sRIF7Rx1kA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 12:43=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:
>
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
>
> Document the RPMh power domains for this platform.
>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Bartosz Golaszewski (2):
>       dt-bindings: power: qcom,rpmpd: document the RPMh power domains for=
 Seca
>       pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
>
>  .../devicetree/bindings/power/qcom,rpmpd.yaml      |  1 +
>  drivers/pmdomain/qcom/rpmhpd.c                     | 24 ++++++++++++++++=
++++++
>  2 files changed, 25 insertions(+)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261126-seca-pm-domains-ef3383cddd25
>
> Best regards,
> --
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>

Applied for next (dt patch on the immutable dt branch as well), thanks!

Kind regards
Uffe
