Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329907;
	b=S2YhNWHTHM1oPI6b+wO2jde1VQT1OAk9Zx/a0Gypljk9RKDXHWEqgQN9seN7yhIb+H6r
	 GY1ZgMRhIvr7EkwBCttSWrdSpu9KG47LDym8UCkrDETTZo02g6bpXD24ouKXyxe4cpb59
	 aKfRxv4Bytn60d2o5vflErnoioMQ6wOeysK1D1imfJDVG/hqDMsy77DWU7gCQyN2uijtV
	 Y1lFG3+kjYoPjJI+TowmfvPWvS2eTPyk3M8CiMK7/SZKMTt36G4YDAmBy3sWRdCSqv9xr
	 TeVJJvEgt3VWZoLFwKSiwwK2P3IdH181/NYMojVNI2nFU7hINje0QHDBzikeNahLCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JsMmCCsv6qp7UIxFFcSmwyipl8AgNlE8E+szM8jgjzo=;
	b=XuZfZFkzCXFV2utnXHXIMBisku5avSDQ8jrQskFpys6upVbJ9C1nePwLs9fbWLzzNclJ
	 4I/8wtiE6qC06gZ/o2z0UAjsbENc8ZeKfVQ3qoD8LxotZAmTQ5v0wAqAwTjm0uPGUPg0/
	 CyrVN1bLspkhooxEoMTbHRwXO8lJ4XGQ76R6HEqW3MqNNPv8pa7Fwz2s4c1ykmWHbuFDS
	 TH4O1pvQJiqTQHOZErxoyWEhtfbZyrCZr/VuPiwTmTvswPQZkN80g7H2JWfK5n/pavkkZ
	 94QKRB/LRbe5HS4cEcJxwtwGVJR3n6BUtnvy5XUN5CgCMRSsBNQjooD+38Kh/3wUxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fScOaRdl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0009C606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fScOaRdl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453111F00936;
	Tue, 15 Dec 2026 10:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329906;
	bh=JsMmCCsv6qp7UIxFFcSmwyipl8AgNlE8E+szM8jgjzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fScOaRdlMmHBSvI0wPkditgdU9oRN0T6qQU/N5UtqiACUwZqQuNgDTkIX4WmkVtCI
	 oasMVL0e5pTlBY2LKyTddttGDIlrwLIWldsFmqixwKAF4piA8dyK21/rPVd1aTXoUg
	 HZqvLqEte627b2NbGFCqmyfXyGeLZci14UT0pSrQmddond6pOZvAwAhAsjNlwVYsKp
	 652PlhVoAuQfl04S4YyISJjrV/YfcBJj92iHgDnIaX4BY8UPoaQRr/fcqITAeM3lwh
	 23NevsNCX3PK89WJ9CZbEHG3gXtxFXy8Qn9/Ett/J/7JWiqIfMr7T/j/drZG32tw0n
	 SVriIs2nPGjIw==
Message-ID: <sashiko-outbox-270368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] media: qcom: camss: Add support for Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-nord-v2-4-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
 <20261215-nord-v2-4-eba48ff9413d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:18:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: qcom: camss: data race on addr_update/reg_update in
  camss-csid-900
--

commit b6410ec81e667d5fb34b0a6f961ed95dd89e176d
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

media: qcom: camss: Add support for Nord

This commit adds the Nord compatible, CAMSS_NORD version, and TPG, CSID,
VFE, ICC, and PM clock resources to the Qualcomm CAMSS driver.

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0..2a331648e0312 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -913,6 +913,504 @@ static const struct camss_subdev_resources vfe_res_=
8x96[] =3D {
[ ... ]
> +static const struct camss_subdev_resources csid_res_nord[] =3D {
> +	/* CSID0 */
> +	{
> +		.clock =3D { "csid", "csiphy_rx" },
> +		.clock_rate =3D { { 400000000, 480000000 },
> +				{ 400000000, 480000000 } },
> +		.reg =3D { "csid0" },
> +		.interrupt =3D { "csid0" },
> +		.csid =3D {
> +			.id =3D 0,
> +			.parent_dev_ops =3D &vfe_parent_dev_ops,
> +			.hw_ops =3D &csid_ops_900,
> +			.formats =3D &csid_formats_gen2
> +		}
> +	},

[Severity: High]
Can wiring up csid_ops_900 hit a data race on csid->addr_update and
csid->reg_update?

In drivers/media/platform/qcom/camss/camss-csid-900.c,
__csid_addr_update(), __csid_addr_update_clear(), __csid_reg_update(),
and __csid_reg_update_clear() perform plain read-modify-write updates on
csid->addr_update and csid->reg_update and write CSID_AUP_CMD,
CSID_RUP_CMD, and CSID_RUP_AUP_CMD without any CSID lock.

csid_isr() clears these bits on INFO_RUP_DONE in hardirq context with no
lock held, while vfe_queue_buffer_v2() sets them from process context
holding only vfe->output_lock (and csid_configure_stream() calls them
with no lock held while csid->irq is already enabled):

CPU0                                CPU1 (<hardirq>)
vfe_queue_buffer_v2()               csid_isr()
  __csid_addr_update(csid, 1)
    load csid->addr_update (RDI0)
                                      __csid_addr_update_clear(csid, 0)
                                        csid->addr_update &=3D ~RDI0
    csid->addr_update =3D RDI0 | RDI1 <-- re-sets cleared RDI0 bit
    writel(..., CSID_AUP_CMD)
    __csid_aup_rup_trigger(csid)

During normal streaming with multiple RDI lines sharing a CSID or on a
buffer underrun, this can spuriously re-latch a stale DMA buffer address
for RDI0, or in the reverse interleaving lose CPU0's new update bit and
drop or stall a frame.  Protecting the RUP/AUP bitmask updates and
register writes with a per-CSID irqsave spinlock would serialize these
paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nord-v2-0-=
eba48ff9413d@oss.qualcomm.com?part=3D4
