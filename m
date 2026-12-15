Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330215;
	b=pkrGTUzvs2xOI6WWlw36rFk9VK6E23OqsOJKEN8sUvS961dEcZ5gS+XdVIgt+toRaNmt
	 qJENYinCUvH2xPcavngCrZvtb4wyLofLBG1eQkWrnyxRvPQM4if9yIeNP2pGOagFQmcYK
	 myTxkABqtZOXRXLzIGWVWWJC+3lrOHroFk6bSRH6SqU/oKEZa9yk1nXqCBjDl4qCKCL8L
	 /ffO428KwXPShUn3Hc8CRTsf0kLmneg9uYWb8OCdQCKmhlHXxYcMeDnPaPtKf8hokErMS
	 uXkTlVzm79vmwjuHgJkCEtC4mKXgfc0VIKGd/JHRVIvQInfVjwbIintnhztNmhNua1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IycUzf+hHHr3jAGB4l+14L6G0qDAecOGsyuLfx3eHu8=;
	b=db5+QVyRzHZGTXtO4iCvWDCNQggNrMEE79bNy8/W4sg9j4XcGbJe5mrVEoEOH1JY+eko
	 +lDEmzFm4VJmLdXopYBVI+hSyL9F7M+RX9v4PGikztgthaSbE3iLIgYvgWsuQphS9ACw+
	 7sz7bNGQIxSzYgoTHfHcGa8xHSN1sX03Vy0SnLoPllbywUmZH0rlGCFj2VZ/o7xu4gKll
	 LcqqeCiV6elI8BvYBgXrTkCZup4XyA76kt7/GaEMVGfe/QzUGp/wOlyyNJfrce0/O/vv4
	 SVmjZTkxPRMNa2Xs7NbX+9EdaAmsdXlZn6Yyya65TGYa0s077eWlPfEr7TyJQWJFSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kws7LiC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF857606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kws7LiC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524461F01564;
	Tue, 15 Dec 2026 10:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330214;
	bh=IycUzf+hHHr3jAGB4l+14L6G0qDAecOGsyuLfx3eHu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kws7LiC/ZTquQadMEzQCzfReXxlUf0kLx5rcQFJ1A7RRxovfdsNZfe/JFLP1H12ks
	 yQ3Eepzz4HAG02Lh8bWgvCEF6TbC1Xtp+xQJ8mwldCb+e2yJbhvdIuHtBOy7+Nl/Eo
	 nhzbCV4jJ5KV9Uo7ahDzUSpJawL3zagffwAUvFeTS1gMFiolgw09L3PrpunRd/5jJP
	 QRAQm7XYFvpcbH65Jx/65D0rCkZdVvkHNFZIVtWDfli2iFXG/h0I6u76rmRdWqwzoa
	 B4tvW5rqtXEXocPtJZIQCPhg+t6dr8U289cAlBpdOphbZ6PVtUtZXeFezMJ8SsZb9Z
	 4cHpdSkc8nAvQ==
Message-ID: <sashiko-outbox-270371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] media: qcom: camss: vfe: Add support for VFE 900
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-nord-v2-3-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
 <20261215-nord-v2-3-eba48ff9413d@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 10:23:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: qcom: camss: unsynchronized CSID 900 RUP/AUP updates
  from VFE 900
- [Low] media: qcom: camss: camss-vfe-900.c duplicates camss-vfe-1080.c
- [Low] media: qcom: camss: VFE 900 Lite CGC mask contradicts client ID
  table
--

commit 0e14d06399b60c5ff57640d7de03dd59291f07da
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

media: qcom: camss: vfe: Add support for VFE 900

This commit adds VFE 900 hardware operations for the Qualcomm CAMSS
driver on the Nord SoC, including bus write master configuration and
register/address update callbacks.

> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-900.c b/drivers/=
media/platform/qcom/camss/camss-vfe-900.c
> new file mode 100644
> index 0000000000000..de1dc90699aa8
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-900.c
> @@ -0,0 +1,210 @@

[ ... ]

> +#define VFE_BUS_WM_CGC_OVERRIDE			(BUS_REG_BASE + 0x08)
> +#define		WM_CGC_OVERRIDE_ALL			(0xFFFFFFFF)
> +#define		WM_CGC_OVERRIDE_LITE_ALL		(0xFF)

