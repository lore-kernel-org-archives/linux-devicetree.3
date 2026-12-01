Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114916;
	b=Ms6/PwLiTidEIR2A5MCrSx5h6DS1ui+hLj/m3qJi5D0MjwvI8SPgnEuliMv5KcXkREvr
	 OWOHpt1pB6gRfS/q9/ySuDiL3gvn1FCT5Y0l20mN9cZ88cq64cUUtfjPrmkSd0NlSYgHU
	 TBsIywx23X2fSIifTpzCdEDc1KoZIMDyL67uMJNFThqilC4bTW6zVu3W+cjNbgMtnc8Oo
	 pZqodBCO3YUbsnf9UZ4QCf6iPzwCtizOYi3X/eJRUU5DqLIfyF6LkckuWzl3rGt5KGn/O
	 p96mRZL3y4Jb0/+wzMAloS3QamhY0FJ3NGVhR6MsMO1krULvpmQPjGkBhmcAr5Vnz8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YclNSUSxMMJd05nqoXl9IaWUF5wUTy7a2zJ8vymqKOI=;
	b=H+OtIjL0cjfax64zfFQxv1hpV+1Jjz3xaJ+eNFbCy0VF7Z0bHN6CkWXswJd5y1cWEDHS
	 mToLZrpuyR2LUXvhy7xV595A3Sr/QgWHokNhlew9U4qhUT4KFqV0ijLmGszxy8QRRcaFR
	 laudC2gGTQL4pugxEOMpTdZuQfeSMFooETTCzDFFWR2EBoHio1wzB/RxySDN9qcydKvr7
	 ylS6BmhADZ9vmamrcDwY55UrCOpVgb6iEa0PFYEbvvXlIK4+pmojnFo1TbMMHOlQUCAct
	 pkdF0QHhHc7T0NQZbR1f7O6rQDGtJW6u1c27+cXOCJzZVU+1jfvCMx3eDBHxTta7dCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MHicyiQv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeFwLzQ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491EE606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MHicyiQv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeFwLzQ1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xcca4156792
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 08:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YclNSUSxMMJd05nqoXl9IaWUF5wUTy7a2zJ8vymqKOI=; b=MHicyiQvPdrCYfrR
	2EX1/3j5I08bvcrGcT4yiuwtFfNzRRIS4VLpsfb0U6Btl0OcmOywUB82tsYCLc6/
	V2fZZjrcgZAXa6kw5WuIcOQlg2nio1tqf4d7gmSDV6Bw/NjRqiZSzMr213k8YyjH
	tw58YZ1oB146wC3m9u5ao5anM1lHwqaJKhrdQ3G4ouIf8ZM0du2qRUj7HwUsYecS
	O3xqCXdfngXLZRNESkB8wEtU2swt5TB9oQa6FptQ/YH5BTn9jnWL5o1rEZMqKZ2y
	8MwxPRD1jZcRDbbfhN7hlVHzVi8cf8UZc74/cs1158GXUb4awKlzJ8W/0rLFhdf1
	Ss8stA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts132h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:48:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso105863035ad.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114915; cv=none;
        d=google.com; s=arc-20260327;
        b=RdAq54RdkLBpMuXGlkXYmLMGzdQiMqGnb0/e8uHbYcm59UjH8yPQEgDzI8uvIPbiNe
         x+qmQ6lpqUS64uJT7o74ZQJRL2/SWzBJfDOph0ZIRtyoEqYmX8pSp0JPwlU+GoTQXKBJ
         rFXXPnufLZr72ibX6cAasAN5Uj5MBmrzdmJfenWLfmqku7yhKZ1/TGB3+MGdwWrFMEQ8
         SdHD6dMw/zP3IqBQ3u0YVjGq4BPCNzWkTf2jiE6CSnOlIm9hMRiFWSJi/CpoxY2VmQe7
         Y8NpyFxSv6vMp02F+yET4pN/L1ByR+jS3PG93WCeMkS3H2FgMr69LbJ+D+SFUH8jtL9Z
         IVAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YclNSUSxMMJd05nqoXl9IaWUF5wUTy7a2zJ8vymqKOI=;
        fh=Vgn2G9b4SLAPI55/6HyCIQwH6tBbOoMKHnrtTUAcd/Q=;
        b=QZnkLRnxQeG+xtYjSPMcBlKf3cTtvxNPuI4Nobm0g6zyRxKRudCZGw/s8odUO6QiyE
         /8ksZG08J9tO1NN6SRfJyALHjg7MwKci7mlYmnWqUGlSBlY3DiKmiWc2Te5WHojq+mDP
         9RarI91lZV99M9VxxbWRiUm0nHxJ0rWiK8WzoaV1ofl0yESNyBSVbdP+agWTRa4gxxYt
         UJjKhskXfE8pZBtbaT8R5AnWItlkvyVXZcw9/r69AgoI87vhG44OykZaljuvWtnOB6FC
         o8JcNEIwroPLOMcPyYboMcWFj8Wa34gNhcVimGrTzo0Vw4CiIJhdIrCkQXxygfth4RPd
         Hvbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114915; x=1796719715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YclNSUSxMMJd05nqoXl9IaWUF5wUTy7a2zJ8vymqKOI=;
        b=MeFwLzQ1kxOOiJnPlgxXCwDgbIVxC7old5+eGJRKw4lTw+KuoyeZTPkvDAwlft7FP7
         3WQXV9499KphDmse7KvMP9sU63ajwikG8DY5QoQ6VmeCahPyJp4GTMUeMW/dgYymjd7K
         oJa+T6LUUk4d9OGxpIh5IBvbRh9Oi3HztpGsVGXxTRGECKFy3n9At2s5Vva9FXzTPS+d
         oObqx7uxfDaT7+zyjpIyAzzN6eWjZYa0Z1aS68gkpQe3dW/nRUqGr9jf4l9a4t67+SY0
         deqPev5X3FqPpWK+xRBWArKuIeXSpZvxoWcoWsvjFpkJI+wXlezvDHuEC8r430ikU2nY
         gUIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114915; x=1796719715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YclNSUSxMMJd05nqoXl9IaWUF5wUTy7a2zJ8vymqKOI=;
        b=mxSrZ1L1foy2NBgSsbp2Ti4CTXvLAAp1jRbHcXrdrVsab0d0oShuUSWxdiJ6RPz2Wm
         QW6KPOQvVMfaDYKHVXnNYepGwUipBTjxG6dddH2vzGJWPCmZ7wYxpz4t/Tek5i6jTv8u
         jvXGK27kuxWGbxH+z/Eoev6psOyIwtN/bIzkzG6Hlvkzrkapf6f+5FKW8I88eSlKWZqy
         DmxSwMA4bGMLYNn+jnUxcD8vsu8isLhG/h68QoXWqUICLXH5pfgtEOAxRpMdXNO6xLsX
         zEV0QDmSheW57QpPNhpykHgb+XDvxM629vRNmHXBCVS0gNssvbF89WojGKrlcYDEC0Ye
         D7Qg==
