Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211770;
	b=3KcjF8q/oE6fncupX39xp78eW/mx8hSPlVDo+6VGHHmYzi1H971Z0u5PeeirU0W1gfo5
	 pXi7sx6k9wvsTAMoEDnZ2pTHVmJQ83HcZwuAVLJ208PI4ZG6scDFi7O2ZFLof2vMdLOQT
	 hxqQpnAgLTQSYpyF6lHSdxVVdhJBxhHULXVx1BCDoHExK0m25je9V/iRkxjJyXhbi/IBD
	 CYvX1R0n46JHb/VJXwsfUpIsGj6QJL9rMcLYfXfuimw5jhJNu8VKkYIFtt0vmdeycK9NW
	 Mv9jh6Sye9r7Zwod2ITEYQZdPoxJBZ3NSS4Dwkxh5PHbzzWj/sfrIFD4kl+p1eh5N5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
	b=Q9J9FTz9VFGXb8GwNyzJOGbE0yINyVaIhM7hLoi+emZrkTaqKKLJIOkFzpYcAJBsmnUp
	 eE8DC6ecOJAUcyR8h/Hg7jfRgot9XLGSjTvPEfDh3FbTOkMZvlnWt8cmRWDWvDjZmGdyG
	 Ssp7VIZtUVgqcPEYnqfPWLIZeT+b0t+ijOEoSOyqw0kuvnl1b0bPbrYiD2kIMY8yPf3C8
	 /QRYp09m2W3Mx/vG8qOgoEuwYIAqP4bDEEf5l5SsZ94dLjdKMAbmfJyDjES+MF6zd+1B9
	 PreYGuRbwaiIhlot/hgXWQMN3bsiRoqBUYfUd+1iu22TMuwBvDxhyj0OIVXB3dGwfOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6286B606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6286B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAoRM2535227
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=; b=S6xf6nYmpCrS8+dg
	QLE4yGt5S6cb34Cv+//VxHUpEnM+cZwfxN1gD4Qc/WaWDyoF48xu/LfuD1dUXKjI
	WsxNQBL9MoRnQCoPkG0Dg8P+DthJsCoU4D1zHJTf5pCfgmO/ZH3H19m22fptqcJU
	wsenNQr6qbFl3grN8R82ExieYrsOx+rLwxVFJWNFI4x/uA3RXYJqIMyThh7UvsSh
	wC5wZd91mwsqMV0iJNesd7now06um871xyYRGm4nATFPE7VQ5Eyk8ELFWyx9ldoX
	ZHI1RoFE3UEIMF4cmFx/ug32Xf6yXhvsJmSjhXyz2IwxmvrkwlJpsXV0L2qElpI2
	gsldkw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992t6wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so8252895eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211768; cv=none;
        d=google.com; s=arc-20260327;
        b=rd2hyV9gqTl84Od58IAp03UTdAg5F7dEOMWogI9TsphjdR0UbMTuUyi2OHOcbtcdfX
         sI94qsuhoOqHlvMuuu7noNRKt29csKSl9xEJpjmplfrMs7KMmADaid2wvItZN3v8GL6a
         +BOrq2fdUqmhDYr2Is049eSPWjxblPzd+hTPLLCXk4C2cnqlra/8txxzy4vSWimKo9V4
         AjSAup9G+W6g9FX4VuzDkhfPKlsoytykw7JIlbS61pG9OsanitDMOTylv/CeSp/3OkCh
         9S+ucgKALdcby37p2l33f4RSi8YXNg21ikneDEAcw2L4DmzB8KqWjua1V60NHElvpTTo
         FHPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        fh=2A5M1eIREnevfCLFwtzt/BQpMcLdHAxqgvxUfKAt5yQ=;
        b=OmWivxwxmJX/c6qxV3mP7RPACPLi2D2DXy4Bdf3gCIO3Phqlv0laAdUsoPy7iOipZr
         ytMVI7uDTmDqZfalpN+PVBj5GpNvMM41gCdhsbaeRFO5QntbhTw3+SLcop9/3yqkm7Z3
         43jZg/fX9IKqrK6xZ1KEx6qHRiZzvkCbtBO5S3sJpvcvoWjHcbiTiXj79SkjMFs2EcTi
         eguQbtzCf7QCTtsym6hH0x3QAsC9C1DuXcpm/UNcvZUo9dtBOVEqViqXDge6OyC463oN
         TMmkzLBSH175II6lhYUQqbQsVmFZj7BuzUFgt3gNkV+KKtZORdDvnZDdKyxN459Pu1AJ
         rt+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211768; x=1798816568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=OshEkK4OwD+OKRdIpeiPBCaO60fUcVpvYXC1W3yNcaIMlTIQGBenGGBNOgHPZH/XPp
         Z403hk+57kPsXV9wc392/ndk8Qu9dLsDDBKbQOBuKuFtP/tekxr8vuhY396K4ZREqECn
         RESKmH7zlP32PN2iK/ICfevpwITUO3iTTxc+nfUXedZq1gLe5kiVJb/4vuV7pYLDy4bL
         JcUIHrfFA5Ci85pqqP6ziNHDJc/JGPUVN9+g0ogsLlI32TNF1u8eM5oi2sVMXjvLMOTt
         GBOn8X4mDrP9C+cj749As5c1MrHMD5BJCSZeQCFDZ2X8PNMV5jvFcs5bMDFKmbwbO6TU
         bZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211768; x=1798816568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=cZFp7SvZXRzMvAD8nERnf1krrpl3hkUa12VM4HcuuYXu8GXbDZPKawZRQwXfwT5JtH
         KFlAAYNO4DI+jeBly5pYLqAxFU2zCRZe0VvntU/HXcJGXfVv9m4tlNz7rLyWAD15OvmO
         EERWj0h18Bgde1GsHKh7RsCkF33v2Y2+2APCg/eEbKDM6nIKl7T9IliXzGm3buutn8OY
         jXbfxap24nai8EEXRYXwtQbYT6nfga0iLDlvQZN2V/Jyl0cA0ZTqpAlKFhhvlxPcS3tn
         fJZ1UYRidTrr2A1q9Av8vPbJ+x4Cah5zTYYCFV3kMQsSaR5LDnQmYLTmO8/1RILZ2Lw/
         b14Q==
X-Forwarded-Encrypted: i=1; AL+hErHZ0uYHD4NxsiDdKWB0e5xcjdCBO9Gqtq26CfKPsK59JztkYZ6wRjj9dvIbIuKxi/h67ISHoH9wNvm5@vger.kernel.org
X-Gm-Message-State: AB4q+uGOe/O5JEn9fNqOc8MBHXUczwRaSqv5PoNunYI6UkIhonzw7H3f
	CM8slcuxy8lbQXjKI2/0HbC4Fpxkiq4/QQ1p1OPq2MWgn6zp7U1lM6CaedJivBixtnWFspBa0gj
	09Zl8QHm7brTaxjrgFLiAgsmiDBqyJhP8+dgZOT5TyiwPmgveEAr/pAp5en0INT2kZZkdp0jmV5
	mQO09OPU/X0KQWYh/bSsj6PcGPCrVmIE7dJWQct3E=
X-Gm-Gg: AZFdTZd7VRkGIr1KC3nhjsGTz8JHamIGANRl+n6Oejwpv0u0wi5JiggY7sMLLd9GERv
	lyaqd6WVwsmM7TcUdQN7/lADO8IiJtouHnHiMqRwG2mNjermA8bNFGj24n/wPGTHePnori3fWdM
	ayWSwYpY5ZA0Ix1sILeOu5Gdb1Il7o80xIFwou5EddmkoUxqTCwkPE+U1Rml7OMi/PxA==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr18406243eec.9.1798211767827;
        Fri, 25 Dec 2026 07:16:07 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38b182068a6mr18406204eec.9.1798211767269; Fri, 25 Dec 2026
 07:16:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com> <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
In-Reply-To: <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:15:56 +0800
X-Gm-Features: Aa3M54oLacqnuHVCfcYblGbys9f1caGWui-zbxG2UMqjGo0iM0c9yuH7nWfQ3P4
Message-ID: <CABEgwVO6TZPUmcs3z=qQjWn8rjjfkMvy0QHFf+9ox+G2mya=-Q@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sibcaqmu7KvGwxPmsIYzwsO-hkJsBu6x
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e88b8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=8Z8VypbD5iNTPSuifuYA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXxodE7SenLoYw
 8/nKB8PiilHCb8TjK2l2MN/+FcDwc8oeSECj6PrCZtiZb4r9vJUSx3qTC+K3xeAudxPQ2uh5APm
 1o4LHsUWgJmQFTozN20cKbi8/V2DcQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX9SdXc2u1aZnq
 UWzDNbx6uGcIorEX3n681OuDnvjeNtulNhJeV0oRga+2yIv6WGMMjeO7Kt5nfAlfHBnKy9Oe+vj
 7QV/veuJlTHVWVMicHCbigbn11Qm80xAZUGd6BPe74CYlxvqBW6h8BTy50X6Vpp8Xp4Owc5Lqu2
 LH7LiJverLBhWTcHsIPxXlF91zUdB9xBHyffQGNb2VVrQGvy1FizWIbVVN3Mnw+1ckq97vgz5O6
 hjhQed5wN9wqchW7x0ErL1p5//HI91ADERg5SIIzI0Xy6y8O1dSOaMbFSp3J8Ycg7OFATvDO5m5
 gMFC65UF3TUAW8kTlPJGrB0iwHuWghZP5/pnndcMTJH9a+Ba//JCVAoH+WDdyZSEJVP4dkBqBx2
 a0ZrWb0doYkdyvgEesBJNVoR0y6v1nAWhgeSJz1zQnxNTlH4Zm9rhdTvqNgeTtEYeBGRczHQfGM
 5APmJPFdhXWhQa3GWKA==
X-Proofpoint-GUID: sibcaqmu7KvGwxPmsIYzwsO-hkJsBu6x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Hi Krzysztof,

Apologies =E2=80=94 my v4 reply explaining this was accidentally sent only =
to
sashiko-reviews and missed linux-bluetooth, so the explanation never
reached you.

QCA6595 intentionally omits qca_disable_soc_logging(). Its diagnostic
logging is configured by NVM, not by an explicit HCI command from the
driver, so this call does not apply to QCA6595.

v6 adds an explicit no-op case to make this self-documenting:

    case QCA_QCA6595:
        /* Logging configured by NVM, not by an explicit HCI command
from the driver */
        break;


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:25=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 25, 2026 at 10:09:40AM +0800, Junlin Zhang wrote:
> > Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
> > QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
> > factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.
> >
> > The firmware uses the "gn" prefix: gnbtfw for the patch binary and
> > gnnv for the NVM configuration. The chip advertises wideband speech
> > and valid LE states capabilities.
> >
> > Also fix a whitespace error in qca_power_off().
> >
> > Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Same comments as v4, v3 and maybe more...
>
> Best regards,
> Krzysztof
>
