Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003463;
	b=mWzm7H/8JMVcf+qkYITlkFq6Lrl7XYLzn2ALK2g2qA5JuOz5xJBT4cdv/CcObtIdQJoX
	 pk9ahZl9lePp7zTT62QwSx7sGG4+b+wWBpJPci556FU6bjwpfNo9JzDiUHxSwk3M/OyYP
	 U2TkWoqwbhJ5C9d9BX6w/VC0uo8fI4rEIe77VSmmBOx8xWT6LmfNCDi010s1rz+/O7CUU
	 g5pJJ9GkvMQK1qJ08Ks04CtmOIi4DGB7SdYTuAse7ajRueZR7Beb4I7WyfzhhhrJw4+eB
	 QWS4rrgegWBdaO6dNf7ocDaZoDetTNbsg1uAg5n6Jynv2Ge9mWBpJYJ89NW1pH/HywQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
	b=ONlWiIF990aO24AvWyF/kxgY7oCPhbeFifob7ESTDuIgbSLHu+WSd24N8/jgW10I5fvg
	 Y3JUlDtHk7+R0f0jb/7LL5Rgqo1eX/32fGW+6+HHDBuLrCxXCEmPag3rLiC77dT+QU24K
	 F4eSX8uV876ZQXJ3fUp9doFXZZyx44MDWWNMD9uUBtJr4i19oNqNI8VsaL1wST+NBa+8T
	 AFxSAa3mAbZpq1XQrgBGPaKBNELC6l9+KW6W6xL5jup/mvpqLQKQbSrtxmk6Bm6YWsMRI
	 GvMGszmPaC6xBTiEsaxduBl7VRZ680LRqhVRT6iW9UMmeumlONkVdsdmCZjMwHFj4DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4420C606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4420C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvPQj511262
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1yav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1040154a91.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=oaGzxWK19JPHMH0e9cr98OSEn5ow1I1MDxvE3j2ggQwh/ROQuWxaNlLXJmdWh7CZer
         M+S1T2Zl3NH0zlDAakPoej5P+5wWGqhAhTeriVYpTMO2hHpWTGZb+JlryqmQPHaA5LYh
         LIXsOQjUTYp+uEDXP8de7JeZ5FcZ1HlUcdFAPB6WGKAX530vOms0paf79KqvCsDs7BaZ
         wytyJSxkZ1RQVLg3nr9TPjp9oK8ngOncQ/VZZOekkqBSIZpd4L5nuIFwIiKcwaCsPs+r
         Lb5NyA0E5UKOut9v4yWFU0z0cnWqm3t33G70pqB1wXW8+cvFDc/OM89xksEPhv3KclHg
         U3dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=i0lOlaGn/cv8amCpcnEkqNrSDhYRWCF+PlvoyJTt604=;
        b=Am42pJlk4gnQpLRjDpcpNHWZcpYiCc1fH/QrRVAhX4w8tjaEuL/SPry3aKpCp3+9vG
         Djvb8d8mDekbcUdpZLPztbOeKgeX6pa1y3aWfN7yfMVXr/JLnVOZHzKeghgSzqrkvCXI
         pFEfRlXzV1HmY3mJj044HEtICJWlqit/gBxpBLQcYrNhBv//WIqs68Ld3tuZQGrKvXV3
         TM6OWNzMqKB6MmLz++0E4+AgwZCxQZY4LxGfplYuHRYlD/WlWuYnsDZixlx/3+bj4fuI
         7Qht4SPWBzby2WXjeZgmCUbKvHArT/xIfSLWN03hzjj/pvt+EywqSNGzDtEsq1GaD60x
         jMzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=LVjBWHR3KV0/umvJuMzdj/K98J9eQvuVv+2KQltJKPFeR/bzzFPv56wm6a938KcjXB
         izdi17k3U34KQEDIh+2/vf4zuF+mUpdmI7f6ul9WwZewn2sy+hQr/tfBa+yFDM37dGvk
         LuGwVmMaigPzAtIH5u/8qRueXH7WJKbfHZDutpI8HRwm62FPn8OPmz40mcWxCTVdjd/P
         7LReTyaTHzkdyDTiLuFJO6NxQkbKL7N1+sXzL79hfJfSg2GwcsPE2I4X4TPd5nrDbrZb
         GuHBhjbUNXTQ6mZiEcFbXlcXB14pYqKEyyGdnzFTzcrxZC7Ibw06OO3WwoADommL3Vhz
         hKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=vqUv23MvYYIolGX6bNb5Q6+gwQmYEF90Y9JUP8JPuAemO8pluOY44SYVmumRLbroza
         SBUelSM4hvG1e1l29uedrG2WCTGcIlpKO+eJ3Kx+2dctPXZ+UfL3QVq8YBF6zFPufpeS
         n6bUSqi3ZObTDj1RNRdhIzQ4Vo1qusOz3t79ThibdbBqZY5gRVAQzbqcguDBMQ81qWh+
         iOCWhiQqhu11WAXmfUIvZVz63T9gtCPt/jfZCO8/Kim4PYeq3O0DoUhOF7T5BN7gZoab
         n0H/ogC967Sy7mllKQBHLBD7mXcg0l7cEAOBIl2o5SJE4sOowfs1cssJq10pR9tC+Wfr
         1ZEg==