[ ... ]

> + * IFE Lite write master client IDs
> + *
> + * RDI0			0
> + * RDI1			1
> + * RDI2			2
> + * RDI3			3
> + * GAMMA		4
> + * STATES_BE		5
> + */

[Severity: Low]
Does the IFE Lite client table match VFE 900 Lite?  The comment lists
only six clients (0-5, copied verbatim from camss-vfe-1080.c), while
WM_CGC_OVERRIDE_LITE_ALL sets eight bits (0xFF) and camss-csid-900.c
describes CSID lite as having eight RDIs.  Either the client table is
stale for VFE 900 Lite, or WM_CGC_OVERRIDE_LITE_ALL is setting reserved
bits 6-7 in VFE_BUS_WM_CGC_OVERRIDE.

[ ... ]

> +static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line =
*line)
> +{
> +	struct v4l2_pix_format_mplane *pix =3D
> +		&line->video_out.active_fmt.fmt.pix_mp;

[Severity: Low]
Could VFE 900 share code with camss-vfe-1080.c instead of duplicating
the file?  The two files follow the same programming sequence and share
vfe_wm_stop(), the update wrappers, vfe_video_ops, and vfe_hw_ops
verbatim, differing only in bus register offsets, CGC override masks,
and byte vs 256-byte addressing.  camss-vfe-gen3.c already parameterizes
similar differences across VFE variants in one file.

Copying the file also carried over unused code: the linux/iopoll.h
include, the WM_VIR_FRM_EN macro, and the redundant 0xFFFF mask on
WM_IMAGE_CFG_0_DEFAULT_WIDTH.

[ ... ]

> +static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line=
_id)
> +{
> +	int port_id =3D line_id;
> +
> +	camss_reg_update(vfe->camss, vfe->id, port_id, false);
> +}
> +
> +static void vfe_reg_update_clear(struct vfe_device *vfe,
> +				 enum vfe_line_id line_id)
> +{
> +	int port_id =3D line_id;
> +
> +	camss_reg_update(vfe->camss, vfe->id, port_id, true);
> +}
> +
> +static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id lin=
e_id)
> +{
> +	int port_id =3D line_id;
> +
> +	camss_addr_update(vfe->camss, vfe->id, port_id, false);
> +}
> +
> +static void vfe_addr_update_clear(struct vfe_device *vfe, enum vfe_line_=
id line_id)
> +{
> +	int port_id =3D line_id;
> +
> +	camss_addr_update(vfe->camss, vfe->id, port_id, true);
> +}

[Severity: Medium]
Can vfe_addr_update() and vfe_reg_update() race with csid_isr() on
csid->addr_update and csid->reg_update?

VFE callers such as vfe_queue_buffer_v2() hold vfe->output_lock, but
struct csid_device has no lock protecting csid->addr_update,
csid->reg_update, or the shared CSID_AUP_CMD, CSID_RUP_CMD, and
CSID_RUP_AUP_CMD registers.  In camss-csid-900.c, csid_isr() clears bits
in hardirq context without holding vfe->output_lock:

CPU0                              CPU1
csid_isr()
  if (val & INFO_RUP_DONE)
    __csid_addr_update_clear(0)
      load csid->addr_update
                                  vfe_queue_buffer_v2()
                                    spin_lock_irqsave(&vfe->output_lock)
                                    vfe_addr_update(1)
                                      __csid_addr_update(1)
                                        csid->addr_update |=3D RDI(1)
                                        writel(..., CSID_AUP_CMD)
                                        writel(RUP_SET, ...)
      store csid->addr_update     <-- loses RDI(1) bit

Because CPU1 read the stale RDI 0 bit before CPU0 cleared it, CPU1 also
triggers a duplicate AUP for RDI 0, and CPU0's store then drops RDI 1's
bit.  The same data race applies to csid->reg_update and also with
csid_configure_stream(), which calls __csid_addr_update() and
__csid_reg_update() without a spinlock or IRQ masking.  This can stall
frame capture or corrupt write-master buffer address latching.

Adding a spinlock in struct csid_device (taken with irqsave) around
csid->addr_update, csid->reg_update, and their command register writes
would serialize these updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nord-v2-0-=
eba48ff9413d@oss.qualcomm.com?part=3D3