X-Forwarded-Encrypted: i=1; AL+hErEGFjcEA/KGw7tXVMIY0v4kJpVcrhI1DRBhnrqytMyUND5Yqppy+NXXExbYwzdzbsri1EZDbAHcYnTd@vger.kernel.org
X-Gm-Message-State: APuU4Z+CTOUFM+LYvSxfbdZWgaaTxZN0xjVNzhbZjdd+Eqr1S/JWCDV/
	AA4XgsOzwdl+BgAT5Su1i10PVMMWVm4cA5ceHbKd+if6R3FbOitQq0HbVqgyzeRKO0cctch8iyx
	or9ToW6nVp5vvPnE9jXBqP6l5l35r3aSpuwnnC9xABgAr7L98ynNrZygbecSE4ovz1Nq1x/38gF
	BnzsqtlRjnEjoIcvql6Gf6GBgdnQ1fit/wG8VGPk8=
X-Gm-Gg: AZFdTZfSXbIdsa1eRCz3sqmj6lQAR0E7A76NGdrKr97L78N0m6c5lCega77ghzirVkM
	+r8oyP8FWHglX5A29+4yAtImWhy0fK3d7Xmq1dpoA9SQWUB5BfUDgqsTi2OyDbdtJ4qm3U1ScCa
	ONgMPEmbYsPZhNh7a448iifv/g347viqhjQbC9BKQo89oWQtUyhWH+ULjKgQ==
