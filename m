Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633256;
	b=fwdXz4dwK5fjB0Zc1kWyNjfDMCNMIt328yseoR13UOSG/fLNLloMKL6GOcQOgQN0xsvA
	 zZ0wiwOJMtFvBh5ctS++MpjA49LP5Kgp7j51CuQuGYhWuyZTXBIdmeA6VAXI96t+FVcHF
	 kkMOBt9bR8RX7jK7rCcMpTQOyPKtRTeb/BrpE3zxEOKy0qoBdW9vgMT5Ku9pIj5QIG65w
	 5lhD0PkS8ZccZaCGxLFnOEnQt31y0N0YynimSIVU4Y6162Dm9mWaVVjTB0D8M4YzF2pJi
	 SIGZVO5otifRcZsPi1JDQZ8l2bUdMDexY1K0iJ094e7OJj8dvBFrs8S+AVdWykM8a2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
	b=5mziRTVZDwIPF1TGk8rOgdCxU8mlFMULXrJ4cpM1ZE+9jLNERRzpK/G2SDQv4HwF2JDH
	 sNLwosTxevbg56QEEnjDIlMgSOJihWgmZ0UOKuKOmsakgZ502ejcKzBg4LJHnP4LC1mVW
	 9rryKXsUEkWCYshs68uLYPgBZNtdUiAj7EEQ9b07tUZ/n9DoV+uF/jB9ytCnYckHJqldH
	 3ROb/KtHrxkEGZ4iiVo50NHFE+glJggnEnI3MxYuLkSU6bbsaM+6KsvG8m/L1Go3J8oAG
	 6+fOQuhQX6T2nI26sBQfquFdtzuh8GhJcMmS9ChXQzx0wuouAwWwszCjVlgizXyvrcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am59Ms+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwWu21BB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5654F606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5654F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am59Ms+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwWu21BB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k28E2543459
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 08:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=; b=am59Ms+qxmv5/44N
	9qVOF2gFhuAjDFnBr84WRb5Lp3u4CKWXOZIddVQjTTefLJZRaYhXH77OUPwz+ozd
	L8DrkIaxsRQn+wlJ8sOZRgWuwb+x0J9/sj9oAUaIDCbClc1de7sjVJyVFN67QW1L
	KkUOLmDelw9idZ67uA2GWRjqG3r5sXXtKi8y2P9ZqWZxS6sGoENBwMiGVLlcm2Mw
	DNNGg71Ny224ruz/kb2DyXZ/YvE0MuVo9UrN0n5KjdVYXisqYOKvGhzmIFACrR31
	qhngj3X7qokamxrwl0cuSd/uc9jtbkZMFM6I1XlKZY5wBrxfz0N4f/ZanvBoFLe1
	IEwqIQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtppey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:47:35 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3b74c495dso46394607b3.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:47:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633254; cv=none;
        d=google.com; s=arc-20260327;
        b=Rea3nXgJDkoLgnN/mVrx+ewfuIKHdRQP88TpbQKldIAhfD/EciRV03zquSaxkyxjNe
         fosZtVzgWg2OxxcP0sfgnkpsjUq472UorzgeH/rvlvhehyE4KRM5h58Hax6zASWmK+Au
         JQdP1jCXCTo7DbBX42qnH4lilkZPkkZbXOfRZubMIjmILQza0xMR2klItPRDc7VFufWr
         f9ud2/PxK8bEFMtIjwl6oVIa1jOXGPo84yil0K4c7sS1HZbhv8+mmFU9oxd4uzFA/K01
         japGEZHQx0Fu0PIWDuaZXTXwCW47+tg8vWySKvJN+YFY/irXxuSzJAkn8BTbODPWWpsz
         Rahg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        fh=HGRibKcRuEg1arTJi2MVIR8KlWlmjcF1CVTMp9w8tGA=;
        b=WkgjVeGQ4fQlR5frgAgwBpBkVVvMppy9szLWW73LwR+p1GilRDyHqxKvlZXG9bI7J+
         c12J4p+MNtZQ7y51+6WbWWOkb44PXkyRvSY1I30FQnuQto+uL1MHtymGRFPgkM8zuB4Z
         pgabQ4NHuesv4qwi4h7aRZ8RULsjP7M2OwBj3jpb116yLwfXffauGLuOdd7SgFenRs57
         a7QnmomZpWDPcu1WV19f1y96s/7OGCkWfHvS7d3FTln0YHKcG4pjaVzDjjTXQDT6etrS
         DC2sLhj7+kKQy7UE+qamjFY1QZRTUSlbd0VHaPsvdzoRmWSYp7mBSZroBqZ4p2l0YV4a
         UNfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796633254; x=1797238054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        b=PwWu21BBWVoON+0cnC8AR8nmsFXp9yE/ebrqqTUroAD0/GiQIVJiYH1atKqNnYI7z6
         3ro8y/C3LB8dZEUNVvw1xfYtDXYtWu4bTTnMA4iHkSIahrbe9jjTI+nxZmIUt7sE7s8x
         qKW7OXoGqiWPxpZjIGvVCaQ1MaOIKfPwNyei/RLAKox9dVIOAAGuysnkJ2qziT2ZKB/a
         qsGvixTTuKCN3T/zTEpa68Hcm+MQM8OlNSNij/GxavhCDW2ermTVPL664375DZigFukm
         zslpkZzOoMs2/K3s7ypzPCkjhPpxL1tOSgU4Wty5OtlB/tQ1vMvM17+9YNnmkbO0dR6+
         55nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633254; x=1797238054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        b=jnuica8zL6d4T429R30fO9ob9//yPUOGZapLQGCVdP7X8LJuhvWNSojXn1pukxJGVd
         X8Uwfuw80j6H+OsmUVNsXz6SXra4JYZ+Utc5S4YZbB7rQuDlu1lPCznVoYJu666taC1R
         njMd5jF2RiaWRjTJH8zDiMjzf2rqjP39VOPqyhRGybNT87d3BpTMwFRDRSH/w7TNMMf2
         JDy34jyhBQWm1HC18aRtJr83r/WPLzFb4p7HY+7k4nmxim3IyWnWBHh/nSRug+dq2awf
         0krJ3OaGhkKfLAQ63QknDHEZaqLyHShWHiGjt6YdLM4gTjkvwx3wO4iEzcSWTkVyq80v
         wbXA==
