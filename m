Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261003;
	b=tbGWmHR8bn+ulD7G0Ye+C3rj0774XDzvwgQReiPAjL2srl/EMv93/wKrAKRJtGEKA3Gh
	 XjtVzyUrQZS79v4sB2SRxqg3rXmKgCt2Ze+fv3k7JTFtNlo9lxlU44FQTQw5ED0F2TKLr
	 75PASzsuL04KkHehWpJjWMXe2mPIMwOVAjI+EUZm/NU6M0fF756BVkLjbE6jB1/vHSY0H
	 gPqKcZkz+HGwA8tXPFLqLAPlPSEJVnc4EFRbBZOFxyuIgnh0TwbHNJ6G3K5dlEMvxG3Zv
	 rbPs0LMZKjv5zVeK9UKRJPnLIkLJU19vakmgAFqVXeWVzDqlU/QTk/s2VUD93wDUi/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
	b=ad03EKrAlTkeNjypo0pT4G64Vh7V/RIZV0lPbuF4enGVT5PBF+Kl1vRtz1S7p/Qxm+3D
	 ZcOfnMcExBn8+i84EDU2akuPmHs6PiyDTZ96dJzmIRsLh/Hkw7S7RV2Z7P74FloNaDA8l
	 Zv+FSFdvpm27w4QlSBwpOrgOB2mFtgUadt2eiwIqsyp3SzFRAXbTIjHMJc4jkre7XP/Hu
	 uRJUOd9jzDK3IUnqiEjZ0T23ZY5vZC1Ecqhj1wvjo4c4IdHUGfGTL/xJYci41QOmhUoPG
	 iwBYRCmsJxmGH7TZbzRxRKjxBI+meKi4bHlyR/x851pFcxHeSqEkApBj4g7raRhj7rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EGALJn/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCFC606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGALJn/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjv7X962913
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=EGALJn/RxC2cT+hA
	K3Twd22NYdYGvI5nBexkC+k9ZHQJpVXybscm2h8kE+TlqytD34jD2jh+p5nw5+sz
	rGSmaYvdxFaadd1/YXGxDSBY3HcpCExGCaXFCYb0PEW4dTOCOlXwAcutx5Z5Vl1+
	OJNv2mdCCVbv4IWRxwpKmfgP9DfYsBNNACnaaV2V330uEbU4XGjTkNnqs2FPJvT0
	xoYkk3x7AhXZt8lsEmzeD8gXq2YS9xJl2tH+iJjLf0+eYm/ngbLxC56V3/NL6NED
	SjoBl8+HAt3C9CPrjRQcyq+tOBLQtiT5S9L95Ymyk8MZN4VNl+yGvSMuoDLuc1ma
	SvEwrw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjt3y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so2352887b3a.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261000; cv=none;
        d=google.com; s=arc-20260327;
        b=cFyLi7qD+t1b+Myc+eelJOdiGJ/FSN9nwMG3gMsTpKMfiK/reowtW9tw0+nX+nmEN0
         gs/xqciFNvtMyvr0yz/3I8DSlvdCaQpOy0cF5PkjHa2gZ9CE8Cu38F9ckc6uzv6MkGyE
         +7qPDSXgax224wiLCQfbCYzmBSvQdCDighI9KwqzYhDk5U/Rv4XWCqMnmKi5gELADqVA
         gEUy3IzLWmmo/eha29mEavfv+9TYiHU4ZbUITxZlEzmU1LbSKPfh91qNNzjesjznzos1
         l1w8QEuN4QCX3pHJYtEnU7pLLzCBNYivVOU8zcg8fMrTtYzxa0i+07gq2XZks4WJYwtd
         2e6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        fh=UKtk7gqXguStj9fva94m1BnW7QxurgcFaEJtPxwO5L0=;
        b=TxmQLmvhO1ndYPbgq4SZ+tXvW4oVXWs86WBSlcQzajqWZHC28NxIKl4iRmwTSPEKSe
         I/Fe6IX1Ly5IT/KtRdsnpnVD6JQb2MFAqMJUMGcvqfPoLvp4sl5X7LDaoIjs7Oi0Y/Dn
         kVbzwJY8mLuyKl5jXuHoDXuQ1LDI3hnvMDdM8Uc8jX5FndOMLR/eQuOk4LX9Nh/a8wdM
         QGRzACgW7a1P8gDlj2u94kzxdhPZI6pTsJI35+u8Kpa783XzIBK7hgtudhSt20XwGXtO
         p5Dha8b+UlbVkzqa/RD7fZBoMzGCQzp6sUqL2Td5XxGoNd7IRqiecZKtCWoJxxGLvCrG
         EpjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261000; x=1797865800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=dvffTsENvWbvu2/ii/G+CXnZdsTqUXoWZvFnF09bAJyUny/AHYQe2OfR3K3BWHtCij
         oUXfIZXXOWIgo1Bya4BRMhwEe0nv6okrJbmEruzZUe+piKxQgDZrP7szZpI+O1d6AU8f
         Ovpw4gUqu67Gmk7PzCos+J3fqtJU1TVbBZrjmrLZ77DhAuFtgv9Rh+7vjB/Ntlp96HL4
         syJZB5VpGNENpEc/ht1ptLDsRmmfWj4wDPRv1mSk0sy0LeVSYQfZVd5Nb7tnT6rTSOjM
         nr6QuJBB/qUEdIeGKwEXDoNfKdy8buV967QKK8SSQt7zvNP6/4lt17q4/FQI8gff6vSG
         kE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261000; x=1797865800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=f4tyH71aFmd6yNSLhJaLOb7RkBWnRqQ0JiJSbLuDt30Zu8EunbcwNC3Zx+7Hc+Eb+N
         L9lZDJLSMr9XOcFsx8Ecme5t9UtrjA8KROR/lUzZJ+0Cow1T6BwpRv5bbJFMGPRRHaxH
         SdCheqpn3vpIjHP5McuORdHn9T84YE1vkhCsToCWqrGyNJdgPKxUcdCmXbhFZXF8irBa
         qgEiC8JkTZQAPfA6KOCh2Zcx2V1crX1qLEXTVhIltyoDztYuJrrOV6+Z6S53REJBGNu+
         UqKrXiXSxKslDT1YQR3n2F87CSrgCQJsza/rpFwbbF5X8015lCSG/fhX8p29LTzzAD8x
         CZoA==
