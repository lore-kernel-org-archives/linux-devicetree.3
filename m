Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297217;
	b=PtM5URPU07FYu77CToCOzaZ0zdOPO8KYNi1BfdgJXhybWy/8awGnG1+BZxmb25XfiYnN
	 ByKBUwKSbuHgRPXR1p9HFweU7/JZuOh4BF1qA7rrxUMQZODEpcMLckiD/gutA5emzwAc3
	 ZiQPBtICLdAk/CC4NQaLd4PgK90AtAyV6RG7m1zGhUcaqtxR6oNfKzFhAvnYeKlMpK4kH
	 Erowx+jPTxak6Hg0p0PRdHg4Fw5X0U2GOI/UtVhOySQJ5eP70y6ZDtVPJQ31OV3gdDvMW
	 k1zV1AeJFlXL/wlJKQ1Y41QMpvWJKn1ThFwQTbTwSEWrk+uianErNslquIJk8GKYzbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
	b=Qg/bEOO8frq87Hez8CRvVkwyaSIX/qYr4jvASpD5KnRUM+6w5LiHjwNdYb515xWIqUoV
	 mZManCutfcUblU81wbh1H7E1zm7DNNtRPqPmB1EnWw0HZGU3kxJgROLVELcMv3RRmmqIs
	 3Qf02aK6Ig32OPsxdS/i+6sV7t1sQ8ChJMm3Uj55lqcYRJ9Cu1LtOo5lDaIlbrT1UZyH9
	 UDm2ylIvBGtT5UVZt0MgBumwuDch2A4EZXMnleL6RGcy8IMgEnkfoykK+AVIQyZHiNk4+
	 DIbZDliz4j4OL5Qo/FpOk8UegZhpUTW+gRSomRlcczms/476HUK9iRKTAz41dkcj3pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOmww9tI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dn/eZwUR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43CF606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 11:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOmww9tI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dn/eZwUR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSwM2692246
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 11:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=; b=UOmww9tIDVItK+kn
	ZtelSM+reJqXBnxyF0UELA6CvkNGjW2dPqJ8CKlkOtd/v15nNXq/m8o1VIdvL+jN
	aK/lO1EETvElSWclxevaZ0MjECgs3FTqSVnP6kBGRv3rjy5LHHi+WP7Is8MNW6Af
	OpwIxq6mdTfXvNA1EgTMIowAt1IqDFZKIAZhWgmyxPWFkyGxYpfIKmttZRDrCUgL
	GNsFdJ1eenuq4EIbz5YPBtd6BgCJop3BK7kQn754WVSjecIThGHI4lkza5nJGcgV
	6qJTXu3NpQFMc0Ojj5jKND1h9Sol8+1H3g4+3aVxFwyzBDlYfjeeaHJLDGSitAWH
	aJXKEw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9hss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:26:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a759abf35so103641485a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 03:26:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297215; cv=none;
        d=google.com; s=arc-20260327;
        b=Twu0821V3ScWTk8tbV/RK9ixI1ZXg62V7FBIqCmOgKPR4H5hXkM+1Ej/gAOs4/0Ika
         IEWNY1Pqe6cOkyih4UEoA3biiXPv2VC2w0H/4PHdhgQkeH6BVldgCkJHQZJoNO5063rk
         lhLqZbeXVwYxi72fe/wk9uRf/Vp9RvmgSQoqEmCDtloheiQPbDxC0j4l45Mle+lDIJP6
         Ru98aQ2b3O05QP2qT1sqagvAw1wWINRauoah+MyI8YeKXOYefJIxHBpXV6VRrrhTCZMq
         GKAmZyYvDebrMYUJEAIEI1YWUQA/dC3pb/urfk+N1pocaEzXHoGl0WQboYijWONeY1zr
         MaYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        fh=cIYuNQWWgh8sX8xEJ07HgLKlwF/kb/s0CW0H6vbyxMI=;
        b=GorRbq68fr681RaFlpBEupWlePIEIm7sXkTb+1f7Ko8VDJb943Vx8VbTYZ1nhlj3Qd
         ozvrt7f3EOHsg9kTFVIX2m84P7dROWXkP+a61/6xAh1ZMbb7JPOeC3gvNUE1j1IG4Z1b
         pCXescX3rRRCEhS+KO6xsNFfbkqNA/9Rz8fOgIgex5S8BEUkq4vsXHikBJuSZn+J2uSH
         DGJFgAwE/WgE9pLXXpRj2o7//QwBoB4XL4ma1z+VjCc3VfFKANyM9Z3GtDxKoSUJnNaq
         G2Teev78jwsGAwT4GOJj4BLikr3BGyuJ0K0a48JLUpJ6TUgNGOgvZb4aNiGY0OjWLJqU
         zaGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796297215; x=1796902015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        b=Dn/eZwURoexRr306+Bj/LwnW5kMIJgNIhhZlOGB9p4WBi9PS84Eyk7LohB7iIZCeP/
         lWBUwf2bfZoRGLRkl2AAsda345GO8ZkdqL5iEbjmQeBUOgmdtgxyh+bIfGf47ABl1wzB
         VQA8039MVGPZt+coHbXz3LXkOlh81lW67hNzREja3NPmBLOHpu+wW5sVoJV0cY5Y1WKI
         ltp76RgP3S7bkce/2nydFVc3TIFJe94Bpgsfwng0aDePd0daoh3giAPa93UF5EhLLEnE
         KYvzbMThgQ11wLjiWPYF6lz8ldhdGHroLc/RXVlRcTRi+itkTOsfT9+mQ3nGB/K+glLj
         M/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297215; x=1796902015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phKBnLwihzZ06rSEPc2uHkejijKQr8QZnZhPqKDfGfc=;
        b=S1yCU1Yl9h9Xw+lG+Y0lRtzWTj5bJOtJ5sKalyZpCIPZmI/jRguE2uIho8ZPPhleQq
         iTgzLmgHDshzWlusrmFZt5E3YLaJBj01A0DX+4L8hrsA+7eHDC0VSkDvOea7kJXJqe5l
         z34Uo/LR+rFvNSI5AduSF7gt8uBGFQS5z/OgvBswVVXxTZDo1KIluwyYcFPi+I93gK2p
         St8ILp6EXcyi82qjv/VwaoOTbKCujQmTochOPp4bjOnjwfY3v9vi4AHgTXVt1pn6H9aI
         9hw/UBmCCOUdgQZ3k2wRFWzEkVwjXQOhs26S7XidztxdPPfQkAaML3BOQlc+5JoBOfIZ
         FNnA==
