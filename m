Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413621;
	b=0EMHVvUMT6ZjskxhNHjwil8BnDAp5UBHk4GDpgNlA6wKey+fNwA4BdJnpWMowMP2CC8L
	 LnLd5ChXbSDPuhliOqYfuLt2AcI4iLZx+A6gJxBucGV00nBFPsbZ8cjErFYQYTS7781L0
	 E2lCjDv0tG/XbDjTNcvArpYoBktpjpZTP/gC4fUht3Mg5q5jVRU1+fx4gT50Z3fglOfNl
	 dNnLrBo+mctIQButvfB5x5hBJM+tdQdbycaX/XLbV6Er/Zvcb5F+wAHr3ToT62Ywy4UcW
	 +QjpburjtPMl6yhkG3kWS6VxjkCTCC5rQDtbcln5+mZLUwOc4zhuYbZwZgckIu7BneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
	b=18ytlfQDVigaY1as95CjbJqXlP1H7D/7hDESvhu+/GsTLCwg0L8RHIWtw/IGeQ64h7pR
	 YgNh3k9uNX43OuUgm4IMyc83Od5nQpvMhndiHDl+Wj6nGQtlox0CDjGU4sAXeLLfwXaZa
	 S9WjUGVUS37YMaCEnAAPyh52DA2GQtIU0XBnCQ6HJBGbV/FbSzQgxiu0z3KF+fub7QwaR
	 KoyRmB21UO2sjGd7yYhIH+ZKzUebuiHaSrfpfsbZr4IXARiNdVjSCpmdNoJOH6repc34j
	 /f5qPUo9LDpb6p5KRy0wszgxO2Swjrhe3kJFDbdyB+n6+4Ejldg+rXUjgQbtU/h9DGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EMFCrxOH;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3572D606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3572D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EMFCrxOH
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1991504a12.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797413618; x=1798018418; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=EMFCrxOHwxM9YGnWrKfmgznA7XmLHh49+06asWy/pXcuWVO2i/PDdQO70W0pj/ny2d
         fkFY80AaguhKf4lwsPbWmgdAOxiLRgLZq4OvitrJnj3MD7ZAd+RjMe4GvW/wIGeAZM+X
         qfUmPoCcVyvbpcVdK3pywXDP8CVBz+eSmGJnuqmFVyl11sDR1VxPvpLRjDsSWt+V6geJ
         JSQGOQUz5fId1do5p5s/gz91q16GlLnK2UPVD5UDeOsZUF9nzF08yaqat28o8y30hFGj
         5MRKmQbtto9f32m0mZtoBGWQVx5eck033zABXFhWyN2D9jHsAe8iJsk+ZfS44R25cRUH
         WFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413618; x=1798018418;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=Nb8qQd6x89GmjPXDXcBZrftDqJtXeDnFs01xGsvZR/b6uFKEFc52xMUGWf9D/y7O1i
         FvIekU+nWo1Lx4rDv5Jpf5GnLFUgC18aPoHcrkUbUUPMEpT9qDdlR1Ugv8GN1dHaNLJu
         h0UDUXZ6zE+mcyC5GHjpY0M2pbS0aGVfhNFELo5FHD3PHlxaksxh8PFV6N4fzxbls/ZG
         09mBsGl7XcHpxyXfhectDH3qTYbon4sj+mXvmd999Hq2UVPiLeVeCSfHDtIHG7Zb9Hox
         S6l/KKaA9Mdwa07Fr/mQArc+be94wIV5v4XZVCH24NmKF+XlfbRyCI/xf268RKA9EK53
         w02Q==
X-Forwarded-Encrypted: i=1; AL+hErH5rROyF7RG0S69L6sQw6/I8pstZ0rgr8oUErI4fFzLLNBAk7xcchhegZaaiiMA7pRZ1mEUmoHhn3z9@vger.kernel.org
X-Gm-Message-State: AB4q+uFFPg9JjmlgD1jUA9cxaYzjDg5ghad32x7mw+YT0Ha7KYJCaBf8
	/d0w+XpB0CPR22lxjYatXqTtib7HgcLdSw+yn7d4aCOlePp307weT9GwSXEveRfL+0w=
X-Gm-Gg: AZFdTZcXHaAT0vjpC3qMOP/X1yZ08uPHWyw5xjfJhg3hXMm/Ri90QTrvfyu+L7ix19w
	yDObgM86si8c1xbsEh6sOmgAtQ86/ZaWajT4Ag3OdkudsagRC/E4cFSkYCFwlK0xWdA+lXIVx3K
	//QoCDxpLmEVDegTLWwNyDhIl6Qom8awtuT1qFtH1lUwa5hGUYCH3DhQVeLyZNh1QOsj/h6lo0+
	TJndcpg/BOCs4ycAcLVOZ7S7PdFRRlEHDRD0ZP8vwHaVMqlPdl6KlbgmAT4xy+DzjBrke2dAUyG
	5UBDYnT+fSNnOOqWfy8jBiTEGJlzQLTbHdqkPk+atTCzwnsRsmvA7rNHgQ8IlYk1qE3CphhKngT
	Xi5fdSyH5kmAiktQLEVDmkkAZClhJYEMO1dbowP9IKXau2eW84ILx7U+L31jRCBOgfz6xd9riRr
	2xS6NFhpSXVJ96n/vPU74HQLwn4gXd7QG+lT0H1M6CoDWU+ZIEC+T2CaVOIfr4GU9qjfuqsQFoq
	ngdsQAzOGoCBR1C2xjgxbo0Pjo3riuM66FFR8h365+pwwdp97Id4Bg2PaH4ocx62903ktHLQo4Z
	PFIm3uvUyl+6p7/Q6cMCNGLbrhMkD99/yXWA56k10Yh96KDgb8ae3CvhoEWQEx3PfR+jR/5e9zu
	tNiX2T0UZwpdULdXYT5I=
X-Received: by 2002:a05:6402:c4c9:10b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c92f210fefmr1080968a12.4.1797413618693;
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm531922a12.27.2026.12.16.01.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:33:37 +0100
Message-Id: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, =?utf-8?q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
In-Reply-To: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>

Hi Konrad,

On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> On 12/16/26 10:03 AM, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>
>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, =
GPU,
>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU =
v1
>
> [...]
>
>
>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>> for this platform lately :(
>>>
>>> Quick self-update: tried with this diff that I made a while ago and it
>>> works much much better! When starting up kmscube there's still a hang
>>> but after it works.
>>=20
>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> that's the parent) is what's making it work (with that initial hang, but
>> still)!
>>=20
>> Dmitry, any clue what a proper fix would be?
>
> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> gdsc vote on that (also on a4xx, but not on a5xx onwards)

gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
Dmitry's patches, so it should already be on when required.

And oxilicx has set the parent to oxili(gx), so that one should also be
on then.

Then I'm thinking about gdsc flags but I don't see any reference in
downstream to any flag that should be different. I think I've seen
patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
sure...

Regards
Luca
