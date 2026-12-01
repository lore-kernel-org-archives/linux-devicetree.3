Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114844;
	b=jnD3VbY3Bp6bRvNXTuHXpeuzrk+ahqY4w7sYM51NymqDUPQsFtHAkPtj4946weN9hA3a
	 rz1eyS6KRXqU35AJlBsWJEy8BNYeYhsJDFYpgBSrXggVnIciosUc93INXPnmXPNoY9iWU
	 a4VoPBtbo2tnl57l0mG5uku+If1rR8bE4/dmMe4loyIsOwWvgxcvVcVFpBrMj7xT8NYUv
	 5806YdK8BrdkyayvXCdWKwrLgU79vP12uI2LSbRMzLC9l3okPNaYli1AgkZU4QxO54z6p
	 baAp4itl0pvivuW+/vR/lZLeyRYD1vLSg9bXppEhyK7iRWm4rZBVsrnL04g7UA35GEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
	b=iWaMELAw3zhvj5FeY21EBsRGe4v/gx1mmLWph/rd4KeFRaEm7CICLAqZikgRNn9hUlYm
	 GyLmFjoz75KW2JFIhPWyh2CLD+nvjmRwN26H4aBrdkSVmONQWPJOC9Bz6RIngF66bgEHz
	 aUuSJ8MjEADlGw9XOg9oOd1KS2bYrttrIPAfF6stW3UiYWAbbNS6ReCU9SVk6YBpgf2eV
	 Dcg9uhPye73k1mo2eIPLcZqJjZFCCJHibLsBcIBd1j5gC9LIO2pPBRb7k9cChSZXPdN5J
	 O1nU4fjzboWKnahjbku+dJiTUN0gJaBJtExZkutHzb4D2x+Rwag0x5oOs3i0dFLMJxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VLWUHpb/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA1F606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLWUHpb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17v08t2693823
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 08:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=; b=VLWUHpb/+EboJH/K
	ymTOSmEoeOtCAQYIGzz4ZoyRHpjHTX0f0ShfN9QhZeq25cOFJyfFvEa8cn9SBey8
	QlxmKt/VLLqGywHLtnSfmhtXwqxjxt0r/1isEH6xwMua0/D4Caxa1jUCLRiLrhHp
	hvgUzJPituXiQUdgo1DaanJE29UMiQbblN+U5waGJnZjDSFTX/i2pOtSaiMYsVM3
	J7RbGaMcaqEPgttGfJZGih+6071l8zN6LsH/Edf0nNU6VVX/YH51EAIa8+gMdCYU
	B53NeV3aJXBbaP+/0Aqx1864mUUGnJgr3OOjMAIjwadmel8OBwzM1TZOFE83Hmg0
	up3HRg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1g6jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:47:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so10520294a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114841; cv=none;
        d=google.com; s=arc-20260327;
        b=YMD/aDzu2MZBBu55hu5XtGOcxGZ54UnbmIjXW8fYXBw9+roeiIPbFABu4rKEyJfiDT
         1FvD8bNOwsPgEHLo+E7l7u2WdAoCoOcXtVGUWoEdnSsuC1obLRZ/H2Rq+sedH7ixSHjJ
         qJ5UDBcUCmyCeLAAUySzwbS8tBjz1uu8w9+mNVk9B6T3/R9/MEcbpo68pX2zgxf/HxK9
         b16QrY4vmVhYeHipMLYoJNMTtXkiPMGVfktl6bJ0SpF4f1sNaZtmOZFmINiHWT+vp0Lz
         NJe3Bi7nIjbkU6cxZCgvGbwsMIu7MaVnWXGwtMkL3eJCz7p6K2ZqCA+XWWLVoixAguYH
         z7XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        fh=6EkU7dDWD1NHtsd4fH28LcHjV2M6C43xPefeK+Zjrj4=;
        b=LkkMUr9Z00YhYqLH+PAhY/pEb4pRdYzOF3sr74CiPyKN+MuxPu9o5Xie59vknarHUw
         D/q+20jbkFYDk3Zxs6qnlB3LdgbHfju7OzRxjPL/WyhIgLvNpa4/37XUjiH6L7XMBFVM
         7anvlo6ZL1krSrCOk5cqRg6DCI7FvBdz93ATLPAwhOw5FOy4jlqT3daMcr6HOESc0Vn5
         Juu0vlVkhBYtCJFWl4ZBSE4E4AY9nuE9Zo/TCLhuB548TpyvQzHBJQPVxu64lSxTUj1L
         /zBRvcW4Rdif/LXJXZiIGeRwcvYtleNvR6UxRfvTtutIj0ZnDun7mu8DzbaohP0+99zW
         DogA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114841; x=1796719641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=KU26ek4oN7gom0Kvh0dyo8AjIpcjaL2tey4ueVs2sfpMiuwvnYRnNMbo3g3YClcYq4
         iA+EAnfzI3tfqlKfkCB6rgIVdtrTXl4n9mAKhV7CBQglZXAeRICVLBp+3Z/sa9pVd4Jn
         Spq7Y8ifhkbR2CGMxnADD8OiF0IUAiLyQYxDWbEfwRFS9dQL06Tla/KxhbdkjRAov8kp
         jX6MY7up+BItYR2sUSg+Fyob1Em5cG80UKEhcDSW7LGJSnn8ckmGQCBO9HxLLcwwsZYe
         IsARw/6C6H3bP/sZqqBHxJpT3ILabVRw9S2J7nUxy8xuOLj+Zlm74mBvNdfqF9EhreUV
         gpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114841; x=1796719641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=Yyo5NXUS/yS5gXrP10caxG0WoO6g41L69i81B3BfmqlyW+5NFZqh/cFvfwTMZZU1O4
         ZCaaIbGPaCgjf2swOvub91Z7BbIC8injupYNy5fGYCzZJbPdUGjEPRgf/dCy7xtKJWnz
         TywCM9FSAjNLUH+Z9fmBtsrC5Q0TvpVWG0zzUjupz++eupTBjeNbMGjLXnHotgYHu23E
         Hq2VjEDIXx/sfATtLvhqP/y45GCkX0q7VjlAMdLXZnv9vWZqu0/aoLyWOg8vZKi1QR5b
         pAOpf5RWlPmI+ldRHA6EfpNPX5JhJAKf6ZukwW5dcVw7Evu7RXKO+qrLpobb7FGK0Ofu
         oK1A==