X-Forwarded-Encrypted: i=1; AL+hErEuIPgooa/HFOzXbaBhjwvoUEdyJiAOTjpNYswqthCX8AafKmHOCGLE9V/tC7fBiq5pEl4LsBiqDcok@vger.kernel.org
X-Gm-Message-State: AB4q+uFuB+p1pNQzO8DEh18uCrhFz1CHzqHUOzqv8grtaWNQNrE6Bh/P
	NuAEFRqBd696+0eHcwMHRM1MQJLOwlZmMjv7tWZvsMsCWdgPqQ147ZV7+R0bJDkBas4tErdi24p
	V9J9T3vVSyNfoNK3N1Ed6P7kw5BTc903ZOZunq7DYTcEoOPUQ2y6Xzs16Ut2MA04VlB4RuIWdb3
	7Ocu6Eam5uat9ymMB/tSpqq2pgctIbBkWae8ZRXkw=
X-Gm-Gg: AZFdTZee/cHmTvC4TpZK7g5Ju5++78HrClBz7upXVWjhQyDjIUVy2tgoUpjt5e0GoId
	I0+vgparsHpFagTob9jQuL58Ubw4107aEoj6/CdagzeK8KDcx+Zc++My5DMSGWFD462X59ghOZb
	MozlunkbZcNc2gAYMGeaK0WJ9duI8vJ+Jlo+bXBDJ/UM7SSnbyUhoACIcQOg==