X-Forwarded-Encrypted: i=1; AL+hErHbyhxLvtiDwkk9DtUhz7Sa4qzl9Ka2oBtwW/SWvAynUFKQ7zLvJK7ozgPErpiiMTYlQqGcVQWqslDu@vger.kernel.org
X-Gm-Message-State: APuU4Z/4pup5mB2BgT3fX7s6CDDW5eCAAXGRzuiV2hRVczcZJ5dv4OBS
	jyfpwx3H2UyTJ5JblGMJFLkwr1fhYiRL+EmG8dt7fqFCGlK26cj1SMey0Tldeps8vtMC0WzpoHi
	A9btHqwiXLNRPoqXzCUEkkBn+TQ6mRClR5tm9E7vtxL0bou9avsMt+I+CDodNf6wf7hVPZWsOZh
	CHuZZ8MN3vBx8NuLq4su5Hka9Xp86Wg7pUAINwP7c=
X-Gm-Gg: AZFdTZfu8pRRCkNWtmzgGBMzopug8lnPnQJJphm/+06o5yOiW25qz8Tb1ZbCcTSmFSP
	Q98zWgUMONTLNOYioaDxPvfiEgVNwsOR8uhqkHaaCihSuFYkDbDHSudq3lkMilpa4Uzq7DB2jHZ
	/i4PTCVlUUcipYSwAk5JnEAyiWuFYx2RMIqEJR8UGU2V7xk56Q/EyZrKt7gSPLVyCs/hSdzYMHu
	8xn3mbZwLwTNhSNRqOapcpxUZK45pBDlk66RhSebX++1vLFrUaBf/dQDl7xW0VSFykCg5Vb3sc=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr8077485485a.49.1796297214595;
        Thu, 03 Dec 2026 03:26:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id
 af79cd13be357-949bab0dc04mr8077482185a.49.1796297214023; Thu, 03 Dec 2026
 03:26:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