X-Received: by 2002:a17:903:19cb:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f03f1df637mr385687745ad.50.1796114914559;
        Tue, 01 Dec 2026 00:48:34 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2f0:3b78:29fa with SMTP id
 d9443c01a7336-2f03f1df637mr385687505ad.50.1796114914002; Tue, 01 Dec 2026
 00:48:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-12-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-12-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:48:22 +0100
X-Gm-Features: Aa3M54pryqElMY_Uv0n4MmSauDRwSZkS7Xbf7OIJM8TJtu_jNYKhFVXrWzNPZZk
Message-ID: <CAPx+jO8rGen07fxnvRg3Aa8CfSYjQWnCA5e1vfzVwz96Dg4bpg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 11/12] wifi: cw1200: add XR819 SDIO support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX9B4Qpziwexaq
 WMAXzX0GkbuxwYWYFwqhRRNnPAmCzL+SCna+3SV0d9EE8j8wPRlxOWpDE7EKCj0ay41PT7KQgTn
 F0q6Lz3EJgUuzq57HmCc6pZ0k7nXF8LwHT0N6OFc5XsgLiVf74fBG1vEzHTn64htVZIy+cUZX+k
 ybUU5mkOnlymKAi/JMJd4Pq53WGyr3KEXLBRvAcaSwY8D+RXm5f2oLDrWMCv32XNLi3fEuwssMN
 UQDxuvtiE79fg36z8Svn4ocm8KejPg/IazWWx7sQzgXGhWeswn8pZcqZcLpfjrwwl4+iQ9soeGi
 tRjzua8G3foNMUHL8jwyIjwf9aga5KVxqNikcKo4tbAdf6t3uuClOkcS7+TW/1kXcuhO7fffK6b
 Q1ChvG2pOstKLqySNTDvYGN/yur5XxBiEy6RUu3RNc4sgcQIuP6ht4Kl29B2EsDk+RlDncpvoG1
 bQx8m1cqRsqoFc8tphQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX4+6Cf718UDjc
 UfPlS1MPO5v/MePeK5IAO/bBtM/q0jeaa2QNyFHRvHlBychxlm/+2/qvTcJ7KAHtz1cipPq9Geu
 SQKZd0SyKSyvYksoW4zEfd+WRk2aaWw=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e89e3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=JZX334jyzfvO5okk7cUA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-ORIG-GUID: LQuH0E9BJxKnEcp6zJBXDPzzIxUHO4j6
X-Proofpoint-GUID: LQuH0E9BJxKnEcp6zJBXDPzzIxUHO4j6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
> card on probe: disabling the function leaves the host interface in
> queue mode, and a second firmware download fails without the reset.
>
> Use the board MAC address and GPIO interrupt when provided. Otherwise
> use the SDIO interrupt.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

And feel free to funnel this via the wireless tree.

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/Kconfig       |  6 +-
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 97 +++++++++++++++++---
>  include/linux/mmc/sdio_ids.h                 |  1 +
>  3 files changed, 90 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/Kconfig b/drivers/net/wireles=
s/st/cw1200/Kconfig
> index 03575e9894bb..8c2f759d8bd8 100644
> --- a/drivers/net/wireless/st/cw1200/Kconfig
> +++ b/drivers/net/wireless/st/cw1200/Kconfig
> @@ -3,7 +3,8 @@ config CW1200
>         tristate "CW1200 WLAN support"
>         depends on MAC80211 && CFG80211
>         help
> -         This is a driver for the ST-E CW1100 & CW1200 WLAN chipsets.
> +         This is a driver for the ST-E CW1100, CW1200 and XRadio XR819
> +         WLAN chipsets.
>           This option just enables the driver core, see below for
>           specific bus support.
>
> @@ -13,7 +14,8 @@ config CW1200_WLAN_SDIO
>         tristate "Support SDIO platforms"
>         depends on CW1200 && MMC
>         help
> -         Enable support for the CW1200 connected via an SDIO bus.
> +         Enable support for CW1200-family devices connected via an SDIO =
bus,
> +         including the XRadio XR819.
>           By default this driver only supports the Sagrad SG901-1091/1098=
 EVK
