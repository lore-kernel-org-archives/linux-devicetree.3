Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347831;
	b=2K21BdkCwf6ZpsxbDgMvfImzd6Q+iD4fkyY/gx2eJQ8t21zC0T0omkDKsvSHl1G6Qf4U
	 KymWDmBzzRkFwpAM2J1czLX/r13xNQynM5DghHjJbbd26NJUyPXYYbk4ww4yAqu0x11R0
	 vw+7/WhjKpgHFj7BxFKhE3yrlb2IExVkEPlxrg1F1daCOqlWkMl3cLDmGXAsgvs96pqfW
	 5i6sJ+qlVrWNxjdcSFPB08XMb+pZ7wsh7qS1Pd3eXkrbnZJgineZuy29rO2EZ3yqjykwc
	 XNdFUWXnBVoB4rUWIrX+opprshLnVr0CTHF80u4PMuG/LPV5fDz4NJnYoeqeo2v5pnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
	b=W8AWJvahhJjgbguCQZR7Yi1/ki8oY6VChLIu2CRqnBNyOvV0mdxGYKjAEftp+8gVsTBz
	 gCZfNBP+DH07YmT8japTfcPmxVYFmT50GR/sTz1xxq3e5+S2tcSgOV8m1ZwXCsGquKSin
	 BzoylQbXuvJeXqRBQ74dX5D8vzeknZatlgHpOYzbYLDTPRIMV5gIgvOvs3Fcza0bc5gOR
	 /gPEUOrz5DFgkpwTmeLgpuuObLCK518iWj5rIGbJQIaTdmWsn5s+2hNNfAW6Od0fypCGY
	 Q2azagFYluVYLPKVcKDaJ+O07DNSPgSkCLA9htsblVG+Hua9OMpAd3cluXhz00P+Cqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D0P/1E5g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E0/U4zaM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD04A606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD04A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0P/1E5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0/U4zaM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1r81469295
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=D0P/1E5gj3dR2lMd
	HwkRN///MMDohGKV/gMCJBUQ8artPU1/oWmfpVWmwAtDgu2NAsMH6MrOoSjVFUNo
	No5ljeaZ0wATJWzYQfK89KmBSUZ6IU0JYuQvJI1HjmSzfaEa2RtBNuAHt0dOW83K
	rY49cEQfDv94rtXlQ/25cUEAATAXck+Ghghv7AxQjfCrE6iXgJK2nybYjemXs453
	8fmYzj/Ip7ki1JboQUbRvNuEK5oenLtxd7957aUyF5L5Ho1qE+TUB/Sul81QR5qo
	znWfTpawmSg9f0Qjp5GYOJ1DdAs8NkwwFBcr/nVosUJB9L7+u+7Rz/skIyjtanxt
	ITx1Sg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt28r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso12052955ad.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347829; cv=none;
        d=google.com; s=arc-20260327;
        b=o7yXrgeYwmuZgfEjTProdG8s+Le5l90/tYct/VSuISHR2P9rFQpqfaTWPzwuU/4WD+
         NZLYFPdq//npNIepmVfYjeJD+DlQl2Wi563xXpiUsGQ5xwjYPUyDPQwLsnAOt2XIevrt
         P4GOPcO6Scb1XgHmGH3a2zfvXN5BP4tI5WL6KBXQU7XAjvYzwFpF8yGI0fDNz/KXJTZI
         GAj1bg9XBF/cgJbOjnVFIdhPWGmvmN2Xg1CcsA2I7bUntHjnbS6h6o/E/60M/88LiIQ8
         b+BwsdYKbFZYURbPvtAHP6Y7tMjqgwE+9TIeK1KqR/uF6HDc7b0au6hQaxaRYGpXSLxU
         ZFqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        fh=pIhiHbqYWvuvMm66k66fPXYGUleR1X1dmBmc+z2Utvo=;
        b=qvg3AUVPOdPas3dgezDWW5HBNodHuNTQumjI3b4gs7iYh7ZOs0zYmWHb3vjl6ujRe0
         wpgCcFruGAWrU9SyvJTvMqseldRdeu73zHqyaWC4L+sOI3CNXycpx2pi7cnYDhU/wJpF
         Uv5bRWX4+1kjFJ2e1Aty0m4JjueYfKQFwUuWgT3G3d7iCb/bdXxoUFAKtXOt58ef+K59
         pa1iNfjahKo/GUXUznRK7OfL6MG1sm65FRPgIgE0+DsKiGYSLtxggbCZk6XEPx+gWaT7
         2NPSHScNUJCxX93qz7K8S8wGD5LgMexDBiNZ571KWfIyZunoMVsIKDAgusy1F7gx6g72
         h0PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347829; x=1797952629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=E0/U4zaMO/vbhkIEKYPIL05zhtx1yxwHF600tK1jPLu4sr3uxlF1Wtez7eFyLFR4XA
         Gw2+LJH3ivAjCReGJOrVbtEhVIkXuIQA7FUMAnFxBu/owVQY57uOnoqr6yiKg7gSYp4r
         sBGXzcnR7EnU2Y9neV9zReOANz2dmyrJeKUGEn8ZpgYYdJOUVhuzOvzuvkiXxpMF6H3A
         G5MSs96i+yGyb6XXCtYplBkcJZXqfxLr4w/jG9R0D/FTJAhkVzdSPA4ViOFo4qdboCqT
         hG2qxSRNpApoVipEmJnIsovBIR4h4e7X5Ix1nvGW/gMBzb3JODl/xx7yVws2JyekQw5Y
         P9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347829; x=1797952629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=Md4BndZli7s1BrDXjnCl+8W5oX0DFraY42K3tyHcQHeY+YNFW1CbrUumft0/fAXoSZ
         8XeSu6eeHFzvZfKWMJQe/9/J2sLrtgroEwW4/fKaAIwk7jTphnqRWu8gku2gQM9v5PPn
         o/NfUOPaeaO8Kk0TXdojsJYqhMqtslDHNY9QuSY1ERxFhRRrmgjlGMVCDGWVf/hJOqjr
         JmTyLriO9Jax3GoKK0N4yzjri03HSqygSYyhj2NllbAU4tHeJpo47FL7t5jPU1P0ISp1
         iq+gTkMSePBM5ZB4Ibr4NF0NcGVenH4jvrfQF/fPuaoFr468pjnyRFv2qbXdVeGcmSv4
         9fnw==