In-Reply-To: <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:26:43 +0100
X-Gm-Features: Aa3M54rVM1mNU0CzAQNOZanzJGHyzUepqwVSUGMMK-ujt-7VnJM3cwmeglGo9ZY
Message-ID: <CAFEp6-3oXoGqQi1KxLVz_oByT++JP=JvVSyKGNBfLo+Rw4w2+A@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Urgsapi3PG5sA-iHA96NtdL1w2OIZJbY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXxtYdVapGpowa
 mJ0EjZ3PxfOP0Y9/akPuIpRVLibUsQYgGHgHOPV15XAaevfEaRkCotyIOcWZqhY35rI4sSZGKri
 Bcwpdvv/uUAWwwfJ+AYqp0KtZdOilAml7TbSXy0jscdw1VMS5iAPHazrYYLf8F17/gy2RZdzONL
 LIJoufHvA6Idy0oixOyRo8Tz/c1cLAGtUJow19MYXeBJmAIyEqDtXiEl4Vm5mou/apqz7QRmP0V
 UfHyeKo5cqdgxw8Kl5YoFVV+wR4L7Rodv+dc1HabZbWKt7Ir8wBhNANd5GNdLHdpPFFxWTQ6hOg
 DyG+YoTgJpKMerjF9RkTPPG/jM5pMhk9JqHe19VnNXh7OIoWWl1sIuxVeSCjnGOTARlBeNjFqiS
 2Bkjqcj6UjCntXha8caOsTMWBUnhIKiYajkFshQJlYO5Qe3icBVUIbNkI1OxYriLowa0Z6hwn9i
 9wGug72vGHQKqr3x3jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXzY9G5PByk4Ef
 1Q7BBqHhN440wFhnw7pq2LmDTxjX5v/q2sB6ywJMrZSCGHDtdutVvy4vMDs0u6nNqnaElgDqHyv
 sP64sI1ns9wA5HXKJS31nR1qayi1egQ=
X-Proofpoint-GUID: Urgsapi3PG5sA-iHA96NtdL1w2OIZJbY
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1151ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=feXOWEw-oXZrkIL1SysA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030045

Hi Srini,

On Wed, Dec 2, 2026 at 5:30=E2=80=AFPM Srinivas Kandagatla <srini@kernel.or=
g> wrote:
>
>
>
> On 12/2/26 11:36 AM, Hongmei Xu wrote:
> > Some hardware stores NVMEM cell data in non-contiguous bytes. For
> > example, a MAC address cell may span 7 physical bytes with one byte
> > unused, requiring the driver to skip that byte during readout.
> >
> > The existing 'bits' property can only selects a contiguous range of
> > bits within a cell's declared region. This series adds a 'byte-mask'
> > property to the fixed-cell binding and implements it in the nvmem
> > core, allowing consumers to describe and read cells whose bytes are
> > non-contiguous within the NVMEM device.
>
> This belongs to a custom nvmem layout driver not in the core.
>
> For that reason NAK in the current form.

I think the commit message makes it sound very specific, but this is
not really a new layout format. The underlying storage is still a
fixed-layout NVMEM region, with no header, format parsing, or
variable-sized records involved. What we have here is simply a cell
value that requires some translation before being exposed to
consumers, similar to the transformations we already support through
offsets, bit offsets, etc. As such, introducing a dedicated layout
driver would effectively reimplement fixed-layout with a
post-processing hook on top, is it really the right abstraction layer
for that?