X-Forwarded-Encrypted: i=1; AL+hErGG3aV5EHuLSxWJe7iSrBrxDkXw5fpU4IQM/Djvw8B2PD8WqKOcLwY6sVR8i67m5LMN15I4vSM2t5TQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFalNvSrDWIdB03FE23yeeOQS0ujNDLs9jIqsPHeWBR2i3rsZFu
	73q49HwG+k15QlD93WXMiIuNuPDFFipVcaBtmIPLXdwEkos6vUgMHR26bGI+Ui9o+DFfMSwY1k7
	kw7AD0ArrNPagVY+EezVqvmptQPttyy5JGeX1leymBbbZdpIhly4pan+n7Mi/432aHr5oC+jv2Z
	POUaFFuPLs/3lgAV9XlZeThIbdIwWjjsowaKB6ajs=
X-Gm-Gg: AZFdTZeq4yaHV7O9JVlax2n6PbGoHGcO45BRsJn3gDOvMDeJFK9nK5EwpNHhi7SQdk6
	z05+JNaGmTIF2Y8zpDInHpce1tteh6JbPI+VAzfvYclMAHrawhJgJJeGdCzzptDXPRVE28p+Fr3
	oOAQRW1itvd7uOzaG+9+ymAWDalzTi6ZxsoMVk1iRiWmosqgt1snfKFL93uDA35D5tGoeb
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e9ea8c54a8mr4548040b3a.38.1797261000240;
        Mon, 14 Dec 2026 07:10:00 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8e9ea8c54a8mr4547976b3a.38.1797260999688; Mon, 14 Dec 2026
 07:09:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127122236.4976-1-andrea.porta@suse.com> <20261127122236.4976-17-andrea.porta@suse.com>