X-Forwarded-Encrypted: i=1; AL+hErGmuDFZRH0lbuzO+ZfDSAUYdfWw41mBmk2mWP1qfG6yNSJewyaLhzcFY13EtbDHQvbYNjUXSZWGJd+7@vger.kernel.org
X-Gm-Message-State: AB4q+uFFtpJZvIi40BiNtoH4KjHfADwPeOV3K1eQ0GFmXRiaDIXQ0NHw
	8gMHvXhaw15fYHbA+3w0zs44vw+K97/yRLW8NLJkQg3TApN3yytjQvemnS3w0J/Nz6bqeWKf5d3
	7nFBIDjyAwS5YX4NnE2ola5CvyY5IfVtpWRj4t6I7VPRMxp+vs+p76gDObNcbAivRjB2boIh4Pa
	t3WhyQIwwjaJnr0z10hxFnJODg6FaKOKziZb5UwmY=
X-Gm-Gg: AZFdTZfgMT2mZ1lKeEZWLdc4A8C6ekyR/l2/MHMsdUSWU/XD+nUQbkHRKxdAe/VstaS
	b7K29P6lPB/KegMclqcKYUqVuzR4fasykNxxNXjZBYb8mN3KgcqRzXGIr4j1B5NUbCzXplu882T
	y8cDlYuVprwUguqHm55IPgIu3S1WbU9GX/zqT3LZzicyM9Xlgfm4PI9y+ck2p0jpmwXUtp
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id d9443c01a7336-2f5047be3c2mr22751925ad.65.1797347828636;
        Tue, 15 Dec 2026 07:17:08 -0800 (PST)
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id
 d9443c01a7336-2f5047be3c2mr22751445ad.65.1797347828097; Tue, 15 Dec 2026
 07:17:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:56 +0100
X-Gm-Features: Aa3M54qJQY4-V-9ogbUj8gtvjdWeFY_KmeJHhV9XD77HtWen5QJwAG8ug0A7Ujs
Message-ID: <CAPx+jO9nLgKLHgE63-XZS6xCT5iBCGnC7v2Zw-6km2NY-s__ow@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
To: bengris32@protonmail.ch
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gzP3mdPERo3dvTgi5Zoeq42vAvMPRTH7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/LkaWdHM5L0U
 eujcxEhQGon1jsfGPeqVJ9XRoaNKuJyw/R0zqNZ1YJIZZ0a/6bh5uSTSJmLaA8obCPSByBaa2sa
 MUpHE4mXg05y15kk9rgrBiPSXEUZalw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2159f5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=zrwDylcZ_elSdy0zgZcA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzgvkl6k6jqtr
 wViqDSqNcChOAx28lvnoriiTWdXtRARCXqkwDadgaaZ5ia3g4Jkvjheh4L23rsUppo+VyBk+DXW
 C8crMJH2sjd+s1JdsRpvPQT4mUMe5Vddqv13ays0Zq+KZv6vAFGAla0ElseOYhlah4PF55KpIdd
 bQnAk41YKrOxLYve8Rfqzkw/CA30ACdUr+IiQXk9gSJ31RVfXv5QHbdJ+cMlnDR7OC7YMaEe/Do
 YsOFfS2yJxjsgev9sc5C6yObY6SEP0skFAOKlO9S4zZp/bcQomqSKq0Kz3CBMEFlC0ChXKBdSav
 gIoIZbudJSO9Y8vbgnVtxsI73ysS3wQUt6mNuBCSezm8SGfRFXhRB34UHGYCH1CCNkiWllhTtmk
 gQ5eGcK5Q3dVT0VfXPjAly6rpLD2ioHouavfGxBbM0hRNwrEL67RiEGTd+iyOPg7pdstDEAJGqd
 e1KRcINWi9wf2GTdK9Q==
X-Proofpoint-ORIG-GUID: gzP3mdPERo3dvTgi5Zoeq42vAvMPRTH7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Wed, Dec 2, 2026 at 8:13=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:
>
> This patch series introduces required device tree compatible string
> and platform data to support MSDC on the MT6797 SoC.
>
> The associated device tree updates (adding MSDC nodes) will be submitted
> in a later series that includes many fixups for the existing MT6797 devic=
e
> tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
> Ben Grisdale (2):
>       dt-bindings: mmc: mtk-sd: Add MT6797 compatible
>       mmc: mtk-sd: Add support for MT6797
>
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
>  drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
>  2 files changed, 16 insertions(+)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-mt6797-msdc-support-088b9b4c18d2
>
> Best regards,
> --
> Ben Grisdale <bengris32@protonmail.ch>
>
>

Applied for next, thanks!

Kind regards
Uffe