The requirement itself also seems fairly generic. Rather than creating
a dedicated layout driver for each such use case, wouldn't it make
more sense to support a generic transformation mechanism, through a
byte map/remap property. Could we reconsider this approach, possibly
with a different implementation shape?

Alternatively, if NVMEM core is not the right place for this, we could
still keep using fixed-layout and introduce a dedicated cell
compatible (e.g. different from mac-base) handled by the generic
layout code, rather than defining an entirely new layout type.

Cheers,
Loic

>
> --srini
> >
> > An example: assume a MAC address is assembled from efuse registers
> > 0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
> > 0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
> > Map the efuse region as an 8-byte nvmem device and define the cell
> > skipping byte 5:
> >
> >   efuse: efuse@ffff4320 {
> >     compatible =3D "...";
> >     reg =3D <0x0 0xffff4320 0x0 0x8>;
> >     #address-cells =3D <1>;
> >     #size-cells =3D <1>;
> >
> >     nvmem-layout {
> >       compatible =3D "fixed-layout";
> >       #address-cells =3D <1>;
> >       #size-cells =3D <1>;
> >
> >       mac_addr: mac-addr@0 {
> >         reg =3D <0x0 0x6>;
> >         byte-mask =3D <0x5f>;
> >       };
> >     };
> >   };
> >
> >   With byte-mask =3D 0x5f (0101_1111), bytes 0-4 and 6 are selected
> >   (byte 5 is skipped), forming the 6-byte MAC address output.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> > Changes in v4:
> > - Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
> >   MAC address cells using the new byte-mask property
> > - Update cover letter usage example to use nvmem-layout style
> > - Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-spl=
it-macaddr-v3-0-c02177658f66@oss.qualcomm.com
> >
> > Changes in v3:
> > - Align cell->raw_len to word_size in byte-mask branch to avoid false
> >   unaligned error log
> > - Remove redundant nvmem_validate_byte_mask() call from
> >   nvmem_add_cells_from_dt(); validation already happens inside
> >   nvmem_cell_info_to_nvmem_cell_entry_nodup()
> > - Fix DT binding commit message: remove misleading "multiple reg
> >   entries" comparison
> > - Update cover letter description for bits property limitation
> > - Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-spl=
it-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com
> >
> > Changes in v2:
> > - Move nvmem_validate_byte_mask() before the nbits block so byte_mask+n=
bits
> >    is rejected even when nbits is set (mutual exclusion bypass fix).
> >  - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT =
path
> >    so the provider callback can adjust cell info before validation.
> >  - Set cell->raw_len =3D fls(byte_mask) instead of nvmem->size - cell->=
offset,
> >    limiting the physical read to only the bytes needed; avoids large
> >    allocations and read failures on providers with protected trailing r=
egions
> >    (e.g. sec-qfprom).
> >  - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
> >    word-alignment cannot push the read past the device end.
> >  - Zero-fill output bytes beyond the last selected byte with memset.
> >  - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw=
_len
> >    since raw_len is now bounded by fls(byte_mask) <=3D 32.
> > - Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-spl=
it-macaddr-v1-0-138f715f18c1@oss.qualcomm.com
> >
> > ---
> > Hongmei Xu (3):
> >       dt-bindings: nvmem: add byte-mask property for non-contiguous byt=
e selection
> >       nvmem: core: add byte-mask support for non-contiguous cell bytes
> >       arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresse=
s
> >
> >  .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
> >  drivers/nvmem/core.c                               | 95 ++++++++++++++=
++++++--
> >  include/linux/nvmem-provider.h                     |  8 ++
> >  5 files changed, 141 insertions(+), 6 deletions(-)
> > ---
> > base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
> > change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
> >
> > Best regards,
> > --
> > Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >
>
>