X-Forwarded-Encrypted: i=1; AL+hErFM3PlfVNpyIzQmYsuMfzNcEsgRVWMNQ8iRkZICxF9MvAzKCJourZ7hlajMCXt5+RpAaQrCsSGbeGQ6@vger.kernel.org
X-Gm-Message-State: AB4q+uELgnDe31mPpNIs8QzW8MvaeGhBaYtvu/nP+upU0wXQdFN5O+6A
	tOCEH8krSCw8NTGUN1aTieSoNFJWE5MRDc9a3opuX5pOh9AvFAuk1KWsO+ZbrCV1T2b7PuTfTjv
	UDNj3jtm1JR4FNPhb6Rh/68MJZRax9H00L58nPoytOtDnv6R1rbST37LpH+/sS3ROm3HEBblSc1
	UUqSqESOq7Fxm7uRilGx2/aA3kC/Uaar0XNf/A6a8=
X-Gm-Gg: AZFdTZf1ZE6Q8dB69Mr4L7NEi4X4Emnb7ozzkJ5gFYL5sHQbiv/LLNRvtsGrIDxrqrf
	aGyh1JJQzmRdpfE+rHB5b8f1/Ej69VTQHve7JQipBoPFgqXQlQpe98Wr3V8tPPdnaQdepLajQv/
	FgPGCvEAZ+4Pup81epgUEaDicSG8W2Ix0lBfmDU+aSn0Hp4cotOWauQ6zhWjv6IC4PRsXV
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584123a91.50.1797003461678;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: foHp2_UMf3vnie-5NsOj7P2DfUUAQ_VJ
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX/sq4DPtfv41f
 fPhpOVhrF2A6bVYgoqbNNUeZmUinexpzZgsRAKmnG9Ja5gqw3u3jNFM9AkwOAIQ7PBzF5khewXC
 5ULknVT/2kQ+j7ZksTCnisCM4PviEQgAYTDKkI1LD57H5KgAQ+AmgBfFrxkOuMk8E9MGzUHf8bc
 z6F1S9NWBhHgn8MUTMOrPaIAXOpff2C6TqvCApM5p4KDvZbMEAJY3Cn2gv2qD8Y/31mlNkU6tsx
 LyU70dZ6xXXOOkHbwiSFa7z0rTQbfuKlEcDMzE6fZPkjhto1C36jBwp/45aeZiYHoMeSwY3FUuV
 CpN3u78wKs+3ZuN0/jcMWMVzxtz8hbao7WtVLtCsLwN3pE7rDFwqpqwmfKws1FPYHtWQCUpQq0j
 hIS/3B7Xr4Togo/mMFUHibAdlQ5TzTDhcGfdjMHGmGwaFay4054lIi8/SdluFEBBaxZ/pX1J6k8
 GYO7D0B4VuQsssOVLow==
X-Proofpoint-ORIG-GUID: foHp2_UMf3vnie-5NsOj7P2DfUUAQ_VJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX60JHHEfMENIX
 goi8rqAYd2i+aExKULT72WaKP17rr42KKqjaAa5g8+YHIRdBzhiG4GO70U9+P4fTgjuYhABTT8j
 44/tSNGqXRJyvemxxyMiyGJCtORMA6E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110062

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe
