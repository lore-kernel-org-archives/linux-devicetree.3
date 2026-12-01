Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114875;
	b=lX/Ynxeam6FQJR+CYJh4mIMtTmY12vJQyteEjjXY8KalpKBgAm2OUjVtcDpwBDdJiMHu
	 JSlg9YVy8gZNjzBHkf1miNCXUvRV2tam9vuhpOVpjpi0T5TLmC5jF7fPg9GaGR+dh6vz1
	 zG714A0DY/VERPRtRd1AYjGoJf446y+q7LrJuNVLkENgYprNgIQ2qHHEvcAcyVMCZK3BR
	 xnStiwnEDPFm36kjVxDXt0IGe30khEpdUQfYGQvYN/vuNng35ZQcX4/6X2Z7RdB6+vOVf
	 OqABFqk9J0lXwExIfU5qEvL9yOEcPno0Oe4eEZLAE9R/gSLFMoNpFI89SCueF2SLgfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
	b=YN1elYLTle+frG7HdQTF4vZXbo0lVgJyDaA+mZnZMoADSV328tezqCIF4YeRQbkyuYek
	 orlT0rcqnGjgXk5szTPy4fAOQXYbKgwvyKFniyAcLHxXyJTBshSV2mwgnvxrLQmZIH0lN
	 GAJoPd3VXJYQhIHiGt0C8Sq+OaFhe9tmQvwdzxovnuqhDFjewZ76QslTWr6xMzCZcizY4
	 YTtQ4GGlhA0iNayNcOK231QXdXji1gSx/XiDE1lOuwZux/Y4sJKWoOv7evwpq3mtcyPoK
	 02HTXskPOATtHfKb9XMt2EwSyIPWFlaEqThpN158kFZWUMGrP8xtl4VENtLN0rl1ojQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09910606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09910606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B184HZ62580267
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 08:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=; b=Je1zTvUmgWp0qv7Q
	f7R50132i4bR8pUr7TSYcEszRTLqyVr9W8kgLULFCSDmiQQkbVNNo1SqAzR/ZbSe
	y98sSwxmH2l8TK/ND5hDMnPSq8q4HLqcT9/68DsLSmCMe7TSt9GW81Nh+fy/aaXI
	up2zo9QZWtiJ8l5wiEYFrXbCr+gr+phqfJhVvdYGTP+4iU868MOny0MYeOQG0Vhk
	IuWd2AEnKFxYFDeHFtTCrBiT9lIuimEML/RQ6zb3LIGGorGXKAcOmHqB+0K8vkqu
	BsLBBnVKIeSVLfPPlBd+a8j3t8ljctiI69PSlwHHn9kg/hsaAJ/SXNBNoennTUlA
	0svVOA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3kgrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:47:54 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso8459508a12.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114873; cv=none;
        d=google.com; s=arc-20260327;
        b=WnNratUHj4YfH4XbQHp8N/6WojGsPuIhnJIhFtjGOGNHDRu3/hOVp/d+C1hTPBm/oD
         simFNCelV8A/DOwHSsoDDe5ckCRHlN+4MzgB8dm1g8CrFllcoF31b2ICr14V6fMaRGvH
         UFYUL01Z1NyQvk641cll3JMjO5NCCTLHWue4atOCz6WXPAzrBfrj67U4fxbG3O+KOgLa
         94ejtaSOPAak6EmKAI9MtzhEDUYq4gxpTIMa9DXENUcnC+LoNs9Rc8zFhcCvfgnoEhF7
         5E7XWBI9+olpYZnLU1EKTVy3fuHuLuPsaM5p6TtnyOnBgsFYCSZ/RxkON9CMUgGplMsL
         NVPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        fh=f7G2d1/aLxjZ8cEhTKoP/+JCThj7FNlnVjgE2qoa0Aw=;
        b=aqaTJ5NZhUbHidAQnJCBNeFEJ3F2gutbzxaxqDv7G6iRieOKsvX/PDFkU/vVNQzwu3
         RmL4EO3L1eWUAS+9wPrmFefWgRoZI7waUzfmNCkMy33XGX+NeMUSfRyNcXYUkveHkmqW
         Hg4MjJsCPUoGzfbvoNOZSzP44rHVD7tgBDPnC+21YFflwqKuKJ83L8Rxmh5l0c52LHg8
         iMVx8OTVz3ZGzAv/7jp4AfSK69JkfvylgUxdi+BODFtm+FWRaTXj8DEk0wNeh5SZWR5R
         yxkA1DTBgjiq4ZzlL2bA7RstRxxsCBQtrDS1/+IzssQ1T2ciFnNkxFu3COZbDEUi7eoh
         Khgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114873; x=1796719673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=G0+qo9S7H7EAxbccgrJpUpI32O66JZl5KodUt4OLYmsptzUajcINpNhy3V5LsNSiDF
         y4/BH4wzST6QWj18Cf7CZmtIuzHEmps5ySoqO+uQumTzNK/x714FT4cDKj6JGXUO07h6
         TAUShm+ssIS++/BZTFoJIM7sL5HK62UuPd6+QnQRzfZxmDpbeTyjg2Pzn+Elh6umsXqq
         us9hmBZ5lEGIyPEO2MEgpp2N961hRxOWEREyvqcpoPtxOTTLRVE4yM6gcK2Kbo8G1+jB
         pI463fKqsUOXpS/ONZiYFCZteEBRkxZBVZTrusu9mMeLtLO6R25fv1YageOzDsYuD6vX
         EJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114873; x=1796719673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=ZVp8/nfMfT4/2dRc4cuioNiSTpOIrLOCVNIZC5ukOTd6M6sleTRNMEwT6E9MU5CgnQ
         6Pf2tcAK6Nk0UbviJIn00oeRtU2MzU/C4knAFT3jj96aNqp43bJLxlN080QIYhRXA+BT
         mvoDQ5JppSJ57gakO0DL+cQtTnptHkE5n9ioKSsiPItTajjQ2dweRO9OtJ5rg8ftB/jF
         UmIIog06ZalQTHMoZ0KEXDZqwKX/igiQyKMf4EdgCAzAuTkalVL6jgw3pBn8Y3tmIiRR
         1BPkZHGjg21WMgLK8ZwvinRdqIHQHF2w98VG8cgvs6TJvj6TFcbzv4UiVM3HdP6OC8l1
         fnTg==