X-Forwarded-Encrypted: i=1; AL+hErEiGA731SMcBLn6k0fItHjCOOWpxGv89bhMkzt7WnhFsiS4draQbv5De3xHaMJHiujpAQEfzjxD6DOX@vger.kernel.org
X-Gm-Message-State: APuU4Z+6wifw3w6uEd6OBKjYQI6O0Ib8vvxciFRLdh2KIxEhIQ5gEtep
	HJEQxt/c/8V9xv0XN+Gwi8MAQQHPT4RpBjC0U3A+LB9MjetHQ0xkk8ogATpX3/ObvyIzJ3FlRAd
	GSou16rIHf6Cd7LnkK3eQHpYkdE3rVX2VPoXz80vwjxf7qndQQ2kc8Of2zEJhu3QOodaTvjENr7
	WZ+k8avnqqaH5w0DmNrzdDaoY0IVlt0HajhkN/HbE=
X-Gm-Gg: AZFdTZcu07usPDcmmZXYnPn35PwtWlyJYyiDjPpfBjY2/brZ2TKUUwLlZ8CpcdspbpH
	aFhuIbgSqR2CINJWZyX24VbKcqymJ30DE3ofiH7ZSdomyGDcmnk3MN0XRJ7JoOf2DkoJPMJYREm
	YOx6yVrLh/U5Vf0cynUdIqY6viE6YEvgU/awN3lYILxIXfd7/8JG1BVUPd7w==
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr15972048a91.53.1796114841223;
        Tue, 01 Dec 2026 00:47:21 -0800 (PST)
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b532db0508mr15972027a91.53.1796114840752; Tue, 01 Dec 2026
 00:47:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-10-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:08 +0100
X-Gm-Features: Aa3M54rK2EPQRM_-WeImJGfxAs7tfiTDKZ996r4MwNv8_cexFJNF9d5-rrhsqmU
Message-ID: <CAPx+jO_-X2mnoRPt+P3K-D8R4FC4YA6gNYhPskeufyPx21uVbQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data
 into per-device storage
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 4tzIcLbCEo9uqtPfmBnY_pzxdDFo7IeR
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e899a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=SKfbRWuiv0t8nhlYpjQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX/DelemCY+xWY
 2uiyCn1DzLy+W2wpW51MwFVRERl3EyTbGDp82gr9Mu9MkZcfqFA/SKlFxMamgbPBbzDA9TnhV/L
 1nhs2LHeUNqN3kcGdBq6ljPxLQ+RasM=
X-Proofpoint-GUID: 4tzIcLbCEo9uqtPfmBnY_pzxdDFo7IeR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXyD9GcOnJKgp+
 FUIfnP1spDpDzpW3dZdvub7utieRCo4Psxdkq2AEyuEsbabAqVd3iRhMFL/6AAymZwg5m0E/35s
 bkpqc2lCMfuad+9Ecjte55le++ggl9THrMJXyj6orAw6E3fDR/5Ik3yzjhiY9S5FCGbUrqpzXRA
 7XItZ8hsKkjlfaa3mxH/FIiVYWNsUYDIgk5PHjtKVwNUAzuaLeYsD5XR/lrN7QqyXlyGOs26u6x
 EjyuX8mLqsAKfUS/ATgANSHh2JLqZK06u4ljbXACwSA2PPEuFVCeWyMjX2aAMOxpKw9XvoYovXg
 HVYOQHYe3dvqTEjumH/iOmA5S+21+0Pb7+hsTeRi01K1ThkCDs9DSkwOkN5CyJ0QGGdoI8iremr
 AsTf1n6wKv8oEmH0pELwffBAng3MwDIQ0GS0noXm9QKGiX1CAT8KCFo1qkM7mgPNPwKHeIyHVSK
 ymh4MMh/Cypj/jNEwsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> Instead of pointing self->pdata directly at global_plat_data, copy it
> into per-device storage in struct hwbus_priv so probe can override
> device-specific parameters without mutating global state.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 4f4bd668ebd2..2f25cf0028eb 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -50,6 +50,7 @@ struct hwbus_priv {
>         struct sdio_func        *func;
>         struct cw1200_common    *core;
>         const struct cw1200_platform_data_sdio *pdata;
> +       struct cw1200_platform_data_sdio pdata_storage;
>  };
>
>  static const struct sdio_device_id cw1200_sdio_ids[] =3D {
> @@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> --
> 2.56.0
>