In-Reply-To: <20261127122236.4976-17-andrea.porta@suse.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:09:48 +0100
X-Gm-Features: Aa3M54ppNqfii3BqY7tflIh9YkUkYPtV62Ys2TpTSQ9zJ8EOFb95XSqhn2FK1hY
Message-ID: <CAPx+jO-DTB3bjdwOHx2VcmhcS_2TP_EDhqsm9ojAiYoH-zgnDA@mail.gmail.com>
Subject: Re: [PATCH v4 16/28] mmc: bcm2835: Pass the CPU physical address of
 SDDATA to the DMA engine
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Saenz Julienne <nsaenz@kernel.org>, Stefan Wahren <wahrenst@gmx.net>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
        Maxime Ripard <mripard@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX7NE2D3F9Q2Lg
 hUo/f+1L79w0XFhrZWf4Po9BQ7MkfZZWTF7BQ/3O7fkg4mGuO4y0rZ3U4yu67uClEZnmqp7cap4
 GT/xgyrieQma+omAQzPA1VBNkT/MsHE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXyRNB+rhl0n3u
 2fDcJaapn1Xfowu0hjwAU6R1v0yN1Flas+uggiwmUcKe2ApWZDOw4aZnhdbWlnIYptNorvr73uO
 rCU8XctC1q7y7UU7/NdHuA1kWSxnZzWbd+F99jkYAzjcQYxC5NfQ3Py3EQN1DlSxoHOylSfxC+w
 UwC0NjjtsK/sejulwgRmgslPHOCAqsBsWHX1KlD8nBoq0niZ1oDlF63lyyYH64khjWFsZyWWWVq
 UhBR4Ryd3dLJ91qilk9eoFVjMq8Jx9ZSzvrLfTMMzwG4sX/Gu5NVlEYFLM2OIUjS/Q0XxbAuqEU
 P9oKPbNkVNcJa5dzjvskCK/EqD254l4T1dRZU0zrUQQfQFt4Dbk1GC59BlBn3/tbZ4S61Sh04Ak
 uyHJcaY8d2c3Zc3Zt20MK6yN1/l3FTGGP2baQaZpRr/PAD+MC7Q+FmQ/jMfqLuqxAuUeYoxochH
 b2pCFeH0V0gPNsOByXg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2006c9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=iox4zFpeAAAA:8 a=VwQbUJbxAAAA:8
 a=ZXzQLZOou8d7StLpO7QA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: Vo3wJvdZcnrd4poHsPRrTjsDJBTac-Le
X-Proofpoint-GUID: Vo3wJvdZcnrd4poHsPRrTjsDJBTac-Le
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On Fri, Nov 27, 2026 at 1:20=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:
>
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Assuming this needs to go along with the other patches in the series,
then please add:

Acked-by: Ulf Hansson <ulfh@kernel.org>

> ---
>  drivers/mmc/host/bcm2835.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..cea7b2b6d2f0 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -38,7 +38,6 @@
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
> -#include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/scatterlist.h>
> @@ -147,7 +146,7 @@ struct bcm2835_host {
>         struct mutex            mutex;
>
>         void __iomem            *ioaddr;
> -       u32                     phys_addr;
> +       phys_addr_t             phys_addr;
>
>         struct clk              *clk;
>         struct platform_device  *pdev;
> @@ -1369,7 +1368,7 @@ static int bcm2835_probe(struct platform_device *pd=
ev)
>         struct device *dev =3D &pdev->dev;
>         struct bcm2835_host *host;
>         struct mmc_host *mmc;
> -       const __be32 *regaddr_p;
> +       struct resource *res;
>         int ret;
>
>         dev_dbg(dev, "%s\n", __func__);
> @@ -1382,23 +1381,14 @@ static int bcm2835_probe(struct platform_device *=
pdev)
>         host->pdev =3D pdev;
>         spin_lock_init(&host->lock);
>
> -       host->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
> +       host->ioaddr =3D devm_platform_get_and_ioremap_resource(pdev, 0, =
&res);
>         if (IS_ERR(host->ioaddr)) {
>                 ret =3D PTR_ERR(host->ioaddr);
>                 goto err;
>         }
>
> -       /* Parse OF address directly to get the physical address for
> -        * DMA to our registers.
> -        */
> -       regaddr_p =3D of_get_address(pdev->dev.of_node, 0, NULL, NULL);
> -       if (!regaddr_p) {
> -               dev_err(dev, "Can't get phys address\n");
> -               ret =3D -EINVAL;
> -               goto err;
> -       }
> -
> -       host->phys_addr =3D be32_to_cpup(regaddr_p);
> +       /* the DMA engine translates the address into its own view of the=
 bus */
> +       host->phys_addr =3D res->start;
>
>         host->dma_chan =3D NULL;
>         host->dma_desc =3D NULL;
> --
> 2.51.0
>