X-Received: by 2002:a05:690e:d82:b0:67d:ba39:f91f with SMTP id 956f58d0204a3-67f6f174322mr3600298d50.50.1796633254532;
        Mon, 07 Dec 2026 00:47:34 -0800 (PST)
X-Received: by 2002:a05:690e:d82:b0:67d:ba39:f91f with SMTP id
 956f58d0204a3-67f6f174322mr3600292d50.50.1796633254136; Mon, 07 Dec 2026
 00:47:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org> <CAPTcHHQ41PZfM2J=zegZc6yDNqRX1KPhLKVzWHDncw6LxWhZvA@mail.gmail.com>
 <48af74e3-f8f0-411c-8e3a-f5311f5edb78@kernel.org>
In-Reply-To: <48af74e3-f8f0-411c-8e3a-f5311f5edb78@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:47:22 +0800
X-Gm-Features: Aa3M54qO3d5Jcg1BT4QiK1qW7XAi_QioCvATkn0UpZ_3_H3yBCear-Jjvnh-9bQ
Message-ID: <CAPTcHHTZuohQEzNDBuqzzonb4=bCXv6pm2EQL5EM_EdhU6ORgQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX3QKlp1WkJ0Rt
 AJE8664kcvm2JIf3WuLc1h8gkaLH4uiw8cbbe4GBGYiU3mfFY3uywKRukY/bPjasw7kCVWAvTOl
 QnQ9NOdJT6v7t9qid295gBDGggCAi+l9AGFzVQh7mSW+RhEawF2VxzDrkY4Xm3rAS+4DzDxA6nr
 Qw7Dk35FcqnPWCfndaXZgw2xRQN/lmXXuudqFI9uV6gInZBqrt2m34QcbT0NEVPWz6qiJWySGg7
 +IgnMxmF5z2ljDr+CQQa0sO2cYE9qFEZivvMXA8hStaVeAQ6Qe+4gv9VzX4kVRaPQyd7BNEIJ/x
 IwjPMXvoH50D9yD/a4H09s5gfQtZD0oqrQXh04g3I0zf+ZozoE8d42nrg1Fu8Rylw+f2FSg5Br3
 87Q3El7DRnWxkvwL27CYEnpOETCkmXWNMoNH9zOskuEh497SZTjRqUb2nNCW0dPX2QMZqFagx+Q
 DkObivRiI0Fq1U2ZSgg==
X-Proofpoint-GUID: tQC6Cq0l2QB6YjbSed1p3D7lYJfbfQhD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXxZ2aTmLBg3Zz
 1cgCE0Pjc26g3LW7DKLlSoetDfFRaNgBxwboxVOHYS7PHn/ZXij8TX//CwC+reI7UHU84iAMe3V
 gRi0imsg+gqWPgthNEWKE/f2Qbb0Q7k=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1672a7 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=9iTlTw3RrOgM5r0X9nsA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: tQC6Cq0l2QB6YjbSed1p3D7lYJfbfQhD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024

On Mon, Dec 7, 2026 at 3:51=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 07/12/2026 08:45, Hongmei Xu wrote:
> > You are right. In v5, nvmem-layout.yaml was missing
> >   - $ref: qcom,efuse-eth-mac.yaml
> > in its oneOf list. With select: false and no explicit $ref from
> > nvmem-layout.yaml, the schema was never selected by dt-validate and
> > the example was not actually exercised.
> >
> > This these will be fixed in the revised series: nvmem-layout.yaml now
> > includes - $ref: qcom,efuse-eth-mac.yaml in its oneOf, following the
> > same pattern as fixed-layout.yaml and the other layout schemas. With
> > that in place, dt_binding_check now passes cleanly.
>
> That's LLM output you pasted. Sorry, no time for such patches.
>
> Best regards,
> Krzysztof

Sorry, this is my fault, no excuse. I actually don't know we need to
run the dt-binding check for changes to dt-bindings. But now I know
it. I was focusing on feature valiation and every details that may
violate upstream requirements when raising patches, but don't know
should run shema check before. Can I expect for a second chance?

Best Regards,
Hongmei Xu