>           and similar designs that utilize a hardware reset circuit. To
>           support different CW1200 SDIO designs you will need to override
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index b992f6cd6e79..330a4d0946bc 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -18,6 +18,9 @@
>  #include <linux/mmc/card.h>
>  #include <linux/mmc/sdio.h>
>  #include <linux/mmc/sdio_ids.h>
> +#include <linux/of.h>
> +#include <linux/of_irq.h>
> +#include <linux/of_net.h>
>  #include <net/mac80211.h>
>
>  #include "cw1200.h"
> @@ -51,14 +54,27 @@ struct hwbus_priv {
>         struct cw1200_common    *core;
>         const struct cw1200_platform_data_sdio *pdata;
>         struct cw1200_platform_data_sdio pdata_storage;
> +       u8 macaddr[ETH_ALEN];
> +       bool is_xr819;
>  };
>
>  static const struct sdio_device_id cw1200_sdio_ids[] =3D {
>         { SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_CW1200) },
> +       { SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_XR819) },
>         { /* end: all zeroes */                 },
>  };
>  MODULE_DEVICE_TABLE(sdio, cw1200_sdio_ids);
>
> +static const struct of_device_id cw1200_sdio_of_match[] =3D {
> +       { .compatible =3D "xradio,xr819" },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(of, cw1200_sdio_of_match);
> +
> +MODULE_FIRMWARE("xr819/boot_xr819.bin");
> +MODULE_FIRMWARE("xr819/fw_xr819.bin");
> +MODULE_FIRMWARE("xr819/sdd_xr819.bin");
> +
>  /* hwbus_ops implemetation */
>
>  static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
> @@ -143,6 +159,7 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev=
_id)
>
>  static int cw1200_request_irq(struct hwbus_priv *self)
>  {
> +       unsigned long trigger =3D irq_get_trigger_type(self->pdata->irq);
>         int ret;
>         int err;
>         u8 ien;
> @@ -161,10 +178,10 @@ static int cw1200_request_irq(struct hwbus_priv *se=
lf)
>                 goto restore_ien;
>
>         /* Request the IRQ */
> -       ret =3D  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardi=
rq,
> -                                   cw1200_gpio_irq,
> -                                   IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
> -                                   "cw1200_wlan_irq", self);
> +       ret =3D request_threaded_irq(self->pdata->irq, cw1200_gpio_hardir=
q,
> +                                  cw1200_gpio_irq, IRQF_ONESHOT |
> +                                  (trigger ?: IRQF_TRIGGER_HIGH),
> +                                  "cw1200_wlan_irq", self);
>         if (!ret)
>                 return 0;
>
> @@ -304,11 +321,28 @@ static const struct hwbus_ops cw1200_sdio_hwbus_ops=
 =3D {
>         .power_mgmt             =3D cw1200_sdio_pm,
>  };
>
> +static int cw1200_sdio_core_probe(struct hwbus_priv *self,
> +                                 struct sdio_func *func)
> +{
> +       if (self->is_xr819)
> +               return cw1200_core_probe_xr819(&cw1200_sdio_hwbus_ops, se=
lf,
> +                                               &func->dev, &self->core,
> +                                               self->pdata->ref_clk,
> +                                               self->pdata->macaddr,
> +                                               self->pdata->sdd_file);
> +
> +       return cw1200_core_probe(&cw1200_sdio_hwbus_ops, self, &func->dev=
,
> +                                &self->core, self->pdata->ref_clk,
> +                                self->pdata->macaddr, self->pdata->sdd_f=
ile,
> +                                self->pdata->have_5ghz);
> +}
> +
>  /* Probe Function to be called by SDIO stack when device is discovered *=
/
>  static int cw1200_sdio_probe(struct sdio_func *func,
>                              const struct sdio_device_id *id)
>  {
>         struct hwbus_priv *self;
> +       int irq;
>         int status;
>
>         pr_info("cw1200_wlan_sdio: Probe called\n");
> @@ -327,7 +361,41 @@ static int cw1200_sdio_probe(struct sdio_func *func,
>
>         self->pdata_storage =3D *global_plat_data;
>         self->pdata =3D &self->pdata_storage;
> +       self->is_xr819 =3D id->device =3D=3D SDIO_DEVICE_ID_STE_XR819;
> +       if (self->is_xr819) {
> +               func->card->quirks |=3D MMC_QUIRK_BROKEN_BYTE_MODE_512;
> +               self->pdata_storage.ref_clk =3D 24000;
> +               self->pdata_storage.have_5ghz =3D false;
> +               self->pdata_storage.sdd_file =3D "xr819/sdd_xr819.bin";
> +
> +               if (of_property_present(func->dev.of_node, "interrupts") =
||
> +                   of_property_present(func->dev.of_node, "interrupts-ex=
tended")) {
> +                       irq =3D of_irq_get(func->dev.of_node, 0);
> +                       if (irq <=3D 0) {
> +                               status =3D dev_err_probe(&func->dev, irq =
?: -EINVAL,
> +                                                      "cannot map GPIO i=
nterrupt\n");
> +                               goto free_self;
> +                       }
> +                       self->pdata_storage.irq =3D irq;
> +               }
> +
> +               status =3D of_get_mac_address(func->dev.of_node, self->ma=
caddr);
> +               if (status =3D=3D -EPROBE_DEFER)
> +                       goto free_self;
> +               if (!status)
> +                       self->pdata_storage.macaddr =3D self->macaddr;
> +       }
>         self->func =3D func;
> +       if (self->is_xr819) {
> +               /* Disabling the function leaves the HIF in queue mode. R=
eset
> +                * the single-function XR819 before starting another down=
load.
> +                */
> +               sdio_claim_host(func);
> +               status =3D mmc_hw_reset(func->card);
> +               sdio_release_host(func);
> +               if (status)
> +                       goto free_self;
> +       }
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
>         status =3D sdio_enable_func(func);
> @@ -335,16 +403,19 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>         if (status)
>                 goto clear_drvdata;
>
> +       if (self->is_xr819) {
> +               sdio_claim_host(func);
> +               status =3D sdio_set_block_size(func, SDIO_BLOCK_SIZE);
> +               sdio_release_host(func);
> +               if (status)
> +                       goto disable_func;
> +       }
> +
>         status =3D cw1200_sdio_irq_subscribe(self);
>         if (status)
>                 goto disable_func;
>
> -       status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
> -                                  self, &func->dev, &self->core,
> -                                  self->pdata->ref_clk,
> -                                  self->pdata->macaddr,
> -                                  self->pdata->sdd_file,
> -                                  self->pdata->have_5ghz);
> +       status =3D cw1200_sdio_core_probe(self, func);
>         if (!status)
>                 return 0;
>
> @@ -355,6 +426,7 @@ static int cw1200_sdio_probe(struct sdio_func *func,
>         sdio_release_host(func);
>  clear_drvdata:
>         sdio_set_drvdata(func, NULL);
> +free_self:
>         kfree(self);
>         return status;
>  }
> @@ -416,11 +488,12 @@ static struct sdio_driver sdio_driver =3D {
>         .id_table       =3D cw1200_sdio_ids,
>         .probe          =3D cw1200_sdio_probe,
>         .remove         =3D cw1200_sdio_disconnect,
> -#ifdef CONFIG_PM
>         .drv =3D {
> +#ifdef CONFIG_PM
>                 .pm =3D &cw1200_pm_ops,
> -       }
>  #endif
> +               .of_match_table =3D cw1200_sdio_of_match,
> +       },
>  };
>
>  /* Init Module function -> Called by insmod */
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..35789be747a5 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -27,6 +27,7 @@
>
>  #define SDIO_VENDOR_ID_STE                     0x0020
>  #define SDIO_DEVICE_ID_STE_CW1200              0x2280
> +#define SDIO_DEVICE_ID_STE_XR819               0x2281
>
>  #define SDIO_VENDOR_ID_INTEL                   0x0089
>  #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX     0x1402
> --
> 2.56.0
>