X-Forwarded-Encrypted: i=1; AL+hErGlsMh4RtMEgMYQ/Xv2h5badThtpQKBpxYe/USfa4BueCr8AYWbZXm6Ful5WlFupF75c9hBg6jl8n5j@vger.kernel.org
X-Gm-Message-State: APuU4Z+JKeCb6ExaFIfdLp2ZDmhf44cWvLjFHhUniBxw1cQ7C89Igxay
	bdfeVXncFhFDrrphJXJgJp2PdwrXYhJNJUqYOKmNcUtzs78Hl4PZXYodaem/Rry75nv4ed8E7D4
	0Gtw9ANUidmVWXWoF9S3ZIwGSVW4BeviF7fmJoLTqOa4C7xfGAp8j5vf6qsWU0e3eeJGjSQkcQW
	2UeOnB5DoOmr2PFqefQC4ex1KhinCNUwFjOriOp5E=
X-Gm-Gg: AZFdTZcipKVkZqqtAViT7t/hrF1z2XYEI/Qu5K0QLp3eUj2q0mkHB1J4a/5mdJf3D4U
	zNnRnDjd1hDPv0cDoc6PXFiwl7qiVy5LTNUMLO3vLkwA+igtuVPs8qeKzyzU5UfvBtcHS/xaFvp
	vIQT0AvEUQBzvt3/4CtxZPuVx7MAEWT8oybcBjhC7HU4iIxWHlkPEPS3op1w==
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr37814454a91.48.1796114872843;
        Tue, 01 Dec 2026 00:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b41c95e7cbmr37814420a91.48.1796114872332; Tue, 01 Dec 2026
 00:47:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-11-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-11-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:41 +0100
X-Gm-Features: Aa3M54otC15hf7tNVGpPwS2afXes-UDDoqx5xlWBQhP0rqPRYhQWoesYmH-Jf7E
Message-ID: <CAPx+jO9jNVnbUbfmn8FQRG87ML-PrnJvLAOXry-qf0SW6AW94w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 10/12] wifi: cw1200: check
 sdio_enable_func() and IRQ subscribe errors
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sNp-cNjAZjqxW3w8lrWsoJkV_7b2xMe_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7ImHfmLxVCf6
 cijbg0wvM6zGF6bhEdDe/0YhDY8a9vqYuLaXqWaMucRMuhrclariRDRoG7ftUdDZNjPykHflrlm
 7erSYXGZ39LKFiWPoMuw7ayBKXYGD2KVy6uDLRU/wwRiYozBS9mHWBMXNk+OOrIU29ssobEIsGf
 leslqXNwIWOUfBZwoAOSyK6SB5s4v0lLKpERWiMZipC0K16rETyNOnw1a5bPVEH+Q+cVDPNTOMC
 phIPZ5Dk2vFd3c2cafQ6HiNjtC4i/V7G6nFb0Ptyb4dXoW3DbEhCv/WitmCXFABp8K9LE6BAgp+
 VWejEj+gf0Ni4dfpG0Gzq80SQ7TFDVtQ0FsQDSfShz4Ukfmufh1rJVuCObtkfl/ghLI+El9fGAA
 sJNtxl9QQ4tEAOh01ONm0JCOOEjEhB22xUOcUTtKhvYOBw6wRgpawal66+9BvghyWx/VuJuTims
 BS+XpNoniLgOEUczD9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX432+OpN1M219
 bz4+sChNcXKzqVtTO4JYaUFfY7y6FvNsuMp1swGnsFczZMPO+f70Pdz0dDeuMzEke7Is0Q4o9nw
 jHJZedFZOnS9zPVyjxSv/6/LZwUr/nc=
X-Proofpoint-GUID: sNp-cNjAZjqxW3w8lrWsoJkV_7b2xMe_
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e89ba cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=xu3WEwhe1dJh1zfISB8A:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
> overwrites the status from cw1200_sdio_irq_subscribe() before checking
> it. Handle both errors and unwind setup on failure.
>
> Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLA=
N chipsets")
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 2f25cf0028eb..b992f6cd6e79 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);
>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
>         status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
>
>         status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
>                                    self, &func->dev, &self->core,
> @@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>                                    self->pdata->macaddr,
>                                    self->pdata->sdd_file,
>                                    self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> -               sdio_claim_host(func);
> -               sdio_disable_func(func);
> -               sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> -       }
> +       if (!status)
> +               return 0;
>
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +       kfree(self);
>         return status;
>  }
>
> --
> 2.56.0
>
